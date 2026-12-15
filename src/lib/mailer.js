import nodemailer from "nodemailer";

function escapeHtml(str) {
  return String(str || "")
    .replaceAll("&", "&amp;")
    .replaceAll("<", "&lt;")
    .replaceAll(">", "&gt;")
    .replaceAll('"', "&quot;")
    .replaceAll("'", "&#39;");
}

export function isSmtpConfigured() {
  if (String(process.env.SMTP_ENABLED || "true").toLowerCase() === "false") {
    return false;
  }
  const host = (process.env.SMTP_HOST || "").trim();
  const user = (process.env.SMTP_USER || "").trim();
  const pass = process.env.SMTP_PASS || "";
  if (!host || !user || !pass) return false;
  if (pass === "replace_with_cpanel_email_password") return false;
  return true;
}

function getTransporter() {
  const port = Number(process.env.SMTP_PORT) || 465;
  const secure =
    process.env.SMTP_SECURE !== undefined
      ? String(process.env.SMTP_SECURE).toLowerCase() === "true"
      : port === 465;

  const configSignature = `${process.env.SMTP_HOST}:${port}:${secure}:${process.env.SMTP_USER}`;

  if (
    !globalThis.__wtcbMailTransporter ||
    globalThis.__wtcbMailSignature !== configSignature
  ) {
    globalThis.__wtcbMailTransporter = nodemailer.createTransport({
      host: process.env.SMTP_HOST.trim(),
      port,
      secure,
      auth: {
        user: process.env.SMTP_USER.trim(),
        pass: process.env.SMTP_PASS,
      },
      connectionTimeout: 8_000,
      greetingTimeout: 8_000,
      socketTimeout: 10_000,
    });
    globalThis.__wtcbMailSignature = configSignature;
  }

  return globalThis.__wtcbMailTransporter;
}

/**
 * Sends an instant lead notification via Namecheap cPanel SMTP (`mail.wethecarbuyers.com`).
 * Never throws—returns `{ sent: boolean, reason?: string }` so lead storage always succeeds.
 */
export async function sendLeadNotificationEmail(lead) {
  if (!isSmtpConfigured()) {
    return { sent: false, reason: "smtp-not-configured" };
  }

  const recipient = (
    process.env.LEADS_NOTIFY_EMAIL ||
    process.env.SMTP_USER ||
    "info@wethecarbuyers.com"
  ).trim();

  const fromAddress =
    process.env.SMTP_FROM ||
    `"We The Car Buyers" <${process.env.SMTP_USER.trim()}>`;

  const isValuation = lead.leadType === "valuation";
  const cleanDigits = String(lead.phone || "").replace(/[^0-9]/g, "");
  const whatsappNumber = cleanDigits.startsWith("0")
    ? `971${cleanDigits.slice(1)}`
    : cleanDigits;

  const vehicleLabel = [lead.carYear, lead.carMake, lead.carModel]
    .filter(Boolean)
    .join(" ")
    .trim();

  const emailSubject = isValuation
    ? `[New Car Valuation] ${vehicleLabel || "Vehicle Inquiry"} — ${lead.fullName}`
    : `[New Contact Inquiry] ${lead.subject || "Website Message"} — ${lead.fullName}`;

  const rows = [
    ["Lead Type", isValuation ? "Car Valuation Request" : "Contact Us Inquiry"],
    ["Full Name", lead.fullName],
    ["Phone", lead.phone],
    lead.email ? ["Email", lead.email] : null,
    vehicleLabel ? ["Vehicle", vehicleLabel] : null,
    lead.mileageKm ? ["Mileage (km)", lead.mileageKm] : null,
    lead.emirate ? ["Emirate", lead.emirate] : null,
    lead.subject ? ["Subject", lead.subject] : null,
    lead.message ? ["Message", lead.message] : null,
  ].filter(Boolean);

  const textBody = rows.map(([label, val]) => `${label}: ${val}`).join("\n");

  const htmlRows = rows
    .map(
      ([label, val]) => `
        <tr>
          <td style="padding:8px 12px;border-bottom:1px solid #e6e5e1;font-weight:700;color:#111317;width:140px;font-size:13px;">${escapeHtml(label)}</td>
          <td style="padding:8px 12px;border-bottom:1px solid #e6e5e1;color:#374151;font-size:14px;">${escapeHtml(val)}</td>
        </tr>`
    )
    .join("");

  const htmlBody = `
    <div style="font-family:-apple-system,BlinkMacSystemFont,'Segoe UI',Roboto,sans-serif;max-width:600px;margin:0 auto;border:1px solid #e6e5e1;border-radius:12px;overflow:hidden;background:#ffffff;">
      <div style="background:#0B0D10;padding:18px 22px;border-bottom:3px solid #9C2F2A;">
        <div style="color:#E04840;font-size:11px;font-weight:700;letter-spacing:0.12em;text-transform:uppercase;">We The Car Buyers • Lead Desk</div>
        <h2 style="margin:6px 0 0;color:#ffffff;font-size:18px;">${escapeHtml(emailSubject)}</h2>
      </div>
      <div style="padding:20px 22px;">
        <table style="width:100%;border-collapse:collapse;">${htmlRows}</table>
        <div style="margin-top:20px;display:flex;gap:12px;">
          <a href="tel:${escapeHtml(lead.phone)}" style="display:inline-block;background:#9C2F2A;color:#ffffff;text-decoration:none;font-weight:700;font-size:13px;padding:10px 16px;border-radius:8px;margin-right:10px;">Call ${escapeHtml(lead.phone)}</a>
          ${
            whatsappNumber
              ? `<a href="https://wa.me/${escapeHtml(whatsappNumber)}" style="display:inline-block;background:#111317;color:#ffffff;text-decoration:none;font-weight:700;font-size:13px;padding:10px 16px;border-radius:8px;">Open in WhatsApp</a>`
              : ""
          }
        </div>
      </div>
    </div>
  `;

  try {
    const transporter = getTransporter();
    await transporter.sendMail({
      from: fromAddress,
      to: recipient,
      replyTo: lead.email || undefined,
      subject: emailSubject,
      text: textBody,
      html: htmlBody,
    });
    return { sent: true };
  } catch (err) {
    console.error("[WTCB Mailer] Failed to send SMTP lead notification:", err.message);
    return { sent: false, reason: err.code || err.message };
  }
}

