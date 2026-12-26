-- ═════════════════════════════════════════════════════════════════
--  Geophysical Society of Tulsa (GST) — Production Database Schema
--  Hosting Database: u510366792_gst_db
--  Engine: InnoDB | Charset: utf8mb4 | Collation: utf8mb4_unicode_ci
--  Last Updated: 2026-12-15
-- ═════════════════════════════════════════════════════════════════

-- On cPanel/shared hosting, the database is pre-created as u510366792_gst_db:
USE `u510366792_gst_db`;

-- For local dev only (if database does not exist yet):
-- CREATE DATABASE IF NOT EXISTS gst_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
-- USE gst_db;

SET FOREIGN_KEY_CHECKS = 0;

-- ─────────────────────────────────────────────────────────────────
-- 1. USERS
-- ─────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS users (
  id            INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  email         VARCHAR(255) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  role          ENUM('member','admin','executive') NOT NULL DEFAULT 'member',
  is_active     TINYINT(1) DEFAULT 1,
  created_at    DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at    DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_role (role),
  INDEX idx_is_active (is_active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ─────────────────────────────────────────────────────────────────
-- 2. MEMBERS
-- ─────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS members (
  id                  INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  member_id           VARCHAR(50) NULL UNIQUE,            -- 8-digit legacy Wild Apricot or custom ID (e.g. 51307693)
  user_id             INT UNSIGNED NULL UNIQUE,           -- linked if member activates account in users table
  email               VARCHAR(255) NOT NULL UNIQUE,
  avatar_url          VARCHAR(500) DEFAULT NULL,
  first_name          VARCHAR(100) NOT NULL,
  last_name           VARCHAR(100) NOT NULL,
  nickname            VARCHAR(100) DEFAULT NULL,
  phone               VARCHAR(30) DEFAULT NULL,
  home_street         VARCHAR(255) DEFAULT NULL,
  home_city           VARCHAR(100) DEFAULT NULL,
  home_state          VARCHAR(100) DEFAULT NULL,
  home_zip            VARCHAR(30) DEFAULT NULL,
  company             VARCHAR(255) DEFAULT NULL,          -- legacy workplace field
  company_name        VARCHAR(255) DEFAULT NULL,          -- organization name / retirement status
  company_street      VARCHAR(255) DEFAULT NULL,
  company_city        VARCHAR(100) DEFAULT NULL,
  company_state       VARCHAR(100) DEFAULT NULL,
  company_zip         VARCHAR(30) DEFAULT NULL,
  company_phone       VARCHAR(30) DEFAULT NULL,
  board_position      VARCHAR(150) DEFAULT NULL,          -- e.g. President, Vice President, Treasurer, Webmaster
  job_title           VARCHAR(255) DEFAULT NULL,
  seg_status          ENUM('active','associate','emeritus','student','non-member') DEFAULT 'non-member',
  university          VARCHAR(255) DEFAULT NULL,
  degree              VARCHAR(100) DEFAULT NULL,
  major               VARCHAR(150) DEFAULT NULL,
  education           JSON DEFAULT NULL,                  -- array of { university, degree, major }
  tgs_member          TINYINT(1) DEFAULT 0,               -- Tulsa Geological Society member
  experience          VARCHAR(50) DEFAULT NULL,
  industry            VARCHAR(100) DEFAULT NULL,
  motivation          TEXT DEFAULT NULL,
  referred            TINYINT(1) DEFAULT 0,
  tier                ENUM('student','professional','corporate') DEFAULT 'professional',
  status              ENUM('pending','active','inactive','expired') DEFAULT 'pending',
  is_executive        TINYINT(1) DEFAULT 0,
  exec_position       VARCHAR(100) DEFAULT NULL,
  exec_bio            TEXT DEFAULT NULL,
  exec_photo_url      VARCHAR(500) DEFAULT NULL,
  privacy_policy      TINYINT(1) DEFAULT 0,               -- agrees to GST privacy policy
  event_announcements TINYINT(1) DEFAULT 1,               -- opt-in for meeting / luncheon reminders
  newsletter_opt_in   TINYINT(1) DEFAULT 1,               -- opt-in for GST newsletters & announcements
  directory_visible   TINYINT(1) DEFAULT 1,               -- visible in member networking directory
  linkedin_url        VARCHAR(500) DEFAULT NULL,
  joined_at           DATETIME DEFAULT CURRENT_TIMESTAMP,
  expires_at          DATETIME NULL DEFAULT NULL,
  updated_at          DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL,
  INDEX idx_status (status),
  INDEX idx_tier (tier),
  INDEX idx_is_executive (is_executive),
  INDEX idx_expires_at (expires_at),
  INDEX idx_email (email),
  INDEX idx_member_id (member_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ─────────────────────────────────────────────────────────────────
-- 3. EVENTS
-- ─────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS events (
  id                     INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  title                  VARCHAR(500) NOT NULL,
  event_type             VARCHAR(100) NOT NULL,
  category               VARCHAR(100) DEFAULT NULL,
  description            TEXT DEFAULT NULL,
  detailed_summary       TEXT DEFAULT NULL,
  speaker_name           VARCHAR(255) DEFAULT NULL,
  speaker_org            VARCHAR(255) DEFAULT NULL,
  speaker_image_url      VARCHAR(500) DEFAULT NULL,
  speaker_bio            TEXT DEFAULT NULL,
  event_date             DATE NOT NULL,
  start_time             TIME DEFAULT NULL,
  end_time               TIME DEFAULT NULL,
  duration_minutes       INT UNSIGNED DEFAULT NULL,
  rsvp_deadline          DATE DEFAULT NULL,
  location_name          VARCHAR(255) DEFAULT NULL,
  location_address       VARCHAR(500) DEFAULT NULL,
  location_type          ENUM('online','physical','hybrid') DEFAULT 'physical',
  location_url           VARCHAR(500) DEFAULT NULL,
  capacity               INT DEFAULT 0 COMMENT '0 = unlimited',
  ticket_cost            DECIMAL(10,2) DEFAULT 0.00,
  member_ticket_cost     DECIMAL(10,2) DEFAULT 0.00,
  non_member_ticket_cost DECIMAL(10,2) DEFAULT 0.00,
  custom_ticket_name     VARCHAR(100) DEFAULT NULL,
  custom_ticket_cost     DECIMAL(10,2) DEFAULT NULL,
  register_url           VARCHAR(500) DEFAULT NULL,
  status                 ENUM('upcoming','past','draft','cancelled') DEFAULT 'upcoming',
  featured               TINYINT(1) DEFAULT 0,
  color                  VARCHAR(30) DEFAULT 'teal',
  banner_url             VARCHAR(500) DEFAULT NULL,
  video_url              VARCHAR(500) DEFAULT NULL,
  revenue                DECIMAL(10,2) DEFAULT 0.00,
  created_by             INT UNSIGNED DEFAULT NULL,
  created_at             DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at             DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE SET NULL,
  INDEX idx_status (status),
  INDEX idx_event_date (event_date),
  INDEX idx_featured (featured),
  FULLTEXT INDEX ft_search (title, description, speaker_name, category)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ─────────────────────────────────────────────────────────────────
-- 4. EVENT GALLERY
-- ─────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS event_gallery (
  id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  event_id   INT UNSIGNED NOT NULL,
  image_url  VARCHAR(500) NOT NULL,
  sort_order INT DEFAULT 0,
  FOREIGN KEY (event_id) REFERENCES events(id) ON DELETE CASCADE,
  INDEX idx_event_id (event_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ─────────────────────────────────────────────────────────────────
-- 5. EVENT KEYNOTES
-- ─────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS event_keynotes (
  id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  event_id   INT UNSIGNED NOT NULL,
  keynote    TEXT NOT NULL,
  sort_order INT DEFAULT 0,
  FOREIGN KEY (event_id) REFERENCES events(id) ON DELETE CASCADE,
  INDEX idx_event_id (event_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ─────────────────────────────────────────────────────────────────
-- 6. EVENT REGISTRATIONS
-- ─────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS event_registrations (
  id              INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  event_id        INT UNSIGNED NOT NULL,
  user_id         INT UNSIGNED DEFAULT NULL,
  attendee_name   VARCHAR(255) NOT NULL,
  attendee_email  VARCHAR(255) NOT NULL,
  company         VARCHAR(255) DEFAULT NULL,
  dietary_notes   VARCHAR(255) DEFAULT NULL,
  attendee_type   ENUM('member','guest','custom') DEFAULT 'member',
  guests          JSON DEFAULT NULL,
  payment_method  ENUM('card','paypal','at_door','waived') DEFAULT 'card',
  payment_status  ENUM('pending','paid','failed','refunded') DEFAULT 'pending',
  amount_paid     DECIMAL(10,2) DEFAULT 0.00,
  registered_at   DATETIME DEFAULT CURRENT_TIMESTAMP,
  reminder_sent   TINYINT(1) DEFAULT 0,
  FOREIGN KEY (event_id) REFERENCES events(id) ON DELETE CASCADE,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL,
  INDEX idx_event_id (event_id),
  INDEX idx_user_id (user_id),
  INDEX idx_attendee_email (attendee_email),
  INDEX idx_payment_status (payment_status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ─────────────────────────────────────────────────────────────────
-- 7. RESOURCES (Technical Library & Vault)
-- ─────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS resources (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  event_id    INT UNSIGNED DEFAULT NULL,
  title       VARCHAR(500) NOT NULL,
  speaker     VARCHAR(255) DEFAULT NULL,
  speaker_org VARCHAR(255) DEFAULT NULL,
  category    VARCHAR(100) DEFAULT NULL,
  year        YEAR DEFAULT NULL,
  month       VARCHAR(30) DEFAULT NULL,
  has_video   TINYINT(1) DEFAULT 0,
  has_slides  TINYINT(1) DEFAULT 0,
  has_paper   TINYINT(1) DEFAULT 0,
  access      ENUM('public','members') DEFAULT 'members',
  duration    VARCHAR(30) DEFAULT NULL,
  summary     TEXT DEFAULT NULL,
  video_url   VARCHAR(500) DEFAULT NULL,
  slides_url  VARCHAR(500) DEFAULT NULL,
  paper_url   VARCHAR(500) DEFAULT NULL,
  created_at  DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (event_id) REFERENCES events(id) ON DELETE SET NULL,
  INDEX idx_event_id (event_id),
  INDEX idx_access (access),
  INDEX idx_year (year),
  INDEX idx_category (category),
  FULLTEXT INDEX ft_search (title, speaker, category, summary)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ─────────────────────────────────────────────────────────────────
-- 8. DONATIONS
-- ─────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS donations (
  id             INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  donor_name     VARCHAR(255) DEFAULT NULL,
  donor_email    VARCHAR(255) NOT NULL,
  amount         DECIMAL(10,2) NOT NULL,
  is_monthly     TINYINT(1) DEFAULT 0,
  payment_method ENUM('card','paypal','check') DEFAULT 'card',
  payment_status ENUM('pending','completed','failed') DEFAULT 'pending',
  user_id        INT UNSIGNED DEFAULT NULL,
  donated_at     DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL,
  INDEX idx_user_id (user_id),
  INDEX idx_donor_email (donor_email),
  INDEX idx_payment_status (payment_status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ─────────────────────────────────────────────────────────────────
-- 9. CONTACT INQUIRIES
-- ─────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS contact_inquiries (
  id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name       VARCHAR(255) NOT NULL,
  email      VARCHAR(255) NOT NULL,
  subject    VARCHAR(500) NOT NULL,
  message    TEXT NOT NULL,
  is_read    TINYINT(1) DEFAULT 0,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_is_read (is_read),
  INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ─────────────────────────────────────────────────────────────────
-- 10. SPONSOR ENQUIRIES
-- ─────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS sponsor_enquiries (
  id            INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  company_name  VARCHAR(255) NOT NULL,
  contact_name  VARCHAR(255) NOT NULL,
  email         VARCHAR(255) NOT NULL,
  phone         VARCHAR(50) DEFAULT NULL,
  tier_interest VARCHAR(50) DEFAULT NULL,
  message       TEXT DEFAULT NULL,
  status        ENUM('new','read','in_review','approved','declined') DEFAULT 'new',
  created_at    DATETIME DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_status (status),
  INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ─────────────────────────────────────────────────────────────────
-- 11. SPONSORS (Active Directory)
-- ─────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS sponsors (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name        VARCHAR(255) NOT NULL,
  logo_url    VARCHAR(1000) NOT NULL,
  website_url VARCHAR(1000) DEFAULT NULL,
  tier        ENUM('bronze','silver','gold','platinum') NOT NULL DEFAULT 'bronze',
  is_active   TINYINT(1) NOT NULL DEFAULT 1,
  sort_order  INT UNSIGNED NOT NULL DEFAULT 0,
  created_at  DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at  DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_tier (tier),
  INDEX idx_is_active (is_active),
  INDEX idx_sort (sort_order)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ─────────────────────────────────────────────────────────────────
-- 12. REFRESH TOKENS (JWT Sessions)
-- ─────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS refresh_tokens (
  id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id    INT UNSIGNED NOT NULL,
  token      VARCHAR(512) NOT NULL UNIQUE,
  expires_at DATETIME NOT NULL,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  INDEX idx_user_id (user_id),
  INDEX idx_expires_at (expires_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ─────────────────────────────────────────────────────────────────
-- 13. AUDIT LOGS (Admin Activity History)
-- ─────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS audit_logs (
  id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id    INT UNSIGNED DEFAULT NULL,
  action     VARCHAR(255) NOT NULL,
  target     VARCHAR(255) DEFAULT NULL,
  meta       JSON DEFAULT NULL,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL,
  INDEX idx_user_id (user_id),
  INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ─────────────────────────────────────────────────────────────────
-- 14. NEWSLETTER SUBSCRIBERS
-- ─────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS newsletter_subscribers (
  id            INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  email         VARCHAR(255) NOT NULL UNIQUE,
  subscribed_at DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ─────────────────────────────────────────────────────────────────
-- 15. PASSWORD RESET OTPS
-- ─────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS password_reset_otps (
  id         INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  email      VARCHAR(255) NOT NULL,
  otp_code   VARCHAR(6) NOT NULL,
  expires_at DATETIME NOT NULL,
  used       TINYINT(1) DEFAULT 0,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_email (email),
  INDEX idx_expires_at (expires_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ─────────────────────────────────────────────────────────────────
-- 16. SYSTEM SETTINGS
-- ─────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS system_settings (
  id            INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  setting_key   VARCHAR(50) NOT NULL UNIQUE,
  setting_value TEXT DEFAULT NULL,
  updated_at    TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ─────────────────────────────────────────────────────────────────
-- 17. PAYPAL ORDERS (Replay Protection & Audit)
-- ─────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS paypal_orders (
  order_id        VARCHAR(100) PRIMARY KEY,
  purpose         VARCHAR(50) NOT NULL,
  expected_amount DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  captured_amount DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  user_id         INT UNSIGNED DEFAULT NULL,
  created_at      DATETIME DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_user_id (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET FOREIGN_KEY_CHECKS = 1;

-- ─────────────────────────────────────────────────────────────────
-- DEFAULT SEEDS
-- ─────────────────────────────────────────────────────────────────

-- Default Super Admin (password: Admin@123)
INSERT IGNORE INTO users (email, password_hash, role, is_active)
VALUES (
  'admin@gs-tulsa.org',
  '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/lewdP9kMzHTnRxTk6',
  'admin',
  1
);

-- Default System Settings
INSERT IGNORE INTO system_settings (setting_key, setting_value) VALUES
  ('site_name', 'Geophysical Society of Tulsa'),
  ('contact_email', 'contact@tulsa-gst.org'),
  ('dues_student', '80.00'),
  ('dues_professional', '110.00'),
  ('dues_corporate', '150.00'),
  ('currency', 'USD'),
  ('event_reminder_hours', '24');
