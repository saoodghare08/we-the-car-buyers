# Namecheap cPanel Deployment Guide — We The Car Buyers

This project runs **Next.js 16 + Express.js + MySQL** inside a single Phusion Passenger Node.js process (`server.js`) designed specifically for **Namecheap cPanel (`Node.js 22.23.5`)**.

---

## Step 1 — Back Up & Move Old WordPress Out of `public_html` (Zero Email Downtime)
1. Log in to **Namecheap cPanel**.
2. Open **Backup Wizard** (or **Softaculous → Backups**) and download a full backup of your existing WordPress site.
3. **Move old WordPress files out of `public_html` so LiteSpeed hands traffic to Node.js:**
   - Open **cPanel → File Manager** → click **Settings** (top-right) → enable **Show Hidden Files (dotfiles)**.
   - Create `/home/<cpanel_user>/old_wordpress_backup`.
   - Inside `public_html`, move all WordPress files/folders (`index.php`, `wp-admin`, `wp-content`, `wp-includes`, `wp-*.php`) into `/home/<cpanel_user>/old_wordpress_backup` (**keep `.well-known` inside `public_html`** for SSL renewals).
   - Edit `public_html/.htaccess` and remove `# BEGIN LSCACHE ... # END LSCACHE` and `# BEGIN WordPress ... # END WordPress` (leave only the `# CLOUDLINUX PASSENGER CONFIGURATION` block once Step 4 creates it).
4. **Do NOT touch your `MX` or `mail.` DNS records** — your `info@wethecarbuyers.com` cPanel Webmail/SMTP will continue working with zero interruption.

---

## Step 2 — Create MySQL Database & User in cPanel
1. Open **cPanel → Databases → MySQL® Database Wizard**.
2. Create a database (e.g. `cpaneluser_wtcb`) — *or reuse an existing database safely, as all 8 app tables use the `wtcb_` prefix (`wtcb_admins`, `wtcb_cars`, `wtcb_blog_posts`, `wtcb_reviews`, `wtcb_leads`, `wtcb_faqs`, `wtcb_valuation_makes`, `wtcb_site_settings`) and never collide with `wp_` tables*.
3. Create a database user (e.g. `cpaneluser_wtcb_admin`) with a strong password.
4. Grant **ALL PRIVILEGES** to that user on the database.

---

## Step 3 — Build Locally & Upload Bundle
> **Important:** Always run `next build` locally on your machine rather than inside shared cPanel SSH so you never hit CloudLinux build-thread limits.

1. On your local Windows machine, run:
   ```bash
   npm run build:cpanel
   ```
2. Open the generated `deploy-cpanel/` folder, select **all files and hidden folders inside it (make sure `.next` is included!)**, and compress them into `wtcb-cpanel.zip`.
3. In **cPanel → File Manager**:
   - Create folder `/home/<cpanel_user>/we-the-car-buyers` (outside `public_html`).
   - Create folder `/home/<cpanel_user>/car_uploads` (persistent image storage outside the app folder so code updates never overwrite uploaded car photos).
   - Upload `wtcb-cpanel.zip` into `/home/<cpanel_user>/we-the-car-buyers` and click **Extract**.

---

## Step 4 — Configure "Setup Node.js App" in cPanel
1. Open **cPanel → Software → Setup Node.js App** → **Create Application**:
   - **Node.js version:** `22.23.5` *(Do NOT leave on `14.21.3` — Next.js 16 requires Node `>=20.9.0`)*
   - **Application mode:** `Production`
   - **Application root:** `we-the-car-buyers`
   - **Application URL:** `wethecarbuyers.com` *(or `staging.wethecarbuyers.com` first)*
   - **Application startup file:** `server.js`
2. Under **Environment variables**, click **Add Variable** for each of these:

| Variable Name | Value |
| :--- | :--- |
| `NODE_ENV` | `production` |
| `NEXT_PUBLIC_SITE_URL` | `https://wethecarbuyers.com` |
| `DB_HOST` | `127.0.0.1` |
| `DB_PORT` | `3306` |
| `DB_NAME` | `cpaneluser_wtcb` *(your DB name from Step 2)* |
| `DB_USER` | `cpaneluser_wtcb_admin` *(your DB user from Step 2)* |
| `DB_PASSWORD` | *your DB password from Step 2* |
| `DB_TABLE_PREFIX` | `wtcb_` |
| `DB_CONNECTION_LIMIT` | `5` |
| `JWT_SECRET` | *64-char random hex string* |
| `ADMIN_SEED_NAME` | `We The Car Buyers Admin` |
| `ADMIN_SEED_EMAIL` | `admin@wethecarbuyers.com` |
| `ADMIN_SEED_PASSWORD` | *strong initial admin password* |
| `UPLOAD_DIR` | `/home/<cpanel_user>/car_uploads` |
| `SMTP_ENABLED` | `true` |
| `SMTP_HOST` | `mail.wethecarbuyers.com` |
| `SMTP_PORT` | `465` |
| `SMTP_SECURE` | `true` |
| `SMTP_USER` | `info@wethecarbuyers.com` |
| `SMTP_PASS` | *your cPanel email password* |
| `SMTP_FROM` | `info@wethecarbuyers.com` |
| `LEADS_NOTIFY_EMAIL` | `info@wethecarbuyers.com` |

3. Click **Create** (or **Save**).

---

## Step 5 — Install Dependencies, Seed Database & Start
1. Inside the Node.js App screen in cPanel, click **Run NPM Install** (all packages are 100% pure JavaScript—zero C++ compilation issues).
2. Click **Run JS script** → select **`db:seed`** (creates the 5 `wtcb_*` tables and seeds the initial admin account, 11 showroom cars, 6 blog guides, and verified reviews).
   - *Alternative:* You can also import `database/schema.sql` directly via **cPanel → phpMyAdmin**.
3. Click **Restart** on the Node.js App.
4. Verify:
   - Health check: `https://wethecarbuyers.com/api/health` (`"mode": "mysql-live"`)
   - Admin Portal: `https://wethecarbuyers.com/admin/login`

---

## Step 6 — Deploying Future Code Updates
1. Run `npm run build:cpanel` locally.
2. Upload & overwrite `.next/`, `src/`, `server/`, `public/`, and `server.js` inside `/home/<cpanel_user>/we-the-car-buyers`.
3. Click **Restart** in **cPanel → Setup Node.js App**.
4. Because `UPLOAD_DIR` lives separately at `/home/<cpanel_user>/car_uploads` and data lives in `wtcb_*` MySQL tables, zero uploaded car photos or listings are ever lost during updates.

