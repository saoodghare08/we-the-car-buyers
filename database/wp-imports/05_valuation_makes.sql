-- ============================================================================
-- WE THE CAR BUYERS — ADDITIONAL UAE CAR MAKES & MODELS (`05_valuation_makes.sql`)
-- Target table: `wtcb_valuation_makes`
-- Adds 30 popular UAE car brands from the WordPress Valuation Form with UAE models.
-- Preserves any custom models you may have already edited in `/admin/valuation-options`.
-- ============================================================================

SET NAMES utf8mb4;
SET time_zone = '+04:00';

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'Infiniti', '["QX80","QX60","QX50","QX55","Q50","Q60"]', 1, 30
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'Mitsubishi', '["Pajero","Montero Sport","Outlander","ASX","Eclipse Cross","Attrage","L200"]', 1, 31
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'Jeep', '["Wrangler","Grand Cherokee","Gladiator","Compass","Cherokee"]', 1, 32
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'Dodge', '["Charger","Challenger","Durango","RAM 1500"]', 1, 33
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'Volkswagen', '["Touareg","Teramont","Tiguan","Golf R","Golf GTI","Passat"]', 1, 34
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'Mazda', '["CX-9","CX-90","CX-5","CX-30","Mazda 6","Mazda 3"]', 1, 35
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'Chery', '["Tiggo 8 Pro","Tiggo 7 Pro","Tiggo 4 Pro","Arrizo 8"]', 1, 36
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'Changan', '["UNI-K","UNI-T","UNI-V","CS95","CS85","CS75 Plus","Eado Plus"]', 1, 37
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'GAC', '["GS8","Emkoo","Empow","GS3 Emzoom","GN8"]', 1, 38
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'Exeed', '["VX","TXL","RX","LX"]', 1, 39
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'BAIC', '["BJ40","BJ80","BJ60","X7","U5 Plus"]', 1, 40
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'Hongqi', '["E-HS9","HS5","HS7","H9","H5","Ousado"]', 1, 41
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'Great Wall', '["Tank 300","Tank 500","Poer"]', 1, 42
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'Volvo', '["XC90","XC60","XC40","S90"]', 1, 43
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'Jaguar', '["F-Pace","E-Pace","F-Type","XF"]', 1, 44
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'Cadillac', '["Escalade","XT6","XT5","XT4","CT5"]', 1, 45
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'Lincoln', '["Navigator","Aviator","Nautilus","Corsair"]', 1, 46
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'Genesis', '["GV80","GV70","G80","G70","G90"]', 1, 47
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'Suzuki', '["Jimny","Grand Vitara","Swift","Ciaz","Ertiga"]', 1, 48
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'Subaru', '["WRX","Forester","Outback","Crosstrek","BRZ"]', 1, 49
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'Renault', '["Koleos","Duster","Arkana","Megane"]', 1, 50
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'Peugeot', '["3008","5008","2008","508","Landtrek"]', 1, 51
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'Skoda', '["Kodiaq","Karoq","Octavia","Superb","Kushaq"]', 1, 52
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'Mini', '["Cooper","Countryman","Clubman"]', 1, 53
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'Ram', '["1500","1500 TRX","2500"]', 1, 54
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'Isuzu', '["D-Max","MU-X"]', 1, 55
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'Polestar', '["Polestar 2","Polestar 3","Polestar 4"]', 1, 56
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'Fiat', '["500","500X","Abarth 595"]', 1, 57
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'McLaren', '["720S","Artura","GT","570S"]', 1, 58
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;

INSERT INTO `wtcb_valuation_makes` (
  `make_name`, `models_json`, `is_active`, `sort_order`
) VALUES (
  'Rolls-Royce', '["Cullinan","Ghost","Wraith","Phantom"]', 1, 59
) ON DUPLICATE KEY UPDATE
  `is_active` = 1;
