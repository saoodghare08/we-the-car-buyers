-- ============================================================================
-- WE THE CAR BUYERS — MYSQL / MARIADB DATABASE SCHEMA
-- Compatible with MySQL 8.0+ and MariaDB 10.5+ (Namecheap cPanel phpMyAdmin)
-- All tables use the `wtcb_` prefix to remain completely separate from `wp_` tables.
-- ============================================================================

SET NAMES utf8mb4;
SET time_zone = '+04:00';

-- ----------------------------------------------------------------------------
-- 1. Dealership Admin Users (`wtcb_admins`)
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `wtcb_admins` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(140) NOT NULL,
  `email` VARCHAR(190) NOT NULL,
  `password_hash` VARCHAR(255) NOT NULL,
  `role` ENUM('owner', 'editor') NOT NULL DEFAULT 'owner',
  `last_login_at` DATETIME NULL DEFAULT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_wtcb_admins_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 2. Showroom Vehicle Inventory (`wtcb_cars`)
-- Public listings show `status IN ('available', 'reserved')`; `'sold'` cars are hidden publicly.
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `wtcb_cars` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `legacy_key` VARCHAR(120) NULL DEFAULT NULL,
  `slug` VARCHAR(190) NOT NULL,
  `title` VARCHAR(180) NOT NULL,
  `subtitle` VARCHAR(255) NOT NULL DEFAULT '',
  `make` VARCHAR(80) NOT NULL DEFAULT '',
  `model` VARCHAR(100) NOT NULL DEFAULT '',
  `year` SMALLINT UNSIGNED NOT NULL,
  `category` ENUM('suv', 'sedan', 'coupe', 'pickup', 'other') NOT NULL DEFAULT 'suv',
  `status` ENUM('available', 'reserved', 'sold') NOT NULL DEFAULT 'available',
  `featured_on_home` TINYINT(1) NOT NULL DEFAULT 0,
  `price_aed` INT UNSIGNED NOT NULL DEFAULT 0,
  `monthly_emi` VARCHAR(60) NOT NULL DEFAULT '',
  `mileage_km` INT UNSIGNED NOT NULL DEFAULT 0,
  `spec` VARCHAR(80) NOT NULL DEFAULT 'GCC Specs',
  `trim` VARCHAR(160) NOT NULL DEFAULT '',
  `transmission` VARCHAR(80) NOT NULL DEFAULT 'Automatic',
  `exterior_color` VARCHAR(80) NOT NULL DEFAULT '',
  `interior_color` VARCHAR(80) NOT NULL DEFAULT '',
  `location` VARCHAR(140) NOT NULL DEFAULT 'Al Quoz 3, Dubai',
  `badge` VARCHAR(90) NOT NULL DEFAULT '',
  `cover_image` VARCHAR(500) NOT NULL,
  `gallery_json` LONGTEXT NOT NULL,
  `about_json` LONGTEXT NOT NULL,
  `premium_features_json` LONGTEXT NOT NULL,
  `detailed_specs_json` LONGTEXT NOT NULL,
  `sort_order` INT NOT NULL DEFAULT 0,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_wtcb_cars_slug` (`slug`),
  KEY `idx_wtcb_cars_public_listing` (`status`, `featured_on_home`, `sort_order`, `year`),
  KEY `idx_wtcb_cars_category_status` (`category`, `status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 3. Blog Articles & UAE Guides (`wtcb_blog_posts`)
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `wtcb_blog_posts` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `slug` VARCHAR(190) NOT NULL,
  `title` VARCHAR(240) NOT NULL,
  `category` VARCHAR(100) NOT NULL DEFAULT 'UAE Market Insights',
  `read_time` VARCHAR(40) NOT NULL DEFAULT '4 min read',
  `cover_image` VARCHAR(500) NOT NULL DEFAULT '/images/hero-banner.jpg',
  `excerpt` TEXT NOT NULL,
  `sections_json` LONGTEXT NOT NULL,
  `meta_title` VARCHAR(240) NOT NULL DEFAULT '',
  `meta_description` VARCHAR(320) NOT NULL DEFAULT '',
  `status` ENUM('draft', 'published') NOT NULL DEFAULT 'published',
  `display_date` VARCHAR(60) NOT NULL DEFAULT '',
  `published_at` DATETIME NULL DEFAULT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_wtcb_blog_posts_slug` (`slug`),
  KEY `idx_wtcb_blog_posts_status_pub` (`status`, `published_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 4. Customer Reviews & Moderation Queue (`wtcb_reviews`)
-- Public submissions default to `status = 'pending'` until approved in /admin.
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `wtcb_reviews` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `legacy_key` VARCHAR(80) NULL DEFAULT NULL,
  `name` VARCHAR(140) NOT NULL,
  `rating` TINYINT UNSIGNED NOT NULL DEFAULT 5,
  `title` VARCHAR(200) NOT NULL DEFAULT '',
  `vehicle` VARCHAR(160) NOT NULL DEFAULT '',
  `review_text` TEXT NOT NULL,
  `images_json` TEXT NULL DEFAULT NULL,
  `verified` TINYINT(1) NOT NULL DEFAULT 0,
  `status` ENUM('pending', 'approved', 'rejected') NOT NULL DEFAULT 'pending',
  `display_date` VARCHAR(60) NOT NULL DEFAULT '',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_wtcb_reviews_legacy_key` (`legacy_key`),
  KEY `idx_wtcb_reviews_status_created` (`status`, `created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 5. Seller Valuation & Contact Us Leads (`wtcb_leads`)
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `wtcb_leads` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `lead_type` ENUM('valuation', 'contact') NOT NULL DEFAULT 'valuation',
  `full_name` VARCHAR(160) NOT NULL,
  `phone` VARCHAR(60) NOT NULL,
  `email` VARCHAR(190) NOT NULL DEFAULT '',
  `car_make` VARCHAR(80) NOT NULL DEFAULT '',
  `car_model` VARCHAR(100) NOT NULL DEFAULT '',
  `car_year` VARCHAR(16) NOT NULL DEFAULT '',
  `mileage_km` VARCHAR(40) NOT NULL DEFAULT '',
  `emirate` VARCHAR(80) NOT NULL DEFAULT '',
  `subject` VARCHAR(200) NOT NULL DEFAULT '',
  `message` TEXT NULL,
  `status` ENUM('new', 'contacted', 'booked', 'purchased', 'archived') NOT NULL DEFAULT 'new',
  `email_notified` TINYINT(1) NOT NULL DEFAULT 0,
  `admin_notes` TEXT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_wtcb_leads_status_type_created` (`status`, `lead_type`, `created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 6. Frequently Asked Questions (`wtcb_faqs`) — Heavily Cached (24h RAM)
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `wtcb_faqs` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `legacy_key` VARCHAR(80) NULL DEFAULT NULL,
  `category` VARCHAR(100) NOT NULL DEFAULT 'Process & Valuation',
  `question` VARCHAR(320) NOT NULL,
  `answer` TEXT NOT NULL,
  `show_on_home` TINYINT(1) NOT NULL DEFAULT 0,
  `show_on_sell_page` TINYINT(1) NOT NULL DEFAULT 0,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `sort_order` INT NOT NULL DEFAULT 0,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_wtcb_faqs_legacy_key` (`legacy_key`),
  KEY `idx_wtcb_faqs_active_sort` (`is_active`, `sort_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 7. Valuation Dropdown Makes & Models (`wtcb_valuation_makes`) — Heavily Cached (24h RAM)
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `wtcb_valuation_makes` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `make_name` VARCHAR(100) NOT NULL,
  `models_json` LONGTEXT NOT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `sort_order` INT NOT NULL DEFAULT 0,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_wtcb_valuation_make_name` (`make_name`),
  KEY `idx_wtcb_valuation_active_sort` (`is_active`, `sort_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 8. Global Business Contact & Site Configuration (`wtcb_site_settings`) — Heavily Cached (24h RAM)
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `wtcb_site_settings` (
  `setting_key` VARCHAR(100) NOT NULL,
  `setting_value_json` LONGTEXT NOT NULL,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`setting_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

