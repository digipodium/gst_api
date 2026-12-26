-- ═════════════════════════════════════════════════════════════════
--  Geophysical Society of Tulsa (GST) — Clean Data-Only Backup
--  Target Hosting Database: digipsnw_gst_db
--  Generated: 2026-12-15T12:07:03.747Z
--  Safe for hosted MySQL / phpMyAdmin / cPanel import
--  (No CREATE DATABASE, no LOCK TABLES, no dev sessions)
-- ═════════════════════════════════════════════════════════════════

USE `digipsnw_gst_db`;

SET NAMES utf8mb4;
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET FOREIGN_KEY_CHECKS = 0;

-- ─────────────────────────────────────────────────────────────────
-- Table: users (23 rows)
-- ─────────────────────────────────────────────────────────────────
INSERT IGNORE INTO `users` (`id`, `email`, `password_hash`, `role`, `is_active`, `created_at`, `updated_at`) VALUES
  (1, 'admin@gs-tulsa.org', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/lewdP9kMzHTnRxTk6', 'admin', 1, '2026-06-30 16:35:40', '2026-06-30 16:35:40'),
  (2, 'admin@gst.com', '$2b$12$83zmxzaV5Bt0DkGKhG148OesmpRfuLTYa4FYm95iOZEttDHIAPF06', 'admin', 1, '2026-06-30 16:38:09', '2026-06-30 16:38:09'),
  (3, 'triplem656@gmail.com', '$2b$12$w7htwe.m96BlVvtrq/fXLuNfGZoskLF3gObhS5iKaRHjexrGoFEEG', 'member', 1, '2026-06-30 20:16:17', '2026-10-29 12:15:15'),
  (5, 'leon@mail.com', '$2b$12$mZcWKxfb5zm2S6h1olg5OuGJMZGXehpUsKDbn.0EId93FrjMb7I.y', 'executive', 1, '2026-07-04 11:58:43', '2026-09-22 16:55:41'),
  (6, 'albert@mail.com', '$2b$12$j2TVvYDc1JdDgQZ59CVCGet2DCupbhHCWfp2XFXAOe2eSj14rkEyi', 'member', 1, '2026-07-04 21:39:04', '2026-10-28 16:22:33'),
  (9, 'slroche314@gmail.com', '$2b$10$5fIVa1O5QJkcyxHr067f/uN/Z7vBZDhHHl8ujLyJGObO49p1mOiXW', 'executive', 1, '2026-10-31 17:48:20', '2026-10-31 17:48:20'),
  (10, 'snb928@gmail.com', '$2b$10$VklM28ZfnMlIn37M4goa2uhAKPUAxhzDNdJZm8Ncxseq.1ZTUdsv.', 'admin', 1, '2026-10-31 17:48:20', '2026-10-31 17:48:20'),
  (11, 'dklepacki@coterra.com', '$2b$10$uS0P6oiR6LJ2v9wNgsLNXObNwR.S11AV29otO5uLMGEYc7smCr3D.', 'member', 1, '2026-10-31 17:48:20', '2026-10-31 17:48:20'),
  (12, 'kw61fordpu@gmail.com', '$2b$10$EF9SgVEMu4BsMpGXugwsLens4cq2Ofpf2ynuVbmCPEAs8IzorqqTq', 'member', 1, '2026-10-31 17:48:20', '2026-10-31 17:48:20'),
  (13, 'keithwillsonreb@gmail.com', '$2b$10$MECwThI3DZlNNEjJCnfBdeS33jCaW3zYzjnXg831JabMkmIl2b22C', 'executive', 1, '2026-10-31 17:48:20', '2026-10-31 17:48:20'),
  (14, 'seskew2007@sbcglobal.net', '$2b$10$0jQfnD8AbnRvv1JO/lhQoO40d7selE8kD5EmuM.hilgYUaFvR2LZG', 'member', 1, '2026-10-31 17:48:20', '2026-10-31 17:48:20'),
  (15, 'phil@plxinc.us', '$2b$10$HNZ64XNKVGI7J.sqmXWSsex4NDOHddUwWTsFucHL85NbyUrSthu5C', 'member', 1, '2026-10-31 17:48:20', '2026-10-31 17:48:20'),
  (16, 'wmcmanthey@gmail.com', '$2b$10$s.BR/AuvqRAlGAv6umszAuCeWU.REuTCjmUY4R1Q5uV91J4YUMgZK', 'executive', 1, '2026-10-31 17:48:20', '2026-10-31 17:48:20'),
  (17, 'garyhoov@sbcglobal.net', '$2b$10$hmXQdZ6j57D4GdG2cKdEkOgzcRAv1Ze8R117oaZDGJd7KcCvwozwW', 'member', 1, '2026-10-31 17:48:21', '2026-10-31 17:48:21'),
  (18, 'bfisher@lithochim.com', '$2b$10$iq6EYtA4FlOYtVWXu9bJ/ecgDrItBeDSLHslnL0NCxXpimeIDlfqK', 'member', 1, '2026-10-31 17:48:21', '2026-10-31 17:48:21'),
  (19, 'tlcampb@yahoo.com', '$2b$10$vYF94Fg0kYIr6XUvhG73FelZkQdZWFCtxmWTjRMsPzqqFKG36BdUO', 'member', 1, '2026-10-31 17:48:21', '2026-10-31 17:48:21'),
  (20, 'dennis.langlois@tgs.com', '$2b$10$.bROVgMZuK9th0j86GAXb..GnykAJyPKr0d/gVNmg5OpeQHFfzPLm', 'executive', 1, '2026-10-31 17:48:21', '2026-10-31 17:48:21'),
  (21, 'shantanugst7@gmail.com', '$2b$10$F2lWh4DK1eth6SG4aMek3eO3rNiENvhuf.o56QfEFIzaENRVqlWMW', 'admin', 1, '2026-10-31 17:48:21', '2026-10-31 17:48:21'),
  (22, 'fredduffy@att.net', '$2b$10$gdDk7N0Z5smGNnKhy0S6POXmONkpWR7eZnhQ4VM2F5bLnXT.g5dUi', 'member', 1, '2026-10-31 17:48:21', '2026-10-31 17:48:21'),
  (23, 'mcleod1999@gmail.com', '$2b$10$pC43deRg4Yz/9OnObt7BdOnmOORIcL.2HIO0qwdbXxqnq5qlGslNy', 'executive', 1, '2026-10-31 17:48:21', '2026-10-31 17:48:21'),
  (24, 'magnolia.mclaughlin@okstate.edu', '$2b$10$oinH1F./ZXzXtfdWXWufeO3MSycds1o9Atc4IkVr9c8fyIavpg6MG', 'member', 1, '2026-10-31 17:48:21', '2026-10-31 17:48:21'),
  (25, 'johnmhooper@gmail.com', '$2b$10$K8t7QbV4iUczaRSH.s5G5OZy1FblMdgd8oS8Hm0krwBMURe23hAoW', 'executive', 1, '2026-10-31 17:48:22', '2026-10-31 17:48:22'),
  (26, 'cancerout@ymail.com', '$2b$10$Mnrmup9acwmk.D5YBUSIJ.MDLRoYN3QYwG7AuiLL7knzsuaJwz.Ae', 'member', 1, '2026-10-31 17:48:22', '2026-10-31 17:48:22');

-- ─────────────────────────────────────────────────────────────────
-- Table: members (22 rows)
-- ─────────────────────────────────────────────────────────────────
INSERT IGNORE INTO `members` (`id`, `member_id`, `user_id`, `email`, `avatar_url`, `first_name`, `last_name`, `phone`, `linkedin_url`, `company`, `job_title`, `experience`, `industry`, `motivation`, `referred`, `tier`, `status`, `is_executive`, `exec_position`, `exec_bio`, `exec_photo_url`, `joined_at`, `expires_at`, `updated_at`, `home_street`, `home_city`, `home_state`, `home_zip`, `privacy_policy`, `event_announcements`, `newsletter_opt_in`, `directory_visible`, `nickname`, `company_name`, `company_street`, `company_city`, `company_state`, `company_zip`, `company_phone`, `board_position`, `seg_status`, `university`, `degree`, `major`, `education`, `tgs_member`) VALUES
  (2, '51002442', 3, 'triplem656@gmail.com', 'http://localhost:5000/uploads/avatars/avatar-3-1783272513537.jpg', 'Mohammad', 'Mubassir', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 'professional', 'active', 0, NULL, NULL, NULL, '2026-06-30 20:16:17', '2027-06-30 20:16:17', '2026-10-30 13:27:11', NULL, NULL, NULL, NULL, 0, 1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'non-member', NULL, NULL, NULL, NULL, 0),
  (4, '51004134', 5, 'leon@mail.com', NULL, 'Leon', 'Kennedy', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 'professional', 'active', 1, NULL, NULL, NULL, '2026-07-04 11:58:43', '2027-07-04 11:58:43', '2026-10-30 13:27:11', NULL, NULL, NULL, NULL, 0, 1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'non-member', NULL, NULL, NULL, NULL, 0),
  (5, '51005743', 6, 'albert@mail.com', NULL, 'Albert', 'Wesker', NULL, NULL, 'Digipodium', 'Geophysist', '2-5 years', 'Geothermal Energy', 'some details here', 0, 'professional', 'active', 0, NULL, NULL, NULL, '2026-07-04 21:39:04', '2027-10-21 20:04:06', '2026-10-30 13:27:11', NULL, NULL, NULL, NULL, 0, 1, 1, 1, NULL, 'Digipodium', NULL, NULL, NULL, NULL, NULL, NULL, 'non-member', NULL, NULL, NULL, NULL, 0),
  (6, '51006258', 2, 'admin@gst.com', NULL, 'Admin', 'User', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 'professional', 'active', 0, NULL, NULL, NULL, '2026-07-05 22:51:35', '2028-07-05 22:51:35', '2026-10-30 13:27:11', NULL, NULL, NULL, NULL, 0, 1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'non-member', NULL, NULL, NULL, NULL, 0),
  (9, '51307957', 9, 'slroche314@gmail.com', NULL, 'Steven', 'Roche', '918 606-7236', NULL, 'Geophysical Consultant', 'Geophysicist', NULL, NULL, NULL, 0, 'professional', 'active', 1, NULL, NULL, NULL, '2019-08-16 00:00:00', '2027-08-01 23:59:59', '2026-10-31 17:48:20', '1762 newman place', 'carson city', 'NV', '89703', 1, 1, 1, 1, 'Steve', 'Geophysical Consultant', '1762 newman place', 'Carson City', 'NV', '89703', '918 606-7236', 'Director of Wandering and Wondering', 'active', 'Colorado School of Mines', 'Ph.D.', 'Geophysics', '[{\"year\":\"1997\",\"major\":\"Geophysics\",\"degree\":\"Ph.D.\",\"university\":\"Colorado School of Mines\"},{\"year\":\"1978\",\"major\":\"Geophysics\",\"degree\":\"Bachelors\",\"university\":\"University of California Riverside\"}]', 0),
  (10, '51307693', 10, 'snb928@gmail.com', NULL, 'Shannon', 'Jeffries', '918-939-9377', NULL, 'Jeffries Geophysical Consulting, LLC', 'Owner', NULL, NULL, NULL, 0, 'professional', 'active', 1, NULL, NULL, NULL, '2026-08-31 00:00:00', '2027-08-01 23:59:59', '2026-10-31 17:48:20', '10857 251st St', 'Beggs', 'Ok', '74421', 1, 1, 1, 1, NULL, 'Jeffries Geophysical Consulting, LLC', '10857 251st ST', 'Beggs', 'OK', '74421', '9189399377', 'Webmaster', 'active', 'Oklahoma State University', 'Masters', 'Geology', '[{\"year\":\"2011\",\"major\":\"Geology\",\"degree\":\"Masters\",\"university\":\"Oklahoma State University\"},{\"year\":\"\",\"major\":\"Geology\",\"degree\":\"Bachelors\",\"university\":\"Missouri State University\"}]', 0),
  (11, '51307744', 11, 'dklepacki@coterra.com', NULL, 'Doug', 'Klepacki', NULL, NULL, 'Coterra Energy', NULL, NULL, NULL, NULL, 0, 'corporate', 'expired', 0, NULL, NULL, NULL, '2019-09-01 00:00:00', '2020-08-01 23:59:59', '2026-10-31 17:48:20', '202 S. Cheyenne AveSte. 1500', 'Tulsa', 'Oklahoma', '74104', 0, 0, 0, 1, NULL, 'Coterra Energy', NULL, NULL, NULL, NULL, NULL, NULL, 'non-member', NULL, NULL, NULL, NULL, 0),
  (12, '51307949', 12, 'kw61fordpu@gmail.com', NULL, 'Kenton', 'West', '9185131785', NULL, 'retired', 'Retired', NULL, NULL, NULL, 0, 'professional', 'active', 0, NULL, NULL, NULL, '2019-09-09 00:00:00', '2027-08-01 23:59:59', '2026-10-31 17:48:20', '2532 Williamsburg St.', 'Bartlesville', 'OK', '74006', 1, 1, 1, 1, 'Kent', 'retired', '2532 Williamsburg St.', 'Bartlesville', 'OK', '74006', '918-513-1785', NULL, 'active', 'fort hays state', 'Bachelors', 'geology', '[{\"year\":\"1976\",\"major\":\"geology\",\"degree\":\"Bachelors\",\"university\":\"fort hays state\"},{\"year\":\"1979\",\"major\":\"geophysics\",\"degree\":\"Masters\",\"university\":\"New Mexico Institute of Mining and Technology\"}]', 0),
  (13, '51307914', 13, 'keithwillsonreb@gmail.com', NULL, 'Keith', 'Willson', '9182891926', NULL, 'None', 'na', NULL, NULL, NULL, 0, 'professional', 'active', 1, NULL, NULL, NULL, '2019-09-12 00:00:00', '2090-01-01 23:59:59', '2026-10-31 17:48:20', '8916 S Kingston Ave', 'Tulsa', 'Oklahoma', '74137', 1, 1, 1, 1, 'Keith', 'None', 'ns', 'n', 'na', 'ns', 'na', 'Advisor', 'active', 'Stanford University', 'Masters', 'Geophysics', '[{\"year\":\"1978\",\"major\":\"Geophysics\",\"degree\":\"Masters\",\"university\":\"Stanford University\"},{\"year\":\"1978\",\"major\":\"Physics\",\"degree\":\"Bachelors\",\"university\":\"Stanford University\"}]', 0),
  (14, '51307871', 14, 'seskew2007@sbcglobal.net', NULL, 'Sherwin', 'Eskew', NULL, NULL, 'WPX Energy', NULL, NULL, NULL, NULL, 0, 'professional', 'expired', 0, NULL, NULL, NULL, '2019-10-10 00:00:00', '2018-06-30 23:59:59', '2026-10-31 17:48:20', '6490 Lindsay Drive', 'Sapulpa', 'OK', '74066', 0, 0, 0, 1, NULL, 'WPX Energy', 'One Williams CenterrnP.O. Box 74172  MD 35', 'Tulsa', 'OK', '74101-3102', '918-576-8941', NULL, 'non-member', NULL, NULL, NULL, NULL, 0),
  (15, '51307887', 15, 'phil@plxinc.us', NULL, 'Phil', 'Lakin', '918-704-0555', NULL, 'PLX, Inc', 'President', NULL, NULL, NULL, 0, 'professional', 'active', 0, NULL, NULL, NULL, '2021-09-13 00:00:00', '2027-08-01 23:59:59', '2026-10-31 17:48:20', '12445 S. 75th E. Ave.', 'Bixby', 'Oklahoma', '74008', 1, 1, 1, 1, 'Phil', 'PLX, Inc', '12445 S. 75th E. Ave.', 'Bixby', 'Ok', '74008', '9187040555', NULL, 'emeritus', 'Texas Western', 'Bachelors', 'Physics', '[{\"year\":\"1966\",\"major\":\"Physics\",\"degree\":\"Bachelors\",\"university\":\"Texas Western\"}]', 1),
  (16, '51307694', 16, 'wmcmanthey@gmail.com', NULL, 'William', 'Manthey', '(405) 205-5290', NULL, 'AURORA ENERGY & TECHNOLOGY, LLC', 'Geophysicist/Geologist', NULL, NULL, NULL, 0, 'professional', 'active', 1, NULL, NULL, NULL, '2020-01-08 00:00:00', '2027-08-01 23:59:59', '2026-10-31 17:48:20', '8200 NW 82nd Street', 'Oklahoma City', 'OK', '73132', 1, 1, 1, 1, 'Bill', 'AURORA ENERGY & TECHNOLOGY, LLC', '8200 NW 82nd Street', 'Oklahoma City', 'OK', '73132', '(405) 205-5290', 'Geophysicist/Geologist', 'active', 'Michigan Technological University', 'Bachelors', 'Geophysics', '[{\"year\":\"1975\",\"major\":\"Geophysics\",\"degree\":\"Bachelors\",\"university\":\"Michigan Technological University\"}]', 0),
  (17, '53308882', 17, 'garyhoov@sbcglobal.net', NULL, 'Gary', 'Hoover', '918 397 0881', NULL, 'Dawson Geopysical Company', 'Director', NULL, NULL, NULL, 0, 'professional', 'active', 0, NULL, NULL, NULL, '2020-01-07 00:00:00', NULL, '2026-10-31 17:48:21', '2919 Ridge Court', 'Bartlesville', 'Oklahoma', '74006', 1, 1, 1, 1, NULL, 'Dawson Geopysical Company', '508 West Wall, Suite 800', 'Midland', 'Texas', '79701', '4326843000', NULL, 'emeritus', 'University of Nebraska, Lincoln', 'Bachelors', 'Physics & Math', '[{\"year\":\"1961\",\"major\":\"Physics & Math\",\"degree\":\"Bachelors\",\"university\":\"University of Nebraska, Lincoln\"},{\"year\":\"1968\",\"major\":\"Physics\",\"degree\":\"Ph.D.\",\"university\":\"Kansas State University, Manhattan\"}]', 0),
  (18, '53351038', 18, 'bfisher@lithochim.com', NULL, 'Berton', 'Fisher', '9185272332', NULL, 'Lithochimeia, LLC', 'Managing Principal', NULL, NULL, NULL, 0, 'professional', 'active', 0, NULL, NULL, NULL, '2024-10-24 00:00:00', '2027-08-01 23:59:59', '2026-10-31 17:48:21', '3622 South Yorktown Avenue', 'Tulsa', 'OK', '74105', 1, 1, 0, 1, 'Bert', 'Lithochimeia, LLC', '3622 S. Yorktown Ave', 'Tulsa', 'US', '74105', '9185272332', NULL, 'non-member', 'Yale University', 'Bachelors', 'Geology & Geophysics', '[{\"year\":\"1973\",\"major\":\"Geology & Geophysics\",\"degree\":\"Bachelors\",\"university\":\"Yale University\"},{\"year\":\"1976\",\"major\":\"Earth Sciences\",\"degree\":\"Masters\",\"university\":\"Case Western Reserve University\"},{\"year\":\"1979\",\"major\":\"Earth Sciences\",\"degree\":\"Ph.D.\",\"university\":\"Case Western Reserve University\"}]', 1),
  (19, '51307884', 19, 'tlcampb@yahoo.com', NULL, 'Tammy', 'Campbell', '9182098045', NULL, 'Crescent Energy/Vital Energy', 'Geoscience Manager', NULL, NULL, NULL, 0, 'professional', 'active', 0, NULL, NULL, NULL, '2021-09-13 00:00:00', '2027-08-01 23:59:59', '2026-10-31 17:48:21', '10842 S 94TH EAST AVE', 'TULSA', 'Co', '74133', 1, 1, 1, 1, NULL, 'Crescent Energy/Vital Energy', '521 E 2nd St. Suite 900', 'Tulsa', 'OK', '74120', '918-858-5072', NULL, 'active', 'Colorado School of Mines', 'Bachelors', 'Geophysical Engineering', '[{\"year\":\"1998\",\"major\":\"Geophysical Engineering\",\"degree\":\"Bachelors\",\"university\":\"Colorado School of Mines\"},{\"year\":\"2024\",\"major\":\"Energy Business\",\"degree\":\"Masters\",\"university\":\"University of Tulsa\"}]', 1),
  (20, '51307923', 20, 'dennis.langlois@tgs.com', NULL, 'Dennis', 'Langlois', '17137036830', NULL, 'TGS', 'Project Development and Sales', NULL, NULL, NULL, 0, 'corporate', 'expired', 1, NULL, NULL, NULL, '2022-08-25 00:00:00', '2023-08-01 23:59:59', '2026-10-31 17:48:21', '10451 Clay Road', 'Houston', 'TX', '77041', 1, 1, 1, 1, NULL, 'TGS', '10451 Clay Road', 'Houston', 'TX', '77041', '17137036830', 'Project Development and Sales', 'active', 'URL', 'Bachelors', 'Everyday living', '[{\"year\":\"1979\",\"major\":\"Everyday living\",\"degree\":\"Bachelors\",\"university\":\"URL\"}]', 1),
  (21, '61761524', 21, 'shantanugst7@gmail.com', NULL, 'Shantanu', 'Singh', '8327589238', NULL, 'CatSeis Consulting LLC', 'Geophysical consultant', NULL, NULL, NULL, 0, 'professional', 'active', 1, NULL, NULL, NULL, '2026-08-31 00:00:00', '2027-08-01 23:59:59', '2026-10-31 17:48:21', '12010 S Pittsburg Ave', 'Tulsa', 'OK', '74137', 1, 1, 1, 1, NULL, 'CatSeis Consulting LLC', '12010 S Pittsburg Ave', 'Tulsa', 'OK', '74137', '8327589238', 'Treasurer', 'active', 'Texas A&M University, College Station', 'Masters', 'Geophysics', '[{\"year\":\"2005\",\"major\":\"Geophysics\",\"degree\":\"Masters\",\"university\":\"Texas A&M University, College Station\"}]', 1),
  (22, '69274216', 22, 'fredduffy@att.net', NULL, 'Fred', 'Duffy', '5124228827', NULL, 'retired', 'blank', NULL, NULL, NULL, 0, 'professional', 'active', 0, NULL, NULL, NULL, '2023-10-14 00:00:00', '2027-08-01 23:59:59', '2026-10-31 17:48:21', '411 N 84th Place', 'Broken Arrow', 'Oklahoma', '74014', 1, 1, 1, 1, 'Fred', 'retired', 'blank', 'blank', 'blank', 'blank', 'blank', NULL, 'non-member', 'CUNY', 'Bachelors', 'Geology', '[{\"year\":\"1975\",\"major\":\"Geology\",\"degree\":\"Bachelors\",\"university\":\"CUNY\"},{\"year\":\"1977\",\"major\":\"Geology\",\"degree\":\"Masters\",\"university\":\"Ball State University\"}]', 1),
  (23, '70473976', 23, 'mcleod1999@gmail.com', NULL, 'John', 'McLeod', '9189260258', NULL, 'Source Rocks International', 'Founder', NULL, NULL, NULL, 0, 'professional', 'active', 1, NULL, NULL, NULL, '2023-11-09 00:00:00', '2027-08-01 23:59:59', '2026-10-31 17:48:21', '7928 South Quebec Avenue', 'TULSA', 'OK', '74136', 1, 1, 1, 1, NULL, 'Source Rocks International', '321 South Boston Avenue, Suite 201', 'Tulsa', 'OK', '74103', '9189260258', 'Self', 'non-member', 'Northern Illinois University', 'Masters', 'Geology', '[{\"year\":\"1979\",\"major\":\"Geology\",\"degree\":\"Masters\",\"university\":\"Northern Illinois University\"}]', 1),
  (24, '73498655', 24, 'magnolia.mclaughlin@okstate.edu', NULL, 'Magnolia', 'McLaughlin', '4046155004', NULL, 'Oklahoma State University', 'Graduate Student', NULL, NULL, NULL, 0, 'student', 'expired', 0, NULL, NULL, NULL, '2025-10-14 00:00:00', '2025-02-27 23:59:59', '2026-10-31 17:48:21', 'PO Box 721322', 'Oklahoma City', 'Oklahoma', '73172', 1, 1, 1, 1, NULL, 'Oklahoma State University', '105 Noble Research Ctr', 'Stillwater', 'Oklahoma', '74078', '(405) 744-6358', NULL, 'student', 'Oklahoma State University', 'Ph.D.', 'Geology', '[{\"year\":\"2026\",\"major\":\"Geology\",\"degree\":\"Ph.D.\",\"university\":\"Oklahoma State University\"},{\"year\":\"2023\",\"major\":\"Geosciences\",\"degree\":\"Masters\",\"university\":\"Georgia State University\"},{\"year\":\"2023\",\"major\":\"Geosciences\",\"degree\":\"Bachelors\",\"university\":\"Georgia State University\"}]', 0),
  (25, '78977983', 25, 'johnmhooper@gmail.com', NULL, 'John', 'Hooper', '4054088367', NULL, 'PetroSEIS L.P.', 'Managing Partner', NULL, NULL, NULL, 0, 'professional', 'expired', 1, NULL, NULL, NULL, '2025-09-18 00:00:00', '2025-08-01 23:59:59', '2026-10-31 17:48:22', '4805 Crystal Lake Rd', 'Norman', 'Oklahoma', '73072', 1, 1, 1, 1, NULL, 'PetroSEIS L.P.', '4805 Crystal Lake Rd', 'Norman', 'Oklahoma', '73072', '4054088367', 'Chair', 'active', 'Iowa State University', 'Bachelors', 'Geology', '[{\"year\":\"1974\",\"major\":\"Geology\",\"degree\":\"Bachelors\",\"university\":\"Iowa State University\"},{\"year\":\"1978\",\"major\":\"Geology\",\"degree\":\"Masters\",\"university\":\"Iowa State University\"}]', 0),
  (26, '95865734', 26, 'cancerout@ymail.com', NULL, 'William', 'Benzing', '9182025713', NULL, 'Spartan College of Aeronautics and Technology', 'Adjunct Physics Teacher', NULL, NULL, NULL, 0, 'professional', 'active', 0, NULL, NULL, NULL, '2025-12-31 00:00:00', '2027-08-01 23:59:59', '2026-10-31 17:48:22', '5126 S Wheeling Ave, Apt 107', 'Tulsa', 'Oklahoma', '74105', 1, 1, 1, 1, NULL, 'Spartan College of Aeronautics and Technology', '8820 East Pine Street', 'Tulsa', 'Oklahoma', '74115', '9188315313', NULL, 'non-member', 'University of Hawaii', 'Bachelors', 'Geoscience', '[{\"year\":\"1969\",\"major\":\"Geoscience\",\"degree\":\"Bachelors\",\"university\":\"University of Hawaii\"},{\"year\":\"1974\",\"major\":\"Geophysical Sciences\",\"degree\":\"Ph.D.\",\"university\":\"University of Chicago\"}]', 0);

-- ─────────────────────────────────────────────────────────────────
-- Table: events (2 rows)
-- ─────────────────────────────────────────────────────────────────
INSERT IGNORE INTO `events` (`id`, `title`, `event_type`, `category`, `description`, `detailed_summary`, `speaker_name`, `speaker_org`, `event_date`, `start_time`, `end_time`, `duration_minutes`, `rsvp_deadline`, `location_name`, `location_address`, `location_type`, `location_url`, `capacity`, `ticket_cost`, `member_ticket_cost`, `non_member_ticket_cost`, `register_url`, `status`, `featured`, `color`, `banner_url`, `video_url`, `revenue`, `created_by`, `created_at`, `updated_at`, `speaker_image_url`, `speaker_bio`) VALUES
  (9, 'Q4 Technical Luncheon — Basin Analysis Deep Dive', 'Technical Luncheon', NULL, 'Join us for an in-depth discussion on the latest developments in Tulsa Basin exploration. Our keynote speaker will walk through seismic interpretation techniques and basin modelling workflows used in current production projects.', NULL, 'Dr. Sarah Mitchell', 'University of Tulsa – Geosciences Dept.', '2026-10-04 00:00:00', '00:30:00', '02:00:00', 90, '2026-09-29 00:00:00', NULL, 'Tulsa Country Club, 701 N Union Ave, Tulsa, OK 74127', 'physical', NULL, 100, '0.00', '25.00', '35.00', NULL, 'upcoming', 0, 'teal', NULL, 'https://www.youtube.com/watch?v=dQw4w9WgXcQ', '0.00', 2, '2026-09-04 22:53:38', '2026-09-05 10:28:21', NULL, 'Dr. Mitchell is an award-winning geoscientist specializing in structural geology and basin modeling.'),
  (10, 'Q4 Technical Luncheon — Basin Analysis Deep Dive', 'Technical Luncheon', NULL, 'Join us for an in-depth discussion on the latest developments in Tulsa Basin exploration. Our keynote speaker will walk through seismic interpretation techniques and basin modelling workflows used in current production projects.', NULL, 'Dr. Sarah Mitchell', 'University of Tulsa – Geosciences Dept.', '2026-11-22 00:00:00', '11:30:00', '13:00:00', 90, '2026-11-17 00:00:00', 'Tulsa Country Club', '701 N Union Ave, Tulsa, OK 74127', 'physical', NULL, 150, '0.00', '25.00', '35.00', NULL, 'upcoming', 0, 'teal', NULL, 'https://www.youtube.com/watch?v=dQw4w9WgXcQ', '0.00', 2, '2026-10-23 11:02:56', '2026-10-23 11:02:56', NULL, 'Dr. Mitchell is an award-winning geoscientist specializing in structural geology and basin modeling.');

-- ─────────────────────────────────────────────────────────────────
-- Table: event_gallery (0 rows)
-- ─────────────────────────────────────────────────────────────────
-- (no rows)

-- ─────────────────────────────────────────────────────────────────
-- Table: event_keynotes (0 rows)
-- ─────────────────────────────────────────────────────────────────
-- (no rows)

-- ─────────────────────────────────────────────────────────────────
-- Table: event_registrations (6 rows)
-- ─────────────────────────────────────────────────────────────────
INSERT IGNORE INTO `event_registrations` (`id`, `event_id`, `user_id`, `attendee_name`, `attendee_email`, `company`, `dietary_notes`, `attendee_type`, `guests`, `payment_method`, `payment_status`, `amount_paid`, `registered_at`, `reminder_sent`) VALUES
  (8, 9, 5, 'Leon Kennedy', 'leon@mail.com', 'Digipodium', NULL, 'member', '[\"Ada Wong\"]', 'at_door', 'paid', '50.00', '2026-09-05 09:59:26', 0),
  (9, 9, 5, 'Leon Kennedy', 'leon@mail.com', NULL, NULL, 'member', '[]', 'at_door', 'refunded', '25.00', '2026-09-22 16:55:58', 0),
  (10, 9, NULL, 'Ada Wong', 'mtriplem656@gmail.com', NULL, NULL, 'member', '[\"my guest\"]', 'at_door', 'refunded', '50.00', '2026-09-22 16:57:34', 0),
  (11, 10, NULL, 'Ada Wong', 'mtriplem656@gmail.com', 'DP', 'Protien rich foods', 'member', '[\"tbd\"]', 'at_door', 'paid', '50.00', '2026-10-23 11:03:38', 0),
  (12, 10, NULL, 'Ram Lal', 'ram@mail.com', 'dp', NULL, 'member', '[]', 'at_door', 'refunded', '25.00', '2026-10-28 16:15:10', 0),
  (13, 10, 5, 'Leon Kennedy', 'leon@mail.com', NULL, NULL, 'member', '[]', 'card', 'pending', '25.00', '2026-11-02 10:05:15', 0);

-- ─────────────────────────────────────────────────────────────────
-- Table: resources (0 rows)
-- ─────────────────────────────────────────────────────────────────
-- (no rows)

-- ─────────────────────────────────────────────────────────────────
-- Table: donations (0 rows)
-- ─────────────────────────────────────────────────────────────────
-- (no rows)

-- ─────────────────────────────────────────────────────────────────
-- Table: sponsors (2 rows)
-- ─────────────────────────────────────────────────────────────────
INSERT IGNORE INTO `sponsors` (`id`, `name`, `logo_url`, `website_url`, `tier`, `is_active`, `sort_order`, `created_at`, `updated_at`) VALUES
  (1, 'Events By Evara', '/uploads/sponsors/sponsor-logo-2-1788444031443.jpg', 'https://digipodium.com', 'platinum', 1, 0, '2026-09-03 19:32:53', '2026-09-22 17:03:05'),
  (2, 'Digipodium', '/uploads/sponsors/sponsor-logo-2-1788445803560.png', 'https://digipodium.com', 'gold', 1, 1, '2026-09-03 20:00:12', '2026-09-22 17:03:05');

-- ─────────────────────────────────────────────────────────────────
-- Table: sponsor_enquiries (3 rows)
-- ─────────────────────────────────────────────────────────────────
INSERT IGNORE INTO `sponsor_enquiries` (`id`, `company_name`, `contact_name`, `email`, `phone`, `tier_interest`, `message`, `status`, `created_at`) VALUES
  (1, 'Digipodium', 'Mubassir', 'mubassir@digipodium.com', '1234567890', 'Gold', 'tell me something', 'new', '2026-09-08 10:42:25'),
  (2, 'Digipodium', 'Mubassir', 'mubassir@digipodium.com', '1234567890', 'Gold', 'tell me something', 'new', '2026-09-08 10:44:53'),
  (3, 'BBDU', 'dasjkh', 'bbd@mail.com', '16567', 'Gold', 'sdjfh', 'read', '2026-09-22 17:01:02');

-- ─────────────────────────────────────────────────────────────────
-- Table: contact_inquiries (3 rows)
-- ─────────────────────────────────────────────────────────────────
INSERT IGNORE INTO `contact_inquiries` (`id`, `name`, `email`, `subject`, `message`, `is_read`, `created_at`) VALUES
  (1, 'Mohammad Mubassir', 'triplem656@gmail.com', 'membership', 'some membership enquiry', 1, '2026-07-16 20:07:07'),
  (2, 'Digipodium Students', 'digipodiumstudents@gmail.com', 'membership', 'tell me something', 1, '2026-09-08 10:22:21'),
  (3, 'john stewart', 'stewart@mail.com', 'membership', 'my message', 1, '2026-09-22 17:04:01');

-- ─────────────────────────────────────────────────────────────────
-- Table: newsletter_subscribers (0 rows)
-- ─────────────────────────────────────────────────────────────────
-- (no rows)

-- ─────────────────────────────────────────────────────────────────
-- Table: audit_logs (8 rows)
-- ─────────────────────────────────────────────────────────────────
INSERT IGNORE INTO `audit_logs` (`id`, `user_id`, `action`, `target`, `meta`, `created_at`) VALUES
  (1, 2, 'SPONSOR_ENQUIRY_STATUS_UPDATED', 'sponsor_enquiry:3', '{\"status\":\"read\",\"enquiry_id\":\"3\"}', '2026-10-29 11:53:08'),
  (2, 2, 'MEMBER_STATUS_CHANGE', 'member:7', '{\"member_id\":\"7\",\"new_status\":\"active\"}', '2026-10-29 12:28:58'),
  (3, 2, 'MEMBER_STATUS_CHANGE', 'member:7', '{\"member_id\":\"7\",\"new_status\":\"inactive\"}', '2026-10-29 12:29:01'),
  (4, 2, 'PAYMENT_STATUS_UPDATED', 'registration:12', '{\"payment_status\":\"refunded\",\"registration_id\":\"12\"}', '2026-10-29 12:56:11'),
  (5, 2, 'MEMBER_STATUS_CHANGE', 'member:7', '{\"member_id\":\"7\",\"new_status\":\"active\"}', '2026-10-29 13:40:11'),
  (6, 2, 'MEMBER_DELETED', 'member:8', '{\"member_id\":\"8\"}', '2026-11-02 09:24:45'),
  (7, 2, 'MEMBER_DELETED', 'member:7', '{\"member_id\":\"7\"}', '2026-11-02 09:24:48'),
  (8, 2, 'MEMBER_DELETED', 'member:3', '{\"member_id\":\"3\"}', '2026-11-02 09:24:55');

-- ─────────────────────────────────────────────────────────────────
-- Table: system_settings (6 rows)
-- ─────────────────────────────────────────────────────────────────
INSERT IGNORE INTO `system_settings` (`id`, `setting_key`, `setting_value`, `updated_at`) VALUES
  (1, 'global_event_fee', '35.00', '2026-07-06 10:36:22'),
  (2, 'member_ticket_cost', '25', '2026-07-06 19:47:48'),
  (3, 'non_member_ticket_cost', '35', '2026-07-06 19:47:48'),
  (4, 'tier_student_price', '70', '2026-09-08 10:00:20'),
  (5, 'tier_professional_price', '110', '2026-07-06 19:47:48'),
  (6, 'tier_corporate_price', '160', '2026-09-08 10:00:40');

SET FOREIGN_KEY_CHECKS = 1;
