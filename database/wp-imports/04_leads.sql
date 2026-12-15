-- ============================================================================
-- WE THE CAR BUYERS — HISTORICAL SELLER VALUATION LEADS (`04_leads.sql`)
-- Target table: `wtcb_leads`
-- Imports genuine Seller Valuation (Form 3722) & Home Inspection (Form 3884) leads
-- from Feb 2024 – Nov 2026 as `status = 'archived'` so they do not clutter New Leads.
-- Safe to re-run: checks `subject` marker to prevent duplicate rows.
-- ============================================================================

SET NAMES utf8mb4;
SET time_zone = '+04:00';

INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mathew Koskoski', '+971509566541', 'koskoski@gmail.com', 'Chevrolet', 'Corvette',
  '2005', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #4', 'Option: Full Option | Details: 6.0 liter manual transmission',
  'archived', 1, '2024-02-16 16:02:13'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #4'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Jozo Raz', '+971505552436', 'halot@gmail.com', 'BMW', '740li',
  '2010', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #5', 'Option: Full Option | Details: 3.0',
  'archived', 1, '2024-02-20 17:51:00'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #5'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'saad sacdi', '+971582333745', 'sadisaax9@gmail.com', 'Audi', 's7',
  '2024', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #6', 'Option: Mid Option | Details: 3.0',
  'archived', 1, '2024-02-21 16:21:33'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #6'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'saad sacdi', '+971582333745', 'saadisaax9@icloud.com', 'Dubai', 'WP Home Inspection #7', 'dtyh5yjtynn3tyn35yn',
  'archived', 1, '2024-02-21 16:24:46'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Home Inspection #7'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Muhammed K', '+971523173961', 'mohdfaya12@icloud.com', 'Dodge', 'Charger',
  '2020', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #11', 'Option: Full Option | Details: Dodge charger Usa spec Model 2020 Petfect conddition Neat and clean interior and exterior Vehicle is perfectly in good condition Rta pass done Chaise number ;2C3CDXBG7LH233320',
  'archived', 1, '2024-02-25 01:47:33'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #11'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Romeo Monterola Jr', '+971589147115', 'reburnx@gmail.com', 'Nissan', 'Xtrail',
  '2011', '260,000 - and more', 'Dubai', 'WP Valuation Lead #12', 'Option: Mid Option | Details: 2.0',
  'archived', 1, '2024-02-28 22:56:23'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #12'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'ELLEN JOY CLAVE', '+971588041522', 'claveellenjoy@gmail.com', 'Porsche', 'CAYENNE GTS',
  '2014', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #13', 'Option: Full Option | Details: V8 ENGINE',
  'archived', 1, '2024-03-04 07:37:32'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #13'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'ELLEN JOY CLAVE', '+971588041522', 'claveellenjoy@gmail.com', 'Hyundai', 'TUCSON',
  '2020', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #14', 'Option: Basic | Details: 2.0L ENGINE',
  'archived', 1, '2024-03-04 07:41:10'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #14'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Harsh V', '+971521383651', 'harshvaya7@gmail.com', 'BMW', 'M550i xDrive',
  '2019', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #16', 'Option: Full Option | Details: V8',
  'archived', 1, '2024-03-18 07:48:32'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #16'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'M Chaarani', '+971565003627', 'mchaarani90@gmail.com', 'Mazda', 'Mazda 3 intense',
  '2020', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #17', 'Option: Full Option | Details: 2.0',
  'archived', 1, '2024-03-18 08:13:21'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #17'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Aravind Kanniah', '+971559567881', 'aravind.kanniah@informa.com', 'BMW', 'X3 30i M sport',
  '2018', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #26', 'Option: Full Option | Details: 2. 0L',
  'archived', 1, '2024-04-27 08:02:14'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #26'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Harsh V', '+971521383651', 'harshvaya7@gmail.com', 'BMW', 'M550i',
  '2019', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #40', 'Option: Full Option | Details: V8, warranty and service contract until 2026',
  'archived', 1, '2024-06-03 09:34:10'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #40'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Adam Charles', '+971567457889', 'uhusman@hotmail.com', 'Toyota', 'Corolla Cross Hybrid',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #75', 'Option: Basic | Details: 1.8 Hybrid',
  'archived', 1, '2024-08-02 14:12:00'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #75'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'ok ok', '+971508054765', 'jguh@guvh.com', 'Acura', 'ok',
  '2024', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #182', 'Option: Full Option | Details: ok',
  'archived', 1, '2024-12-02 08:26:33'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #182'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Amit Vichare', '+971509239896', 'amitvichare03@gmail.com', 'Jaguar', 'XE Rsport',
  '2016', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #183', 'Option: Mid Option | Details: 2.0',
  'archived', 1, '2024-12-03 09:15:03'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #183'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Hisham Ashour', '+971585599538', 'hisham772003@yahoo.com', 'Nissan', 'Pathfinder',
  '2018', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #207', 'Option: Full Option | Details: SV 3.5 7 Seater',
  'archived', 1, '2024-12-28 18:08:01'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #207'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Hisham Ashour', '+971585599538', 'hisham772003@yahoo.com', 'Nissan', 'Pathfinder',
  '2018', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #210', 'Option: Full Option | Details: 3.5 SV 7 seater',
  'archived', 1, '2024-12-29 13:14:55'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #210'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'captain khan', '+971561219002', 'f.you.up@gmail.com', 'Bentley', 'ferrari',
  '2022', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #239', 'Option: Full Option | Details: 10 litre',
  'archived', 1, '2025-01-22 11:26:52'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #239'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammad Saleh Ebrar', '+971504898232', 'mohammadsalehebrar@gmail.com', 'Toyota', 'Corolla',
  '2020', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #253', 'Option: Mid Option | Details: 1.6',
  'archived', 1, '2025-05-23 15:51:28'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #253'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'HABEEB ABDULLAH', '+971505923467', 'ansariheena220@gmail.com', 'Lexus', 'is300',
  '2021', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #277', 'Option: Mid Option | Details: engine',
  'archived', 1, '2025-06-23 09:47:26'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #277'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'hassan ali', '+971529023192', 'h.almarzoooqi@yahoo.com', 'Mercedes-Benz', 'C200',
  '2015', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #280', 'Option: Full Option | Details: 2.0',
  'archived', 1, '2025-06-29 18:39:38'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #280'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Haitham Mustafa', '+971555350291', 'haitham-3-2@hotmail.com', 'Chevrolet', 'Blazer RS AWD Full Option',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #285', 'Option: Full Option | Details: 3.5 L V6, GCC specs, Al Ghandi warranty until June 2028,',
  'archived', 1, '2025-07-04 09:17:22'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #285'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'mahra almarri', '+971566595225', 'mahra.almarri3964@hotmail.com', 'Jetour', 'T2',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #297', 'Option: Full Option | Details: 8400km-warranty and sercive contract',
  'archived', 1, '2025-07-10 07:38:01'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #297'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mariam Shmed', '+971556660756', 'mariam6061@hotmail.com', 'Porsche', 'Macan',
  '2022', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #301', 'Option: Full Option | Details: 3.0',
  'archived', 1, '2025-07-13 16:02:26'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #301'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mahmoud Hussien', '+971501077996', 'm.hussien.atef@gmail.com', 'BMW', 'X5 35i Drive',
  '2017', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #303', 'Option: Mid Option | Details: 3.0L , first owner , GCC specs , Accident free',
  'archived', 1, '2025-07-14 05:27:27'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #303'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'TOMASZ MOSAKOWSKI', '+971582424975', 'tomaszmosakowski@tlen.pl', 'Jeep', 'Grand Cherokee Limited',
  '2023', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #308', 'Option: Full Option | Details: 3.6L Plus',
  'archived', 1, '2025-07-16 08:32:46'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #308'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Md Sohazur Islam Sozib', '+971585510762', 'mdsohazurislam@gmail.com', 'Mercedes-Benz', 'C 300',
  '2013', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #310', 'Option: Full Option | Details: 1.6L',
  'archived', 1, '2025-07-17 03:14:16'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #310'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Suraj singh', '+919050915297', 'surajsain567@gmail.com', 'Abarth', '2024',
  '2024', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #311', 'Option: Full Option | Details: 5lak',
  'archived', 1, '2025-07-17 12:40:38'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #311'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Trish Naicker', '+971545678220', 'trishanaidoo26@gmail.com', 'Haval', 'H6 GT',
  '2023', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #314', 'Option: Full Option | Details: 2023 Haval H6 GT – Fully Loaded | ~60,000 km | Excellent Condition 🚗 Features: • 2.0L Turbo Petrol | FWD | 7-speed Dual-Clutch • Full Haval Service History | ~60,000 km • Sleek coupe-style design with panoramic sunroof • 12.3” Touchscreen, Wireless Apple CarPlay/Android Auto • 360° Camera, Auto Parking Assist, Adaptive Cruise Control, heads up display • Heated GT seats, Alcantara trim, dual-zone climate control • 19” Alloys with Michelin tyres | Powered Tailgate • 5-Star ANCAP Safety | 7-year unlimited km warranty 🧾 Extras: • Fuel-efficient (8.4L/100km) • Spacious boot (392–1390L) • Still under warranty 📞 Contact: DM or comment on this post.',
  'archived', 1, '2025-07-18 17:21:01'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #314'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Marwa M', '+971569050262', 'marwa.shekfa@gmail.com', 'Mercedes-Benz', 'CLA250',
  '2020', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #319', 'Option: Full Option | Details: Amg body kit',
  'archived', 1, '2025-07-24 15:33:32'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #319'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Essa Ahmad', '+971506888081', 'essa63@hotmail.com', 'Ford', 'Taurus',
  '2013', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #324', 'Option: Full Option | Details: A',
  'archived', 1, '2025-07-27 11:00:03'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #324'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohamed Ali', '+971501771805', 'a_999a_@hotmail.com', 'Honda', 'CR-V',
  '2011', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #325', 'Option: Mid Option | Details: 2.0',
  'archived', 1, '2025-07-27 21:46:37'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #325'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Fouzia Ali', '+971558805661', 'shabeer.ibr@gmail.com', 'Mitsubishi', 'Pajero',
  '2015', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #328', 'Option: Mid Option | Details: 3.5 GLS',
  'archived', 1, '2025-07-29 15:43:31'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #328'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammed Al kindi', '+971547777510', 'mohammed.alkindi5@outlook.com', 'Chevrolet', '2021',
  '2021', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #343', 'Option: Full Option | Details: Silverado',
  'archived', 1, '2025-08-02 23:12:14'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #343'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ebrahim Alawadhi', '+971555505950', 'uoe5@hotmail.com', 'Jeep', 'sahari',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #345', 'Option: Full Option | Details: White Jeep Wrangler. Under warranty.',
  'archived', 1, '2025-08-03 17:24:45'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #345'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'eman Faisal', '+971507579854', 'emanfdm@gmail.com', 'Audi', 'qx',
  '2022', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #346', 'Option: Full Option | Details: 3.0l',
  'archived', 1, '2025-08-03 19:40:30'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #346'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ali Ali', '+971507579854', 'ali@gmail.com', 'Audi', 'Qx',
  '2022', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #347', 'Option: Mid Option | Details: 2 l',
  'archived', 1, '2025-08-03 20:00:15'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #347'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'eman eman', '+971507579854', 'emanfdm@gmail.com', 'Alfa Romeo', 'qx',
  '2021', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #348', 'Option: Mid Option | Details: 2l',
  'archived', 1, '2025-08-03 20:16:49'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #348'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'eman eman', '+971507579854', 'eman@gmail.com', 'Audi', 'rx',
  '2022', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #349', 'Option: Mid Option | Details: 2l',
  'archived', 1, '2025-08-03 21:01:03'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #349'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'eman eman', '+971507579854', 'eman@gmail.com', 'Aston Martin', 'qx',
  '2021', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #350', 'Option: Mid Option | Details: 2l',
  'archived', 1, '2025-08-03 21:02:18'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #350'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'eman eman', '+971507579854', 'eman@gmail.com', 'Acura', 'qx',
  '2022', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #351', 'Option: Mid Option | Details: 2.0',
  'archived', 1, '2025-08-03 21:16:38'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #351'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'eman eman', '+971507579854', 'eman@gmail.com', 'Audi', 'qx',
  '2022', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #352', 'Option: Mid Option | Details: 2.0',
  'archived', 1, '2025-08-03 21:25:49'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #352'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'eman eman', '+971507579854', 'eman@gmail.com', 'Alfa Romeo', 'qx',
  '2022', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #353', 'Option: Basic | Details: 2.0',
  'archived', 1, '2025-08-03 21:38:56'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #353'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'eman eman', '+971507579854', 'eman@gmail.com', 'Alfa Romeo', '200',
  '2023', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #354', 'Option: Mid Option | Details: 2.0',
  'archived', 1, '2025-08-03 21:42:07'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #354'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Cham Singh', '+971525968557', 'chamms052015@gmail.com', 'Mercedes-Benz', 'GLB 35AMG',
  '2023', '0 - 20,000', 'Dubai', 'WP Valuation Lead #355', 'Option: Full Option | Details: 2.0L T',
  'archived', 1, '2025-08-04 03:14:47'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #355'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Conor Hynes', '+971565482517', 'ch29_-@hotmail.com', 'Volkswagen', 'Golf',
  '2016', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #357', 'Option: Mid Option | Details: 2.0L Turbocharged',
  'archived', 1, '2025-08-04 06:05:50'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #357'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Kian Bahman', '+989118310911', 'kianbahman1980@gmail.com', 'Toyota', 'Camery',
  '2007', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #358', 'Option: Full Option | Details: 2.4liter',
  'archived', 1, '2025-08-04 20:10:41'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #358'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'yehosha Mohammad', '+971551330409', 'yehoshamatta@gmail.com', 'Nissan', 'Sunny',
  '2019', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #359', 'Option: Mid Option | Details: Nissan sunny Model 2019 Kilometer - Mulkiya expiry - December 2025 Lady driven GCC spec New tires Service done on time',
  'archived', 1, '2025-08-04 20:50:36'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #359'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Stefan Vukovic', '+381658042021', 'stefan2004vukovic@gmail.com', 'Audi', 'A5',
  '2014', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #360', 'Option: Basic | Details: Nov',
  'archived', 1, '2025-08-04 21:49:35'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #360'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Hamad Alnuaimi', '+971561211061', 'bunahayan@hotmail.com', 'Mini', 'Cooper',
  '2020', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #361', 'Option: Mid Option | Details: 2',
  'archived', 1, '2025-08-04 23:30:56'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #361'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'GUESSOUM Imad', '+213676874452', 'wins.smartimport@gmail.com', 'Volkswagen', 'Polo',
  '2023', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #362', 'Option: Full Option | Details: 1.5',
  'archived', 1, '2025-08-05 00:05:37'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #362'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Bbn Huggies', '+2250172185812', 'yaoyoel53@gmail.com', 'Audi', 'Audi',
  '2023', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #363', 'Option: Full Option | Details: Audi',
  'archived', 1, '2025-08-05 02:20:41'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #363'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Aliza Aiman', '+971502452968', 'alizarocks.d@gmail.com', 'BMW', '323i',
  '2008', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #365', 'Option: Mid Option | Details: 6.0L',
  'archived', 1, '2025-08-05 05:43:23'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #365'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Nabil Khan', '+971505030786', 'khan.nabil@outlook.com', 'Chevrolet', 'Bolt',
  '2017', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #367', 'Option: Full Option | Details: EV',
  'archived', 1, '2025-08-05 20:55:29'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #367'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohamed Mahmoud', '+971501270717', 'shatlawy@gmail.com', 'Ford', 'territory',
  '2023', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #369', 'Option: Mid Option | Details: 1.8L Turbo, 27,000 KMs, warranty and service plan until 2028',
  'archived', 1, '2025-08-05 23:13:25'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #369'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammed Mostafa', '+9647509768949', 'muhamad@gmail.com', 'Abarth', 'Nissan urvan',
  '2020', '0 - 20,000', 'Dubai', 'WP Valuation Lead #370', 'Option: Full Option | Details: Nissan',
  'archived', 1, '2025-08-06 00:49:36'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #370'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sumaya Almarzooqi', '+971503094441', 'samak.44@yahoo.com', 'Mercedes-Benz', 'S 550',
  '2015', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #371', 'Option: Mid Option | Details: 6.3 L',
  'archived', 1, '2025-08-06 03:48:16'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #371'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Chukwugozie Ejeh', '+971509428534', 'echukwugozie@gmail.com', 'Kia', 'Sorento',
  '2024', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #372', 'Option: Full Option | Details: 3.3L',
  'archived', 1, '2025-08-06 03:49:16'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #372'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Fabio Delrio', '+971501815071', 'fabbio.delrio@gmail.com', 'Ferrari', 'F12 Berlinetta',
  '2014', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #373', 'Option: Full Option | Details: V12, full options, full carbon inside, unique colour',
  'archived', 1, '2025-08-06 04:34:50'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #373'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Taqi Kazemi', '+93794354242', 'taqikazemi@gmail.com', 'Toyota', '4Runner',
  '2024', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #374', 'Option: Full Option | Details: Limited',
  'archived', 1, '2025-08-06 07:17:33'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #374'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Rishal Mo', '+971566566523', 'wackyrish@gmail.com', 'Alfa Romeo', 'brera',
  '2008', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #375', 'Option: Mid Option | Details: 2.2',
  'archived', 1, '2025-08-06 08:13:46'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #375'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Akash singhal', '+971556937672', 'techinteracts@gmail.com', 'Volkswagen', 'Tiguan SE 2.0',
  '2016', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #376', 'Option: Mid Option | Details: 2.0 turbo , Sunroof ,All wheel drive',
  'archived', 1, '2025-08-06 08:23:43'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #376'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'shivakumar vaman', '+971566605367', 'shivakumar.vaman@enskyuae.com', 'Mitsubishi', 'pajero',
  '2012', '260,000 - and more', 'Dubai', 'WP Valuation Lead #377', 'Option: Full Option | Details: 3.5',
  'archived', 1, '2025-08-06 09:48:01'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #377'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'saheer anas', '+971588968006', 'm.saheeranas@gmail.com', 'Toyota', 'RAV4',
  '2017', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #378', 'Option: Mid Option | Details: 2.5L',
  'archived', 1, '2025-08-06 10:52:34'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #378'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Nima Nafissi', '+989166094783', 'nimasn1367@gmail.com', 'BMW', '5',
  '2020', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #379', 'Option: Full Option | Details: Whitout colour',
  'archived', 1, '2025-08-06 10:59:03'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #379'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Nima Nafissi', '+989166094783', 'nimasn1367@gmail.com', 'BMW', '730',
  '2020', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #380', 'Option: Full Option | Details: Whitout colour',
  'archived', 1, '2025-08-06 11:01:53'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #380'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ram Tanwar', '+971528908054', 'ramniwastanwar5486@gmail.com', 'Nissan', 'Kicks SV',
  '2018', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #381', 'Option: Mid Option | Details: 2100',
  'archived', 1, '2025-08-06 13:36:04'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #381'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'renz dgreat', '+971555111111', 'wawayou@yahoo.com', 'Ford', '2021',
  '2021', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #383', 'Option: Mid Option | Details: ford eco ambiente 1.5L',
  'archived', 1, '2025-08-06 16:30:55'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #383'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Dan Schlig', '+971565493930', 'danschlig@gmail.com', 'MG', '6',
  '2019', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #384', 'Option: Mid Option | Details: Excellent Mechanical, Good cosmetic condition, good interior',
  'archived', 1, '2025-08-06 16:32:09'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #384'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mustafa abbas', '+9647719230338', 'mustafakartal56@yahoo.com', 'Kia', '2023',
  '2023', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #385', 'Option: Basic | Details: normal',
  'archived', 1, '2025-08-06 20:35:06'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #385'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'muhammad mazhar', '+971508035773', 'atlanticvisa2@gmail.com', 'Nissan', 'Altima',
  '2018', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #387', 'Option: Mid Option | Details: 2.5',
  'archived', 1, '2025-08-07 05:44:32'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #387'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abdulaziz Ilhomov', '+998941717758', 'abdulazizilhomov0@gmail.com', 'BMW', 'M5 f90 g30',
  '2024', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #388', 'Option: Mid Option | Details: 4.4',
  'archived', 1, '2025-08-07 07:22:52'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #388'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Noura Alhouli', '+971503903339', 'eng.nouraalhouli@gmail.com', 'Porsche', 'Panemera turpo',
  '2017', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #389', 'Option: Mid Option | Details: 8 clynder / 210k mile',
  'archived', 1, '2025-08-07 07:45:35'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #389'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Jonathan Groenewald', '+971501369867', 'dj_jonno@hotmail.com', 'Mercedes-Benz', 'Cla 35 amg',
  '2022', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #390', 'Option: Full Option | Details: Amg 2.0',
  'archived', 1, '2025-08-07 07:47:06'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #390'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'SOMIT L', '+971569947329', 'er.somitladdha@gmail.com', 'Nissan', 'X-Terra SE',
  '2021', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #391', 'Option: Mid Option | Details: SE',
  'archived', 1, '2025-08-07 10:21:26'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #391'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Noman Siddique', '+971585603046', 'nbutt8897@gmail.com', 'BMW', 'M4 Competition',
  '2022', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #392', 'Option: Full Option | Details: 3.0/V6',
  'archived', 1, '2025-08-07 10:54:23'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #392'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'ALi BOSS', '+9647749451113', 'timpsh63@gmail.com', 'BMW', 'e39',
  '2006', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #393', 'Option: Mid Option | Details: .',
  'archived', 1, '2025-08-07 11:17:23'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #393'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sakthivel Rajendran', '+971525416367', 'velsakthi322@gmail.com', 'Mitsubishi', 'Galant',
  '2012', '260,000 - and more', 'Dubai', 'WP Valuation Lead #394', 'Option: Mid Option | Details: 2.4L',
  'archived', 1, '2025-08-07 12:12:57'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #394'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Andreas Wilhelm', '+34687235566', 'awi.emotion@gmail.com', 'BMW', 'BMW X3 xDrive 30i Exclusive 2.0L',
  '2021', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #395', 'Option: Full Option | Details: BMW X3 xDrive 30i Exclusive 2.0L',
  'archived', 1, '2025-08-07 12:15:07'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #395'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'atul fichadia', '+971506330494', 'rayadv123@gmail.com', 'Toyota', 'prado',
  '2009', '260,000 - and more', 'Dubai', 'WP Valuation Lead #396', 'Option: Full Option | Details: 4.0L',
  'archived', 1, '2025-08-07 14:19:18'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #396'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Hamood Al', '+971506828399', 'hmo_dody@yahoo.com', 'Volkswagen', 'Gulf R',
  '2015', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #397', 'Option: Full Option | Details: Turbo',
  'archived', 1, '2025-08-07 15:35:15'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #397'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Shaikha Alkaabi', '+971503881995', 'b_r995@hotmail.com', 'Chevrolet', 'Selvrado',
  '2011', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #398', 'Option: Mid Option | Details: 3.8',
  'archived', 1, '2025-08-07 16:37:20'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #398'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Stéphane Tepi', '+237672570336', 'fresnell237@gmail.com', 'Honda', 'All',
  '2008', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #400', 'Option: Basic | Details: 1.2',
  'archived', 1, '2025-08-07 20:37:59'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #400'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Hassan Lubega', '+256702439353', 'lubegadavis@gmail.com', 'Mercedes-Benz', 'G wagon',
  '2015', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #402', 'Option: Basic | Details: 460',
  'archived', 1, '2025-08-08 06:48:49'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #402'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'GELSON Melo', '+244923590433', 'ggelsinho56@gmail.com', 'Toyota', 'V8',
  '2020', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #403', 'Option: Mid Option | Details: 1.6',
  'archived', 1, '2025-08-08 06:53:01'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #403'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Darwen Burhan', '+9647507413082', 'sozansharhan1@gmail.com', 'BMW', '530',
  '2018', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #404', 'Option: Basic | Details: White',
  'archived', 1, '2025-08-08 07:41:26'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #404'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohamed Ibrahim', '+971564455869', 'mohamed.moawia@alhamra.ae', 'Toyota', 'Rav4',
  '2020', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #405', 'Option: Mid Option | Details: 2.0 L',
  'archived', 1, '2025-08-08 07:56:28'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #405'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Senthil Nathan', '+971559517762', 'senthilnathann1992@gmail.com', 'Chevrolet', 'Aveo',
  '2019', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #406', 'Option: Mid Option | Details: Mid option',
  'archived', 1, '2025-08-08 09:47:52'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #406'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Saeed abid Masomi', '+93782282034', 'saidabidmasomi994@gmail.com', 'Mercedes-Benz', 'Cls550',
  '2015', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #407', 'Option: Full Option | Details: V8 4.4L',
  'archived', 1, '2025-08-08 10:20:45'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #407'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Fahed Kready', '+971562060880', 'fahed.kready@gmail.com', 'BMW', '435i coupe',
  '2014', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #408', 'Option: Mid Option | Details: 6 cylinder',
  'archived', 1, '2025-08-08 10:51:35'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #408'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Saad Saeed', '+971564988088', 'muhammadsaadsaeeds@gmail.com', 'Nissan', 'Altima',
  '2008', '260,000 - and more', 'Dubai', 'WP Valuation Lead #409', 'Option: Mid Option | Details: 2.5 liter, altima 2 mid option brand new tyres 3 years warranty brand new battery 22 months warranty, new nano ceramix tinting, bose sound pearl white color clean interior. 336000km original odometer GCC specs',
  'archived', 1, '2025-08-08 10:54:32'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #409'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mayur Peswani', '+971504125204', 'mkpeswani@gmail.com', 'Mazda', '2019',
  '2019', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #410', 'Option: Mid Option | Details: Mazda 6',
  'archived', 1, '2025-08-08 10:59:51'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #410'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Asem Sakhy', '+971545874737', 'asem.sakhy.44@gmail.com', 'Mercedes-Benz', 'E350 Coupe',
  '2014', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #411', 'Option: Full Option | Details: Mercedes E350 2014 Full option panoramic ‏AMG Rims with 2024 Tyre ‏360 camera ‏Radar ‏Smart cruise control ‏Heated seat ‏Eco mode ‏Blind spot ‏Mileage 174k kilometers ‏Engine, Gear , Chassis guaranteed',
  'archived', 1, '2025-08-08 14:38:23'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #411'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'bejenaru marcel', '+40774088439', 'marcelbejenaru770@gmail.com', 'Lamborghini', 'huracan',
  '2021', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #412', 'Option: Full Option | Details: v10',
  'archived', 1, '2025-08-08 20:41:05'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #412'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Carlos Delgado Calete', '+244934373225', 'caletepatacudo@gmail.com', 'Toyota', 'Prado',
  '2014', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #414', 'Option: Full Option | Details: 3.0',
  'archived', 1, '2025-08-08 20:45:48'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #414'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'mihai daniel', '+40761825070', 'mihaibarosanul1234@gmail.com', 'BMW', 'Bmw F90 M5',
  '2018', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #415', 'Option: Mid Option | Details: 3.0',
  'archived', 1, '2025-08-08 21:30:09'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #415'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Evans Owusu', '+233244506477', 'eagleokodieo@gmail.com', 'Toyota', 'Voxy',
  '2013', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #416', 'Option: Full Option | Details: 1',
  'archived', 1, '2025-08-08 21:33:16'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #416'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sanad Alzawe', '+218943222122', 'sanadmhammd@outlook.com', 'Toyota', 'Land',
  '2014', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #417', 'Option: Basic | Details: 5.7',
  'archived', 1, '2025-08-08 21:58:39'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #417'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Benjamin Marfo', '+233542114445', 'kellynastal81@gmail.com', 'Toyota', 'Corola',
  '2017', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #418', 'Option: Mid Option | Details: Corolla s',
  'archived', 1, '2025-08-08 22:12:01'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #418'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ismael Lopes', '+244944511115', 'pauloismael24@gmail.com', 'Toyota', 'GXR',
  '2023', '0 - 20,000', 'Dubai', 'WP Valuation Lead #419', 'Option: Basic | Details: V8',
  'archived', 1, '2025-08-08 22:25:34'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #419'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Aouadi Youcef', '+213671427132', 'youcefssaouadi@gmail.com', 'Audi', 'A1',
  '2024', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #420', 'Option: Full Option | Details: 1.4',
  'archived', 1, '2025-08-08 22:39:22'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #420'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Takahiro Yamaguchi Miyasato', '+59178192044', 'takahiro290983@icloud.com', 'Toyota', 'Land Cruiser',
  '2024', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #421', 'Option: Full Option | Details: Vxr',
  'archived', 1, '2025-08-08 22:54:10'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #421'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'haha hahaj', '+994505680044', 'nahid258@mail.ru', 'BMW', 'm5',
  '2007', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #422', 'Option: Full Option | Details: 4.4',
  'archived', 1, '2025-08-09 05:10:56'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #422'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Haroon Popalyar', '+93744020418', 'haroon.popalyar001@gmail.com', 'Toyota', '4runner',
  '2015', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #423', 'Option: Full Option | Details: Sr5',
  'archived', 1, '2025-08-09 06:32:38'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #423'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Elo-him Mulala', '+260979148719', 'mulalacelohim@gmail.com', 'Toyota', '2020',
  '2020', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #424', 'Option: Full Option | Details: 2.5',
  'archived', 1, '2025-08-09 06:51:08'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #424'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Yolo Yela', '+244950858290', 'yahoooooooo@gmail.com', 'Toyota', 'Any',
  '2020', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #425', 'Option: Basic | Details: Yes',
  'archived', 1, '2025-08-09 06:53:40'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #425'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Rabee Nawash', '+971502505844', 'rabee_nawash@hotmail.com', 'Cadillac', 'Xt5',
  '2018', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #426', 'Option: Basic | Details: 3.6L',
  'archived', 1, '2025-08-09 07:38:11'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #426'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Forough Sevdani', '+989355924024', 'forough.sevdani72@gmail.com', 'Hyundai', 'Jenesis',
  '2017', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #427', 'Option: Full Option | Details: Full',
  'archived', 1, '2025-08-09 09:51:01'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #427'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Pablo T', '+66604215498', 'h@gmail.com', 'Audi', 'Rs6',
  '2021', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #428', 'Option: Full Option | Details: 13',
  'archived', 1, '2025-08-09 12:17:36'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #428'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abdul Rahman Rahimi', '+93778789999', 'kingkingq12345@gmail.com', 'Toyota', 'Rav4',
  '2023', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #429', 'Option: Full Option | Details: Hybrid',
  'archived', 1, '2025-08-09 13:15:56'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #429'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Shahin Abas', '+9647701745074', 'shahinabas8@gmail.com', 'GMC', 'Seirra',
  '2023', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #430', 'Option: Full Option | Details: .',
  'archived', 1, '2025-08-09 13:50:28'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #430'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Haroon Popalyar', '+93744020418', 'haroon.popalyar001@gmail.com', 'Toyota', '4runner',
  '2018', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #431', 'Option: Full Option | Details: Trd',
  'archived', 1, '2025-08-09 14:05:22'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #431'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Murat Muratt', '+99364122335', 'tannyhdw@gmail.com', 'BMW', 'M5',
  '2021', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #432', 'Option: Full Option | Details: Whait',
  'archived', 1, '2025-08-09 18:15:47'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #432'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mihail Chavdarov', '+359895144355', 'mihailchavdarov@icloud.com', 'Audi', 'Q8',
  '2024', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #433', 'Option: Full Option | Details: 50',
  'archived', 1, '2025-08-10 08:08:48'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #433'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohamed Bari', '+971566055536', 'moab16007@hotmail.com', 'Kia', 'Sorento',
  '2016', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #434', 'Option: Full Option | Details: Full Option',
  'archived', 1, '2025-08-10 09:33:12'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #434'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Shaiful Chowdhury', '+971529875555', 'speedsaif52@gmail.com', 'Audi', 'A7',
  '2016', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #435', 'Option: Full Option | Details: 3.0L',
  'archived', 1, '2025-08-10 10:21:33'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #435'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Leandro Nano', '+244929687677', 'manuelemerson0201@gmail.com', 'BMW', 'X6',
  '2019', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #436', 'Option: Mid Option | Details: 4.0L',
  'archived', 1, '2025-08-10 12:15:40'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #436'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Marzieh Zadhasna', '+905055274173', 'mzadhasan33@gmail.com', 'Porsche', 'Blake',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #437', 'Option: Full Option | Details: Makan',
  'archived', 1, '2025-08-10 13:20:44'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #437'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Cloud Gibson', '+255763412902', 'coudy@gmail.con', 'Toyota', 'Land Cruiser',
  '2006', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #438', 'Option: Mid Option | Details: Vx',
  'archived', 1, '2025-08-10 13:44:30'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #438'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Jan Majerski', '+971556778968', 'jan.majerski@outlook.com', 'Subaru', 'Crosstrek',
  '2023', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #439', 'Option: Basic | Details: 2.0',
  'archived', 1, '2025-08-10 13:49:45'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #439'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammed Irshad', '+971545467983', 'irshad161993@yahoo.com', 'Toyota', 'Land Cruiser',
  '1999', '260,000 - and more', 'Dubai', 'WP Valuation Lead #440', 'Option: Mid Option | Details: 4.7 V8',
  'archived', 1, '2025-08-10 14:04:54'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #440'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mushvig Abbas', '+994102566416', 'mushu.abbasli@mail.ru', 'Ford', 'Brunco',
  '2023', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #441', 'Option: Basic | Details: 3-7',
  'archived', 1, '2025-08-10 14:13:37'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #441'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Landry Gaintchueng', '+237678180365', 'landrypatrick21@gmail.com', 'Mercedes-Benz', 'ML 450 coupé',
  '2020', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #442', 'Option: Full Option | Details: Formatique 450',
  'archived', 1, '2025-08-10 15:13:12'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #442'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'NASEEM KHAN SHINWARI', '+971586655919', 'nk075768@icloud.com', 'Mercedes-Benz', 'Eqe 350 4 matic',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #443', 'Option: Full Option | Details: Mercedes benz eqe 350 4 matic full option 2024 model',
  'archived', 1, '2025-08-10 15:40:08'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #443'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Nitin Bharwani', '+971501003839', 'nitin.bharwani@gmail.com', 'Dodge', 'Charger',
  '2015', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #444', 'Option: Basic | Details: 3.6L',
  'archived', 1, '2025-08-10 15:45:58'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #444'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sam Sami', '+989211068708', 'benvamingaberi@gmail.com', 'Maserati', '2018',
  '2018', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #445', 'Option: Mid Option | Details: 3.0',
  'archived', 1, '2025-08-10 16:51:19'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #445'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'GOPU REDDY', '+971522299620', 'pmc.avinash@gmail.com', 'Volkswagen', 'Passat',
  '2014', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #446', 'Option: Mid Option | Details: 2.5L',
  'archived', 1, '2025-08-10 18:47:11'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #446'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'SHIBU muraleedhran nair geetha', '+971558103805', 'sheebashibu8385@gmail.com', 'BMW', 'x5',
  '2011', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #447', 'Option: Full Option | Details: 3.3',
  'archived', 1, '2025-08-11 09:09:26'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #447'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Moranga Giresse', '+242064539744', 'morangag@yahoo.fr', 'Toyota', 'RAV4 Fj',
  '1999', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #448', 'Option: Basic | Details: Diesel',
  'archived', 1, '2025-08-11 09:34:24'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #448'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abdulrahman Khaleel', '+971555914591', 'alhayalyabde@gmail.com', 'Dodge', 'Challenger',
  '2019', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #450', 'Option: Mid Option | Details: 3.6L',
  'archived', 1, '2025-08-11 10:22:40'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #450'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Zahid Khan', '+971505261324', 'zahidsultankhan123@gmail.com', 'Audi', 'A6',
  '2013', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #451', 'Option: Full Option | Details: 2.8L',
  'archived', 1, '2025-08-11 10:45:21'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #451'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Gurpreet Singh', '+971565624468', 'guri00623@gmail.com', 'Volkswagen', 'Tiguan Rline',
  '2013', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #452', 'Option: Full Option | Details: 2.0',
  'archived', 1, '2025-08-11 10:49:23'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #452'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abeer El Mousa', '+971544141000', 'abeer_elmoussa@hotmail.com', 'Jaguar', 'XKR',
  '2008', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #453', 'Option: Full Option | Details: XKR',
  'archived', 1, '2025-08-11 11:00:27'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #453'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Alireza Zare', '+989128579656', 'caspiantyre@gmail.com', 'Nissan', 'Patrol',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #454', 'Option: Full Option | Details: Titaniom',
  'archived', 1, '2025-08-11 11:17:19'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #454'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammad S', '+971501390322', 'uaegate@gmail.com', 'Toyota', 'Tundra',
  '2020', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #455', 'Option: Mid Option | Details: Dubai',
  'archived', 1, '2025-08-11 11:47:03'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #455'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mizanur Rahman', '+971557224273', 'mdmizanurrahman65445@gmail.com', 'Nissan', '2016',
  '2016', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #456', 'Option: Basic | Details: Nisan cantra',
  'archived', 1, '2025-08-12 03:36:22'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #456'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Masru Hashmi', '+971556890107', 'mas.hashmi@gmail.com', 'Honda', 'CRV',
  '2005', '260,000 - and more', 'Dubai', 'WP Valuation Lead #457', 'Option: Full Option | Details: 2.4',
  'archived', 1, '2025-08-12 07:59:48'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #457'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Muhammad Junaid', '+971509985646', 'junaidaff@yahoo.com', 'Mitsubishi', 'Pajero 3.5 GLS',
  '2009', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #458', 'Option: Mid Option | Details: 3.5 GLS',
  'archived', 1, '2025-08-12 09:43:23'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #458'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abdulqadir johar', '+971508797915', 'ajoher82@gmail.com', 'Toyota', 'Sienna',
  '2011', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #461', 'Option: Basic | Details: 4.0L',
  'archived', 1, '2025-08-12 13:37:49'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #461'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mansoor Mavval', '+971504126452', 'munnamolmavval@gmail.com', 'Jaguar', 'E pace',
  '2019', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #462', 'Option: Full Option | Details: 2600 k',
  'archived', 1, '2025-08-12 16:03:47'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #462'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'binny stephen', '+971556675014', 'kshamina21@gmail.com', 'Nissan', 'sunny',
  '2013', '260,000 - and more', 'Dubai', 'WP Valuation Lead #463', 'Option: Mid Option | Details: 1.5l',
  'archived', 1, '2025-08-12 17:00:14'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #463'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ebrahim Hasan', '+971555900097', 'brhoom.12@icloud.com', 'Toyota', 'Land Cruiser',
  '2021', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #464', 'Option: Full Option | Details: Full option / GXR / V8 4.6',
  'archived', 1, '2025-08-12 17:29:33'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #464'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Aman Dheer', '+971507582524', 'amandheer.16@gmail.com', 'Mercedes-Benz', 'S63 AMG',
  '2020', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #466', 'Option: Full Option | Details: Amg',
  'archived', 1, '2025-08-12 19:53:25'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #466'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Alaa Ahmed', '+971566136355', 'alaa2621@gmail.com', 'Mazda', '3',
  '2019', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #467', 'Option: Full Option | Details: 1.6',
  'archived', 1, '2025-08-13 01:44:03'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #467'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ashraf noor', '+971555533093', 'kalbaallc@gmail.com', 'Toyota', '2015',
  '2015', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #468', 'Option: Mid Option | Details: Yaris',
  'archived', 1, '2025-08-13 06:03:13'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #468'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ashraf noor', '+971506880092', 'kalbaallc@gmail.com', 'Toyota', '2015',
  '2015', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #469', 'Option: Full Option | Details: Corrolla',
  'archived', 1, '2025-08-13 06:05:23'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #469'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Muhammad Furqan', '+971504668904', '2884818@gmail.com', 'Mercedes-Benz', 'cls 350',
  '2009', '260,000 - and more', 'Dubai', 'WP Valuation Lead #472', 'Option: Full Option | Details: 3.5',
  'archived', 1, '2025-08-13 09:15:15'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #472'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Joshy Johny', '+971556595142', 'joshyjohny642@gmail.com', 'Toyota', '2008',
  '2008', '260,000 - and more', 'Dubai', 'WP Valuation Lead #473', 'Option: Mid Option | Details: 4',
  'archived', 1, '2025-08-13 10:08:35'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #473'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'SARA GR', '+971566290810', 'sarathuniride@gmail.com', 'Honda', 'accord',
  '2016', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #474', 'Option: Mid Option | Details: 2.4 L',
  'archived', 1, '2025-08-13 11:27:31'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #474'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ashwaq Rashed', '+971585019596', 'ashwaqowh@gmail.com', 'Jeep', 'Wrangler Rubicon Special Recon Edition',
  '2017', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #475', 'Option: Full Option | Details: 3.6L',
  'archived', 1, '2025-08-13 13:08:51'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #475'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mansour Alhajeri', '+971544444133', 'alseraya@icloud.com', 'Dodge', 'Ram',
  '2021', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #476', 'Option: Mid Option | Details: 1500 classic',
  'archived', 1, '2025-08-13 20:56:22'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #476'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Shaikha Alkaabi', '+971503881995', 'shea5--alk3bi@hotmail.com', 'Chevrolet', 'Selvrado',
  '2011', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #478', 'Option: Mid Option | Details: 5.3L',
  'archived', 1, '2025-08-14 04:35:08'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #478'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'RASHEEN VR', '+971506034212', 'rasheenvr161@gmai.com', 'Honda', 'CRV',
  '2008', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #479', 'Option: Basic | Details: 2.4L',
  'archived', 1, '2025-08-14 08:53:12'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #479'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Armaan Ahmad', '+971552052004', 'armaanahmadsharief@gmail.com', 'Nissan', 'Pathfinder',
  '2015', '260,000 - and more', 'Dubai', 'WP Valuation Lead #480', 'Option: Mid Option | Details: Its v6 very recently fully cleaned and done major service in premium garage',
  'archived', 1, '2025-08-14 09:00:54'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #480'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sajal Agrawal', '+971545860360', 'sajalaggwl@gmail.com', 'Land Rover', 'Lr2',
  '2011', '260,000 - and more', 'Dubai', 'WP Valuation Lead #481', 'Option: Full Option | Details: 3',
  'archived', 1, '2025-08-14 10:17:01'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #481'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'majd sukaria', '+971507956266', 'majd.sukaria94@gmail.com', 'Porsche', '911.2 GT3RS',
  '2019', '0 - 20,000', 'Dubai', 'WP Valuation Lead #482', 'Option: Full Option | Details: 4.0',
  'archived', 1, '2025-08-14 10:41:09'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #482'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ahmed Alshamsi', '+971503366665', 'ahmed366665@gmail.com', 'BMW', '318 i',
  '2018', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #483', 'Option: Full Option | Details: Black',
  'archived', 1, '2025-08-14 12:47:12'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #483'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Samy Saleh', '+971526085962', 'samysaleh109@gmail.com', 'Mini', '2024',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #484', 'Option: Full Option | Details: John cooper',
  'archived', 1, '2025-08-14 13:37:25'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #484'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Osama Rezk', '+971553989960', 'osamarazek@yahoo.com', 'Nissan', 'Tida',
  '2006', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #485', 'Option: Full Option | Details: 1.6',
  'archived', 1, '2025-08-14 14:27:27'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #485'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Zhubin Mz', '+989385510076', 'mz.jobin@gmail.com', 'Mercedes-Benz', 'E200',
  '2017', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #486', 'Option: Full Option | Details: 3',
  'archived', 1, '2025-08-14 14:33:05'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #486'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ashish Pandya', '+971563605128', 'ashishpandya046@gmail.com', 'Jetour', 'X70PLUS',
  '2022', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #487', 'Option: Full Option | Details: 1.5 turbo',
  'archived', 1, '2025-08-14 15:01:41'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #487'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'M M', '+971502139882', 'msitchon1807@gmail.com', 'Nissan', 'Nissan',
  '2016', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #488', 'Option: Mid Option | Details: 3.5 SV',
  'archived', 1, '2025-08-14 16:39:33'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #488'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ahmed Javed', '+971527452455', 'ahmedjaved1141@yahoo.com', 'Mitsubishi', 'Outlander',
  '2008', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #489', 'Option: Full Option | Details: 2.4 4 cylinder 4wd full option gcc specs like new',
  'archived', 1, '2025-08-14 17:01:48'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #489'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Riyon Chowdhory', '+971547212509', 'm.salman19280@gmail.com', 'Lexus', 'Laxus 250',
  '2010', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #491', 'Option: Full Option | Details: Black',
  'archived', 1, '2025-08-15 08:50:12'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #491'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Rais Ahmad', '+971551244588', 'rais_ahmad81@yahoo.com', 'Peugeot', '2013',
  '2013', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #493', 'Option: Mid Option | Details: 1.6',
  'archived', 1, '2025-08-15 14:45:11'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #493'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'SHAHIM SUBAIR', '+971552587776', 'shahim444@gmail.com', 'Renault', 'Duster',
  '2015', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #494', 'Option: Mid Option | Details: 2L',
  'archived', 1, '2025-08-15 16:52:21'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #494'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ramesh Nair', '+971501536496', 'applemamman@gmail.com', 'Ford', '2011',
  '2011', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #495', 'Option: Mid Option | Details: 1.4',
  'archived', 1, '2025-08-15 17:37:16'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #495'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Naseer Ahned', '+971559261716', 'hasnain062020@gmail.com', 'Hyundai', 'Tuscon',
  '2014', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #496', 'Option: Mid Option | Details: 172k driven',
  'archived', 1, '2025-08-15 18:47:08'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #496'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ahmed Tawabti', '+971554985008', 'eltawabti2020@gmail.com', 'Ford', 'Edge',
  '2009', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #497', 'Option: Full Option | Details: 170000km',
  'archived', 1, '2025-08-15 18:59:18'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #497'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ammar Alam', '+971501788258', 'imammar1997@gmail.com', 'Mazda', '3',
  '2024', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #499', 'Option: Full Option | Details: 2.0',
  'archived', 1, '2025-08-15 22:22:43'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #499'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ayaz Sayyed', '+916363386761', 'ayazsayed85@yahoo.com', 'Honda', '2022 end',
  '2023', '0 - 20,000', 'Dubai', 'WP Valuation Lead #501', 'Option: Full Option | Details: Zx petrol',
  'archived', 1, '2025-08-16 09:31:57'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #501'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Faisal Ahli', '+971582944458', 'faisalfarisahli@gmail.com', 'Nissan', '2020',
  '2020', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #502', 'Option: Mid Option | Details: 3.5 SV',
  'archived', 1, '2025-08-16 09:57:26'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #502'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Muhammed Zakariya', '+971503775503', 'zakariyazame@gmail.com', 'Mitsubishi', 'canter',
  '2009', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #503', 'Option: Basic | Details: 3.0L',
  'archived', 1, '2025-08-16 11:11:52'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #503'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Singh Singh', '+971503085482', 'singhparmjit345@gmail.com', 'Nissan', '2009',
  '2009', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #504', 'Option: Mid Option | Details: 2hp',
  'archived', 1, '2025-08-16 13:52:24'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #504'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ali Almarzooqi', '+971509255600', 'a6r.ad@hotmail.com', 'McLaren', '570s',
  '2017', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #505', 'Option: Full Option | Details: V8',
  'archived', 1, '2025-08-16 13:53:30'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #505'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammad Shawez', '+971552495008', 'shawez.6787@gmail.com', 'Lexus', 'Is 300',
  '2010', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #506', 'Option: Full Option | Details: 3.0',
  'archived', 1, '2025-08-16 15:30:55'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #506'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'afnan ahamed', '+971545343057', 'afnanaahu12@gmail.com', 'Dodge', 'Charger',
  '2019', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #507', 'Option: Mid Option | Details: 3.6L V6 with full SRT KIT outside and inside and hellcat redye hood',
  'archived', 1, '2025-08-16 16:25:54'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #507'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'H G', '+971503926182', 'cff*@gmail.com', 'Toyota', 'Dd',
  '2015', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #509', 'Option: Full Option | Details: Ssd',
  'archived', 1, '2025-08-16 18:47:37'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #509'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ashik Rahman', '+971503864800', 'ashik_hot@yahoo.com', 'Nissan', 'Patrol LE Titanium',
  '2017', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #510', 'Option: Full Option | Details: 5.7L',
  'archived', 1, '2025-08-16 19:37:05'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #510'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Barry Gonzales', '+971544045494', 'kaygonzo02@gmail.com', 'Lincoln', 'Continental',
  '2017', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #511', 'Option: Mid Option | Details: Reserve full leather',
  'archived', 1, '2025-08-16 20:27:56'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #511'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Malibu Malibu', '+966500064646', 'malibu@gmail.com', 'Chevrolet', 'Malibu',
  '2021', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #512', 'Option: Full Option | Details: LT',
  'archived', 1, '2025-08-17 02:05:43'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #512'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Devan Kumar', '+971558802726', 'devakumarpkd18@gmail.com', 'Audi', '2012',
  '2012', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #513', 'Option: Full Option | Details: 3.2',
  'archived', 1, '2025-08-17 02:37:48'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #513'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Thareen Vithanage', '+94775952883', 'thareen.20211009@iit.ac.lk', 'BMW', '520d',
  '2020', '0 - 20,000', 'Dubai', 'WP Valuation Lead #514', 'Option: Full Option | Details: Bmw',
  'archived', 1, '2025-08-17 03:13:46'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #514'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Haider Faseeh', '+821059322031', 'faseehh49@gmail.com', 'Hyundai', 'Sonata',
  '2014', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #515', 'Option: Mid Option | Details: Lpg',
  'archived', 1, '2025-08-17 04:43:08'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #515'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Muhammad Shafi', '+971561415141', 'shafimc786@yahoo.com', 'Nissan', '2019',
  '2019', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #516', 'Option: Mid Option | Details: 1.6L GCC spec new original ac compressor new battery',
  'archived', 1, '2025-08-17 06:13:23'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #516'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Tagi Seyidaliyev', '+994773600001', 'seyidaliyevtagi@gmail.com', 'Toyota', 'corolla',
  '2023', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #517', 'Option: Mid Option | Details: 1.8 hybrid',
  'archived', 1, '2025-08-17 06:20:09'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #517'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Yazdurdy Hajyyev', '+99361349235', 'yazik_164@mail.ru', 'Volvo', 'FH 12',
  '2020', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #518', 'Option: Full Option | Details: 4.2L',
  'archived', 1, '2025-08-17 06:20:26'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #518'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Kakamyrat Gurbanow', '+99363863896', 'cds_cola@mail.ru', 'Toyota', 'Prado',
  '2022', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #520', 'Option: Mid Option | Details: 3.0',
  'archived', 1, '2025-08-17 07:03:31'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #520'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Magdalene Amporful', '+233598242656', 'magdaamporful1@gmail.com', 'Toyota', 'Toyota CHR',
  '2023', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #521', 'Option: Full Option | Details: 1.8l',
  'archived', 1, '2025-08-17 07:19:39'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #521'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohamed Abdulahi', '+251939879951', 'miiraat1999@gmail.com', 'Toyota', 'Raum',
  '2008', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #522', 'Option: Mid Option | Details: 3.0L',
  'archived', 1, '2025-08-17 07:26:44'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #522'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Muslim Mohamed', '+971503002635', 'bh.muslim@outlook.com', 'Kia', 'Mohave',
  '2011', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #523', 'Option: Full Option | Details: 226000 km',
  'archived', 1, '2025-08-17 07:43:26'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #523'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abel Anthony', '+971504076722', 'abel.anthony@yahoo.com', 'Mercedes-Benz', 'C200',
  '2014', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #524', 'Option: Full Option | Details: 2.0',
  'archived', 1, '2025-08-17 07:55:48'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #524'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Vpn P', '+971557194826', 'orders@apcom-gt.ae', 'Mercedes-Benz', 'G63',
  '2016', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #525', 'Option: Full Option | Details: 5.5',
  'archived', 1, '2025-08-17 08:51:09'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #525'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Jismon Varghese', '+971552898360', 'jismonvarghese4@gmail.com', 'Ford', 'Explore XLT',
  '2010', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #526', 'Option: Full Option | Details: XLT',
  'archived', 1, '2025-08-17 09:04:22'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #526'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Arsh Arsh', '+971521939604', 'arshiasyed786@gmail.com', 'Lexus', 'IS 300 gcc',
  '2008', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #527', 'Option: Full Option | Details: 0',
  'archived', 1, '2025-08-17 09:29:04'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #527'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abdulla Almarar', '+971562050600', 'v345@hotmail.com', 'Nissan', 'Datsun',
  '1995', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #528', 'Option: Basic | Details: Darsan',
  'archived', 1, '2025-08-17 09:31:19'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #528'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'H Z', '+971547924947', 'haaziqizaan@gmail.com', 'GAC', 'Emkoo',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #529', 'Option: Full Option | Details: 1.5Turbo',
  'archived', 1, '2025-08-17 10:06:25'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #529'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abdulaziz Alshamsi', '+971502007772', 'abdulazizalshamsi@hotmail.com', 'Land Rover', '‏Range Rover Sport',
  '2020', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #530', 'Option: Full Option | Details: ‏HSE Dynamic P360 Twin Turbo',
  'archived', 1, '2025-08-17 10:14:46'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #530'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'JAI NANDWANI', '+971505656337', 'luvjagsi@yahoo.com', 'Toyota', 'Landcruiser',
  '2004', '260,000 - and more', 'Dubai', 'WP Valuation Lead #531', 'Option: Mid Option | Details: 4.0',
  'archived', 1, '2025-08-17 10:39:26'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #531'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Jelyn Salas', '+971589153578', 'salasjelyn@gmail.com', 'Mitsubishi', 'Montero Sport',
  '2023', '0 - 20,000', 'Dubai', 'WP Valuation Lead #532', 'Option: Full Option | Details: 3.0 V6',
  'archived', 1, '2025-08-17 11:01:04'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #532'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'ليث عزي', '+971525456209', 'laith.ezzi11@gmail.com', 'BMW', 'X5',
  '2013', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #533', 'Option: Full Option | Details: BMW x5 2013',
  'archived', 1, '2025-08-17 13:23:45'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #533'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Anilchandran Ramachandran', '+971505504269', 'anil@ginco.ae', 'Nissan', '2018',
  '2018', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #534', 'Option: Mid Option | Details: Xtrail',
  'archived', 1, '2025-08-17 14:49:08'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #534'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Francisca Ekewedaye', '+971503823853', 'ekewedaye@yahoo.com', 'Toyota', 'Corolla',
  '2019', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #535', 'Option: Basic | Details: 1.6L',
  'archived', 1, '2025-08-17 21:32:25'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #535'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Christoph Auer', '+971562063403', 'c.auer2002@gmail.com', 'Chevrolet', 'Silverado',
  '2024', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #537', 'Option: Mid Option | Details: 5.3L',
  'archived', 1, '2025-08-18 02:51:02'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #537'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ali Muhammad', '+971566584979', 'alibutt.cheff@gmail.com', 'Hyundai', 'Sonata',
  '2023', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #538', 'Option: Full Option | Details: 2.0',
  'archived', 1, '2025-08-18 05:30:47'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #538'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abdul Basith', '+971582472778', '4185basith@gmail.com', 'Volkswagen', 'Jetta',
  '2021', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #539', 'Option: Mid Option | Details: 2.0L',
  'archived', 1, '2025-08-18 05:40:47'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #539'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Jarod ashley Changilan', '+971569740107', 'jarndashwolfskin@gmail.com', 'Peugeot', '207',
  '2012', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #541', 'Option: Basic | Details: 1.6L automatic transmission',
  'archived', 1, '2025-08-18 07:31:54'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #541'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'SAMIH MUSAMEH', '+971558837353', 'samihbmw@gmail.com', 'Mitsubishi', 'PAJERO',
  '2020', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #542', 'Option: Full Option | Details: 3.8 L',
  'archived', 1, '2025-08-18 08:44:45'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #542'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Emilie Emilie', '+971585061839', 'immoemirates@gmail.com', 'MG', 'GS',
  '2016', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #543', 'Option: Mid Option | Details: 4W - 5 seats',
  'archived', 1, '2025-08-18 09:10:14'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #543'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Tayyaba Babar', '+971502178357', 'tayyabababar90@gmail.com', 'Kia', '2016',
  '2016', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #544', 'Option: Full Option | Details: 2.0',
  'archived', 1, '2025-08-18 09:43:31'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #544'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Asharaf Venthattil', '+971566493313', 'najmaashraf2006@gmail.com', 'Toyota', 'Corolla',
  '2001', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #545', 'Option: Basic | Details: 1.6l',
  'archived', 1, '2025-08-18 09:56:44'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #545'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Jibi John', '+971507513691', 'jibitjohn@gmail.com', 'MG', 'HS',
  '2023', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #546', 'Option: Full Option | Details: 3.0 T',
  'archived', 1, '2025-08-18 10:33:15'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #546'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Yousef Afsari', '+971526777753', 'yosef.a6079@gmail.com', 'Land Rover', 'Sport',
  '2021', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #547', 'Option: Full Option | Details: 3.0L suv awd',
  'archived', 1, '2025-08-18 10:35:54'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #547'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Rashed almarzooqi', '+971566238238', 'uaebat@gmail.com', 'GMC', '‏ELEVATION',
  '2024', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #548', 'Option: Mid Option | Details: 5.3',
  'archived', 1, '2025-08-18 11:22:57'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #548'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'joel obrien', '+971569566411', 'joelwork87@hotmail.com', 'Mazda', 'cx9',
  '2023', '0 - 20,000', 'Dubai', 'WP Valuation Lead #549', 'Option: Mid Option | Details: 4cly',
  'archived', 1, '2025-08-18 11:52:18'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #549'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Raza Khan', '+971525822148', 'raza.bwre@gmail.com', 'Cadillac', 'Ats',
  '2014', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #550', 'Option: Mid Option | Details: 2.0L',
  'archived', 1, '2025-08-18 12:02:15'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #550'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Manu John', '+971545436868', 'manujohnkr@gmail.com', 'Jaguar', 'XE',
  '2017', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #551', 'Option: Full Option | Details: 2.0 L Turbo',
  'archived', 1, '2025-08-18 12:20:06'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #551'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Basic Full', '+971552385332', 'row@yahoo.com', 'Hyundai', 'Elantra',
  '2015', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #553', 'Option: Mid Option | Details: 1.8',
  'archived', 1, '2025-08-18 14:58:48'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #553'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sham Sham', '+971557032262', 'sikkandharbadhusha22@gmail.com', 'Toyota', 'Corolla',
  '2020', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #554', 'Option: Mid Option | Details: 1.5',
  'archived', 1, '2025-08-18 21:03:12'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #554'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Jamal Ahmed', '+971547873483', 'bhattisaqlain288@gmail.com', 'Hyundai', 'Sonata',
  '2011', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #555', 'Option: Full Option | Details: 2.4',
  'archived', 1, '2025-08-19 02:22:46'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #555'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Fahim Faisal', '+971563932766', 'fahimfaisal1881999@gmail.com', 'Nissan', 'altima',
  '2011', '260,000 - and more', 'Dubai', 'WP Valuation Lead #556', 'Option: Basic | Details: 2.5l s',
  'archived', 1, '2025-08-19 04:59:19'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #556'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ali Al Zubaidi', '+971506662878', 'alzubaidi.ali83@gmail.com', 'Lexus', 'RC 350 F sport',
  '2023', '0 - 20,000', 'Dubai', 'WP Valuation Lead #558', 'Option: Full Option | Details: 3.5L',
  'archived', 1, '2025-08-19 06:32:43'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #558'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Daniel Evans', '+971565436588', 'dev.stevinrock@gmail.com', 'Porsche', 'Cayane',
  '2014', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #559', 'Option: Full Option | Details: 4.8L',
  'archived', 1, '2025-08-19 06:34:21'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #559'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Tharwa Faris', '+971555036536', 'tharwa.faris@gmail.com', 'BMW', 'X6',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #560', 'Option: Full Option | Details: 3',
  'archived', 1, '2025-08-19 06:44:29'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #560'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'suman gajria', '+971505986221', 'sgajria@gmail.com', 'Audi', 'a6',
  '2015', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #561', 'Option: Mid Option | Details: 1.8L turbo',
  'archived', 1, '2025-08-19 07:23:01'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #561'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Nasıl Kainikkara', '+971585577345', 'hafisdj787@gmail.com', 'Cadillac', 'ATS',
  '2017', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #562', 'Option: Mid Option | Details: 2.0L',
  'archived', 1, '2025-08-19 08:26:52'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #562'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Natalya Aslan', '+971563747131', 'natidubai@mail.ru', 'Kia', '2024',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #563', 'Option: Full Option | Details: 8.000km',
  'archived', 1, '2025-08-19 08:57:55'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #563'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Haif Haifa', '+971521353388', 'masoodhaif3@gmail.com', 'Toyota', 'Yaris',
  '2016', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #566', 'Option: Basic | Details: Yarelis basic',
  'archived', 1, '2025-08-19 10:27:57'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #566'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Eshraq Investment', '+971585544578', 'u_dar@eshraquae.com', 'Ford', '2016',
  '2016', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #567', 'Option: Mid Option | Details: 3,0',
  'archived', 1, '2025-08-19 10:31:30'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #567'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Riyas Mubarak', '+971543149261', 'riyas1383@gmail.com', 'Ford', 'Fusion',
  '2016', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #568', 'Option: Full Option | Details: SE',
  'archived', 1, '2025-08-19 11:37:41'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #568'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammad Younes', '+971504041445', 'mohammad_h_younes@yahoo.com', 'Ford', 'Mustang',
  '2016', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #570', 'Option: Full Option | Details: GT 5.0L gcc',
  'archived', 1, '2025-08-19 14:22:13'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #570'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Alzubair Hamza', '+971555448946', 'alzubair1993@gmail.com', 'Nissan', 'Versa',
  '2015', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #571', 'Option: Mid Option | Details: Hatshback',
  'archived', 1, '2025-08-19 17:42:33'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #571'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Zaid Ghazal', '+971505283285', 'zaidgazalle@gmail.com', 'Mitsubishi', 'Pajero',
  '2005', '260,000 - and more', 'Dubai', 'WP Valuation Lead #573', 'Option: Mid Option | Details: Good car',
  'archived', 1, '2025-08-19 20:12:49'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #573'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Muhammedali M', '+971589092269', 'muhammedali32123@gmail.com', 'Lexus', '430',
  '2003', '260,000 - and more', 'Dubai', 'WP Valuation Lead #576', 'Option: Mid Option | Details: 4.3 v8',
  'archived', 1, '2025-08-20 00:07:23'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #576'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Afjal Ansari', '+971544043291', 'a0544043291@gmail.com', 'Ford', 'Focus sedan',
  '2005', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #577', 'Option: Mid Option | Details: 4 silender',
  'archived', 1, '2025-08-20 04:53:45'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #577'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Irfan Tahir', '+971551026668', 'tahir@albaraa.ae', 'Hyundai', 'h1',
  '2014', '260,000 - and more', 'Dubai', 'WP Valuation Lead #578', 'Option: Full Option | Details: 2.5',
  'archived', 1, '2025-08-20 05:00:14'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #578'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ali Alhameli', '+971509991231', 'ali9999980@gmail.com', 'Maxus', 'Ali9999980@gmail.com',
  '2022', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #579', 'Option: Mid Option | Details: 3.01',
  'archived', 1, '2025-08-20 05:37:49'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #579'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Farman Ali', '+971553221453', 'ali_farman25@yahoo.com', 'Toyota', 'Fortuner',
  '2009', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #580', 'Option: Basic | Details: 4.0L',
  'archived', 1, '2025-08-20 05:58:01'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #580'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'RIZAL ZAHARI', '+971509839117', 'rizal666@yahoo.com', 'Mercedes-Benz', 'cla250',
  '2016', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #583', 'Option: Full Option | Details: 2.0L, AMG line',
  'archived', 1, '2025-08-20 07:19:24'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #583'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Shannon Hawkes', '+971564112469', 'shannonpatrick.hawkes@gmail.com', 'Honda', 'Jazz',
  '2018', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #584', 'Option: Full Option | Details: 1.5L',
  'archived', 1, '2025-08-20 07:33:58'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #584'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sunil Kumawat', '+971504078683', 'kumawat.sunil77@gmail.com', 'Nissan', 'Sentra',
  '2019', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #585', 'Option: Full Option | Details: 1.8L',
  'archived', 1, '2025-08-20 07:49:48'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #585'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Daniela Ilie', '+971558919891', 'iliedanniela@yahoo.com', 'Land Rover', 'Evoque',
  '2016', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #586', 'Option: Full Option | Details: Full Option',
  'archived', 1, '2025-08-20 08:01:53'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #586'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Naufal Panickaveetil', '+971559842098', 'naufal24@gmail.com', 'Toyota', '2023',
  '2023', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #587', 'Option: Mid Option | Details: 1.5',
  'archived', 1, '2025-08-20 08:17:34'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #587'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sajan Ali', '+971507059951', 'sajanali050@gmail.com', 'Honda', 'Civic',
  '2021', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #588', 'Option: Basic | Details: LXi 1.6',
  'archived', 1, '2025-08-20 08:36:16'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #588'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'mohammad khalid', '+971564437835', 'khalid_fn@yahoo.com', 'Ford', 'Eco sport',
  '2016', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #589', 'Option: Full Option | Details: 1.6',
  'archived', 1, '2025-08-20 08:39:11'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #589'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Anwar Raja', '+971554039543', 'moonraja03@gmail.com', 'Kia', '2017',
  '2017', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #590', 'Option: Mid Option | Details: 3.0',
  'archived', 1, '2025-08-20 09:18:31'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #590'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Kubesh kumar ramasamy', '+971525872992', 'sridharank86@gmail.com', 'Volkswagen', 'Jetta',
  '2016', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #591', 'Option: Full Option | Details: 2.5L',
  'archived', 1, '2025-08-20 11:30:06'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #591'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Jabir Aslam', '+971507869881', 'afyjaslamvp@gmail.com', 'Mercedes-Benz', 'E250',
  '2010', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #593', 'Option: Full Option | Details: V4',
  'archived', 1, '2025-08-20 14:54:27'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #593'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sam Golmarvi', '+971506581503', 's.golmarvi@gmail.com', 'Mercedes-Benz', 'C300',
  '2019', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #594', 'Option: Mid Option | Details: 2',
  'archived', 1, '2025-08-20 16:04:45'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #594'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Kamran khan Kamran khan', '+971501729588', 'kami.97khan@gmail.com', 'Nissan', '2019',
  '2019', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #595', 'Option: Mid Option | Details: Nissan Sentra model 2019 khaleeji used 115000 kilometres price 22',
  'archived', 1, '2025-08-20 18:01:29'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #595'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Devansh Jasujani', '+971562775636', 'devanshjasujani@gmail.com', 'Renault', 'Safrane',
  '2014', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #596', 'Option: Mid Option | Details: 2.0L, 141 HP, 4-cylinder, Specs: GCC',
  'archived', 1, '2025-08-20 18:05:40'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #596'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Laila Alabbas', '+971566464454', 'lailaleen.1@hotmail.com', 'Kia', 'Sportage',
  '2020', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #597', 'Option: Mid Option | Details: 2.0L',
  'archived', 1, '2025-08-20 18:07:25'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #597'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Salim Ali', '+971509267770', 'abusaif222280@gmail.com', 'Toyota', 'Rav4',
  '2010', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #598', 'Option: Basic | Details: 2.4',
  'archived', 1, '2025-08-20 20:41:24'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #598'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Naser Alhattalo', '+971506479050', 'nasser.alhattali19@gmail.com', 'Nissan', 'vtc pickup',
  '2021', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #600', 'Option: Full Option | Details: 4.8L',
  'archived', 1, '2025-08-21 06:26:52'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #600'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Muhammad Hasan', '+971557213267', 'flyerpast@gmail.com', 'Kia', 'Telluride',
  '2023', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #602', 'Option: Mid Option | Details: 3.8 liter',
  'archived', 1, '2025-08-21 09:10:24'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #602'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'S S', '+971551122334', 's@gmail.com', 'Nissan', 'ألتيما',
  '2014', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #603', 'Option: Mid Option | Details: SV',
  'archived', 1, '2025-08-21 09:47:24'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #603'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Taiba Khan', '+971502719725', 'tabeekhan@hotmail.com', 'Land Rover', 'Evoque',
  '2014', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #604', 'Option: Full Option | Details: Gcc',
  'archived', 1, '2025-08-21 09:49:29'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #604'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'N K', '+971505555665', 'kazak.naji@gmail.com', 'Ford', 'escape',
  '2015', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #605', 'Option: Mid Option | Details: 2.0L',
  'archived', 1, '2025-08-21 10:20:09'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #605'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Darren Stewart', '+971547791634', 'darrenstewart91@hotmail.co.uk', 'Mercedes-Benz', 'CLA 250',
  '2018', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #606', 'Option: Mid Option | Details: Non GCC',
  'archived', 1, '2025-08-21 10:54:09'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #606'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Zainab Alghawi', '+971562004166', 'zainabalghawi11@gmail.com', 'Lexus', 'Is300',
  '2021', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #607', 'Option: Basic | Details: white',
  'archived', 1, '2025-08-21 10:58:46'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #607'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ahmed Ali', '+971585760060', 'ahmedwail96@yahoo.com', 'Chery', 'Tigo 8 promax',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #608', 'Option: Full Option | Details: 2.0 turbo engine, front right side accident',
  'archived', 1, '2025-08-21 11:05:44'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #608'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Athar Ahmed', '+971505350974', 'athar.ahmed87@icloud.com', 'Volvo', 'Xc90',
  '2020', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #609', 'Option: Mid Option | Details: T5',
  'archived', 1, '2025-08-21 11:06:31'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #609'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'ABDULREHMAN AHMED', '+971565346204', 'ar.chauhan661@gmail.com', 'Chevrolet', 'Corvette',
  '2020', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #610', 'Option: Mid Option | Details: 3LT',
  'archived', 1, '2025-08-21 11:30:59'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #610'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Dinesh Shahani', '+971509639988', 'dineshshahani@yahoo.com', 'Porsche', 'Panamera',
  '2015', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #611', 'Option: Full Option | Details: 3.0 L',
  'archived', 1, '2025-08-21 11:52:42'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #611'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'riz razee', '+971556542574', 'mhd.yasiraleem@yahoo.com', 'Chevrolet', 'blazer rs',
  '2021', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #612', 'Option: Full Option | Details: gcc',
  'archived', 1, '2025-08-21 13:09:55'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #612'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'leah hoey', '+971585932995', 'leah_hoey95@outlook.com', 'Mercedes-Benz', 'A class',
  '2021', '0 - 20,000', 'Dubai', 'WP Valuation Lead #613', 'Option: Full Option | Details: unsure',
  'archived', 1, '2025-08-21 13:18:19'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #613'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sarj Ahm', '+971585214224', 'sarjent20@gmail.com', 'Porsche', '2012',
  '2012', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #614', 'Option: Mid Option | Details: Panamera S 3.0L',
  'archived', 1, '2025-08-21 13:22:26'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #614'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Yousef Mohd', '+971567221194', 'yousefmym@gmail.com', 'Dodge', 'Charger',
  '2022', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #615', 'Option: Full Option | Details: Sxt 3.6',
  'archived', 1, '2025-08-21 15:29:46'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #615'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Bayan Sammour', '+971588291770', 'bayansammour@hotmail.com', 'Mercedes-Benz', 'E320',
  '2003', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #616', 'Option: Full Option | Details: 6 cylinder',
  'archived', 1, '2025-08-21 16:25:54'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #616'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Adel Alyaqoubi', '+971502625757', 'mrfoo88albi@gmail.com', 'Jeep', 'Jeep Wrangler Rubicon Limited Edition',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #617', 'Option: Full Option | Details: Jeep Wrangler Rubicon Edition – 4 Doors • Purchased from Al Gharbia Motors – Abu Dhabi • Original price: AED 238,000 • 5-Year Warranty from the dealership • Current mileage: 8,000 km only • The car has not yet reached its first service • Excellent condition, almost brand new • Full agency maintenance history (first service pending)',
  'archived', 1, '2025-08-21 17:49:43'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #617'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'a n', '+971544821909', 'abril_belgira@yahoo.com', 'Hyundai', 'Elantra',
  '2018', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #618', 'Option: Full Option | Details: 2.0',
  'archived', 1, '2025-08-21 19:07:39'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #618'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Muhammad Syedullah', '+971522113446', 'salemsaeed837@gmail.com', 'Hyundai', 'Elantra',
  '2019', '260,000 - and more', 'Dubai', 'WP Valuation Lead #619', 'Option: Mid Option | Details: V4 1.6l',
  'archived', 1, '2025-08-21 22:36:09'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #619'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammad Salman', '+971589811420', 'shajalahmed11420@gmail.com', 'Volkswagen', 'Golf Gti',
  '2014', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #621', 'Option: Full Option | Details: Vw golf gti 2014 full option gcc 212k kilometres original paint colour silver',
  'archived', 1, '2025-08-22 02:43:22'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #621'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Selva Kumar', '+919677414300', 'tsk1984@gmail.com', 'Suzuki', 'Baleno',
  '2018', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #622', 'Option: Mid Option | Details: 1.8l',
  'archived', 1, '2025-08-22 05:22:58'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #622'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammed Hidayath', '+971521357896', 'hiddufaheem@gmail.com', 'Nissan', 'Tiida 1.8 sedan',
  '2011', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #623', 'Option: Mid Option | Details: 1.8l',
  'archived', 1, '2025-08-22 05:34:55'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #623'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'cherry tom', '+971501995284', 'chereena2019@gmail.com', 'Toyota', 'CAMRY',
  '2015', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #624', 'Option: Mid Option | Details: 2.5',
  'archived', 1, '2025-08-22 06:18:27'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #624'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Kushal Patil', '+971506769569', 'kushalp2112@gmail.com', 'Renault', 'Megane',
  '2021', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #625', 'Option: Mid Option | Details: PE 2.0 L',
  'archived', 1, '2025-08-22 06:20:55'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #625'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'sh ca', '+971503826867', 'scataquiz@saber.ae', 'Mitsubishi', 'L200',
  '2016', '260,000 - and more', 'Dubai', 'WP Valuation Lead #626', 'Option: Basic | Details: double cabin',
  'archived', 1, '2025-08-22 07:11:15'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #626'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'd n', '+971545816923', 'dnandini@saber.ae', 'Mitsubishi', 'L200 Double Cabin',
  '2016', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #627', 'Option: Basic | Details: 2.4L',
  'archived', 1, '2025-08-22 07:18:35'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #627'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'GOW SWA', '+971525813672', 'gowthusrmeee@gmail.com', 'Nissan', 's',
  '2018', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #629', 'Option: Basic | Details: 2.5L',
  'archived', 1, '2025-08-22 12:26:01'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #629'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Noman Siddique', '+971585603046', 'nbutt8897@gmail.com', 'Kia', 'Telluride',
  '2022', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #631', 'Option: Full Option | Details: 3.5 V6',
  'archived', 1, '2025-08-22 15:06:50'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #631'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Khaled Mohamed', '+971526525259', 'kh.kamel46@gmail.com', 'Nissan', 'Tiida',
  '2012', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #632', 'Option: Full Option | Details: 1.8L hatchback',
  'archived', 1, '2025-08-22 16:39:37'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #632'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Tawfik Tawfik', '+971508529448', 'tawfik.hourani@gmail.com', 'BMW', '528i',
  '2011', '260,000 - and more', 'Dubai', 'WP Valuation Lead #633', 'Option: Full Option | Details: 528i',
  'archived', 1, '2025-08-22 16:43:43'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #633'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Aman Khan', '+971561299778', 'amankhan157_3@yahoo.com', 'Nissan', 'Patrol',
  '2022', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #634', 'Option: Full Option | Details: 5.6',
  'archived', 1, '2025-08-22 18:10:52'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #634'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Nithya Mhalsekar', '+971556048015', 'nithuv13@yahoo.com', 'Ford', 'Explorer',
  '2014', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #635', 'Option: Full Option | Details: 3.5',
  'archived', 1, '2025-08-22 18:36:51'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #635'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Jeemon Chakkalakkal', '+971567146356', 'jeemonchakkalakkal@gmail.com', 'Volkswagen', 'Gti',
  '2019', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #636', 'Option: Full Option | Details: 2.0',
  'archived', 1, '2025-08-22 18:47:23'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #636'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'shafraz Buhari', '+971509668294', 'samsmuzni@gmail.com', 'Chevrolet', 'GROOVE',
  '2023', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #637', 'Option: Full Option | Details: 1.5 Ls. GCC Specs. Full option . Premium , Kilometers 60,000 to 70,000',
  'archived', 1, '2025-08-22 19:14:56'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #637'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'shafraz Buhari', '+971509668294', 'samsmuzni@gmail.com', 'Dubai', 'WP Home Inspection #638', 'Chevrolet Groove  \r\nEngine Capacity 1.5 Ls\r\nFull Option\r\nPremium \r\n2023 (60,000km-70,000km\r\nr Meter',
  'archived', 1, '2025-08-22 19:19:54'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Home Inspection #638'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Aayan Ahmed', '+971508750326', 'ayaamughal387@gmail.com', 'Nissan', 'Xterra',
  '2011', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #639', 'Option: Full Option | Details: Petrol.Big.',
  'archived', 1, '2025-08-22 19:20:05'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #639'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Nishant Tiwari', '+971542993772', 'ntnishanyt1309@gmail.com', 'BMW', '520i',
  '2016', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #640', 'Option: Full Option | Details: 110k km driven',
  'archived', 1, '2025-08-22 20:03:57'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #640'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Suhaib Suhaib', '+971555464451', 'suhaib008@gmail.com', 'Toyota', 'Rav4 vx',
  '2017', '260,000 - and more', 'Dubai', 'WP Valuation Lead #641', 'Option: Full Option | Details: 2.5L',
  'archived', 1, '2025-08-22 20:10:17'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #641'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Arif Al', '+971565602616', 'muhammedalarif56@gmail.com', 'Nissan', '350z',
  '2006', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #642', 'Option: Basic | Details: Nissan 350z 2006',
  'archived', 1, '2025-08-22 20:39:12'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #642'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Hussain Hajjo', '+971542111227', 'hussain_hajjo11@hotmail.com', 'Mercedes-Benz', 'Glc',
  '2022', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #643', 'Option: Full Option | Details: American space',
  'archived', 1, '2025-08-22 21:13:36'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #643'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Royden De bruin', '+971564477433', 'roydan123@gmail.com', 'Suzuki', 'Grand vitara',
  '2008', '260,000 - and more', 'Dubai', 'WP Valuation Lead #645', 'Option: Full Option | Details: 2.7L',
  'archived', 1, '2025-08-23 02:18:38'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #645'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'A F', '+971507001431', 'vegastar.aaf@gmail.com', 'Toyota', 'Highlander',
  '2022', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #646', 'Option: Mid Option | Details: Mid option',
  'archived', 1, '2025-08-23 05:34:16'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #646'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Baiju Gopalan', '+971552234466', 'beejee111@yahoo.com', 'Nissan', 'Tida',
  '2014', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #647', 'Option: Mid Option | Details: 1.2',
  'archived', 1, '2025-08-23 05:52:11'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #647'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Nadeem Hussain', '+971503255916', 'moosaqureshi.86@gmail.com', 'Toyota', 'Camry',
  '2005', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #648', 'Option: Full Option | Details: 2.0',
  'archived', 1, '2025-08-23 06:21:47'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #648'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Shahin Pourmehrani', '+971508161734', 'shahin.pourmehrani@gmail.com', 'Chevrolet', 'Captiva',
  '2022', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #649', 'Option: Full Option | Details: Like new',
  'archived', 1, '2025-08-23 07:42:42'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #649'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Jorge Damasceno', '+971526904149', 'jdamasceno841@gmail.com', 'Infiniti', 'QX80',
  '2022', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #650', 'Option: Full Option | Details: 4.6llts',
  'archived', 1, '2025-08-23 08:15:54'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #650'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Aashish Varughese', '+971506785098', 'ashishvarghese.av@gmail.com', 'Changan', '2017',
  '2017', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #652', 'Option: Full Option | Details: 1.8L',
  'archived', 1, '2025-08-23 09:06:24'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #652'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abdul Faizal', '+971565727525', 'rayanmay05@gmail.com', 'Renault', 'Fluence',
  '2013', '260,000 - and more', 'Dubai', 'WP Valuation Lead #653', 'Option: Full Option | Details: 1.6',
  'archived', 1, '2025-08-23 09:11:41'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #653'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Najmul Hasan', '+971562546519', 'nhnnajmul62@gmail.com', 'Mazda', '2012',
  '2012', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #654', 'Option: Basic | Details: 1.6',
  'archived', 1, '2025-08-23 09:34:04'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #654'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Aayush Agarwal', '+971552536811', 'aayushagarwl158@gmail.com', 'Infiniti', 'Qx70',
  '2018', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #655', 'Option: Full Option | Details: 3.7l',
  'archived', 1, '2025-08-23 10:04:55'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #655'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Shruti Narayan', '+971561470047', 'shrutilachmirbt@gmail.com', 'Mitsubishi', 'Mitsubishi pajero',
  '2016', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #656', 'Option: Mid Option | Details: 3200k.g',
  'archived', 1, '2025-08-23 10:37:25'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #656'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ghhh Hhgg', '+971553255544', 'ghh@hhh.com', 'Toyota', 'Land Cruiser',
  '2013', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #657', 'Option: Basic | Details: V6',
  'archived', 1, '2025-08-23 10:46:00'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #657'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ddhdh Dheh', '+971561546613', 'znznjssj@gmail.com', 'Land Rover', 'Range Rover sport',
  '2016', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #658', 'Option: Full Option | Details: 3.0L',
  'archived', 1, '2025-08-23 11:38:52'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #658'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mehboob Aslam', '+971505581337', 'mahboob_but@yahoo.com', 'Kia', 'Sorento',
  '2016', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #659', 'Option: Full Option | Details: 3.3L TOP V6',
  'archived', 1, '2025-08-23 11:55:53'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #659'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'rouda ahmed', '+971545568683', 'callmeriri552@icloud.com', 'Nissan', 'sedan',
  '2016', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #660', 'Option: Full Option | Details: mile 201,425',
  'archived', 1, '2025-08-23 12:19:31'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #660'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Prakash Daswani', '+971507583525', 'daswaniprakash49@gmail.com', 'Lexus', 'Is300',
  '2009', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #661', 'Option: Full Option | Details: 3.0l',
  'archived', 1, '2025-08-23 13:37:21'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #661'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Hussain PS', '+971561918016', 'hpdhussain@gmail.com', 'BMW', 'X5',
  '2003', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #662', 'Option: Full Option | Details: 4.8',
  'archived', 1, '2025-08-23 14:17:01'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #662'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Nikhil Madhu', '+971503600625', 'nikhilgmadhu@gmail.com', 'Lincoln', 'Reserve 1',
  '2021', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #663', 'Option: Full Option | Details: 2.7L Twin Turbo',
  'archived', 1, '2025-08-23 15:55:34'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #663'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Safeer Usman', '+971551348970', 'safeerusman49@gmail.com', 'Jeep', 'Jeep wrangler',
  '2019', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #664', 'Option: Basic | Details: 1048000',
  'archived', 1, '2025-08-23 17:31:41'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #664'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Kumar Motiani', '+971509902006', 'kumarmotiani@gmail.com', 'Audi', 'S3',
  '2016', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #665', 'Option: Full Option | Details: 2.0L Turbo',
  'archived', 1, '2025-08-23 17:34:44'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #665'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ashish Reddy', '+971555589974', 'ashishreddy@aol.com', 'Mercedes-Benz', 'C300',
  '2019', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #666', 'Option: Mid Option | Details: 2.0L',
  'archived', 1, '2025-08-23 21:19:28'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #666'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Majid Ullah', '+971508187688', 'sspsnnh@gmail.com', 'Mercedes-Benz', 'Cla250',
  '2016', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #668', 'Option: Full Option | Details: 2.0',
  'archived', 1, '2025-08-24 01:45:37'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #668'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Edo Zini', '+971585900630', 'terra.azzur@gmail.com', 'BMW', 'X3',
  '2017', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #669', 'Option: Full Option | Details: 2.0L',
  'archived', 1, '2025-08-24 06:55:35'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #669'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Suhail Ahmed', '+971554286234', 'suhailahmed786@live.com', 'Ford', 'Expedition',
  '2019', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #670', 'Option: Full Option | Details: V6',
  'archived', 1, '2025-08-24 08:17:32'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #670'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ezhil Ramalingam', '+971505012298', 'ezhil4482@gmail.com', 'Renault', 'Megane',
  '2023', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #671', 'Option: Full Option | Details: 1.6l',
  'archived', 1, '2025-08-24 09:38:05'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #671'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'O T', '+971504741191', 'o.@yaoo.com', 'Kia', 'Sorento',
  '2013', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #672', 'Option: Mid Option | Details: 2.5',
  'archived', 1, '2025-08-24 10:21:15'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #672'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'choucrallah karam', '+971502836383', 'chucrallahk@yahoo.com', 'Opel', 'Astra OPC',
  '2015', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #673', 'Option: Full Option | Details: 2.0L',
  'archived', 1, '2025-08-24 11:17:19'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #673'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'saad Sohail', '+971585457911', 'saad1605shk@gmail.com', 'Toyota', 'Sequoia',
  '2008', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #674', 'Option: Full Option | Details: 5.7L V8 American Spec 4x4, 300,000 miles',
  'archived', 1, '2025-08-24 11:22:53'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #674'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ahsan Iqbal', '+971545090660', 'wadialmashrik@gmail.com', 'Lexus', 'Gs430',
  '2007', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #675', 'Option: Full Option | Details: 4.3L',
  'archived', 1, '2025-08-24 14:36:07'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #675'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mayank Rajput', '+971565380007', 'online.mrajput@gmail.com', 'Land Rover', 'Discovery HSE',
  '2016', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #676', 'Option: Full Option | Details: 2.0 L',
  'archived', 1, '2025-08-24 15:36:33'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #676'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Soundararajan Kasinathan', '+971528418827', 'soundar013@yahoo.co.in', 'Nissan', 'Xtrail',
  '2015', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #677', 'Option: Full Option | Details: 2.5',
  'archived', 1, '2025-08-24 16:01:36'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #677'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'SS SS', '+971501234567', 'ss@ss.com', 'Volkswagen', 'Golf GTI',
  '2024', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #678', 'Option: Mid Option | Details: 2.0L turbo',
  'archived', 1, '2025-08-24 19:58:14'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #678'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Kim A', '+971506820672', 'alverkeem@gmail.com', 'Mitsubishi', 'Montero sport',
  '2019', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #679', 'Option: Mid Option | Details: 3.0L 4WD',
  'archived', 1, '2025-08-25 02:48:32'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #679'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ashik Asok', '+971507688703', 'ashikasok36524@gmail.com', 'Mitsubishi', 'Lancer Fortis',
  '2014', '260,000 - and more', 'Dubai', 'WP Valuation Lead #680', 'Option: Mid Option | Details: 1.8 L',
  'archived', 1, '2025-08-25 03:59:39'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #680'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Azar M', '+971545651773', 'emailmazar@gmail.com', 'Honda', 'City',
  '2016', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #681', 'Option: Basic | Details: 2025 Tyres with Alloy Rim',
  'archived', 1, '2025-08-25 06:00:15'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #681'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mike Baldock', '+971506257068', 'mikebaldock@yahoo.com', 'Mitsubishi', 'gls',
  '2011', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #682', 'Option: Mid Option | Details: 3.8l',
  'archived', 1, '2025-08-25 08:45:28'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #682'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Jenna D', '+971585448980', 'devine.jenna04@gmail.com', 'Tesla', 'Model 3',
  '2022', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #683', 'Option: Basic | Details: Electric',
  'archived', 1, '2025-08-25 10:09:12'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #683'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mudassar Abbas', '+971555531740', 'muddassir.abbas@yahoo.com', 'Toyota', 'Camry',
  '2011', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #684', 'Option: Full Option | Details: 3.5',
  'archived', 1, '2025-08-25 10:55:29'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #684'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Khalfan Khalfan', '+971501055911', 'im_the_k@hotmail.com', 'Audi', 'A8',
  '2016', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #685', 'Option: Full Option | Details: 3.0',
  'archived', 1, '2025-08-25 14:04:27'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #685'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Meera Alshamsi', '+971502599000', 'meraalzari0@gmail.com', 'Jetour', 'Dashing',
  '2023', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #686', 'Option: Full Option | Details: 1.6L Turbo',
  'archived', 1, '2025-08-25 14:14:24'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #686'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'vino kumar', '+971504609020', 'vinod.kumar@rixos.com', 'Hyundai', 'Tuscan',
  '2017', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #687', 'Option: Mid Option | Details: 2',
  'archived', 1, '2025-08-25 14:21:37'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #687'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Nivash Kumar', '+971529715482', 'nibay.eleeng@gmail.com', 'Renault', 'LE2.5',
  '2018', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #688', 'Option: Full Option | Details: 2.5L',
  'archived', 1, '2025-08-25 14:55:42'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #688'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Hafiz Rahi', '+971585544781', 'hafizusmanrahim@yahoo.com', 'Audi', 'A3',
  '2020', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #689', 'Option: Basic | Details: Audi A3 2020 GCC',
  'archived', 1, '2025-08-25 15:17:37'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #689'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ayman AlAjouz', '+971554723322', 'aymanalajouz@hotmail.com', 'Tesla', 'Model 3',
  '2020', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #690', 'Option: Full Option | Details: Long range',
  'archived', 1, '2025-08-25 15:32:53'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #690'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Maheira Abdelaziz', '+971504543806', 'azizna@hotmail.com', 'Land Rover', 'Range Rover',
  '2016', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #691', 'Option: Full Option | Details: 3.0L',
  'archived', 1, '2025-08-25 16:10:06'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #691'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'jeet lak', '+971504536400', 'skm@gmail.com', 'Toyota', '2012',
  '2012', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #692', 'Option: Mid Option | Details: 1.8',
  'archived', 1, '2025-08-25 16:47:24'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #692'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'hamza mahmoud', '+971502669179', 'hamzamahmoud.20050702@gmail.com', 'Hyundai', 'H1',
  '2009', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #693', 'Option: Basic | Details: cargo van',
  'archived', 1, '2025-08-25 18:22:54'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #693'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Y K', '+971506725344', 'e.korambil@gmail.com', 'Suzuki', 'swift',
  '2009', '260,000 - and more', 'Dubai', 'WP Valuation Lead #694', 'Option: Basic | Details: 1.5L',
  'archived', 1, '2025-08-26 04:18:30'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #694'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ahmed Ali', '+971551784827', 'ahmed_817442@yahoo.com', 'Land Rover', 'Sport',
  '2014', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #695', 'Option: Mid Option | Details: 3.6 v6',
  'archived', 1, '2025-08-26 06:30:19'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #695'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'D K', '+971509178327', 'deep.rayal87@gmail.com', 'Toyota', 'corolla 2 SE',
  '2019', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #696', 'Option: Basic | Details: 2 L',
  'archived', 1, '2025-08-26 06:50:34'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #696'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'SRILAKSHMI CHANDRAN', '+971568832745', 'srilakshmichandran24@gmail.com', 'Kia', 'pegas',
  '2023', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #697', 'Option: Full Option | Details: 4.0L',
  'archived', 1, '2025-08-26 08:39:05'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #697'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'AJ Mason', '+971506614745', 'lllllliiiiillll@hotmail.com', 'Mercedes-Benz', 'C200',
  '2018', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #698', 'Option: Mid Option | Details: 2',
  'archived', 1, '2025-08-26 08:50:19'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #698'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'ALI BUTT', '+971525833449', 'alibutt6868@gmail.com', 'Toyota', 'GCC',
  '2019', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #699', 'Option: Mid Option | Details: 1.6 SE',
  'archived', 1, '2025-08-26 10:36:55'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #699'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Muhammad Fawad', '+971585855700', 'mfawad993@gmail.com', 'BMW', '750 Li XDrive',
  '2012', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #700', 'Option: Full Option | Details: 4.4 Liter V8',
  'archived', 1, '2025-08-26 11:01:40'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #700'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ahmed Al Mansoori', '+971507221999', 'ams.almansoori@gmail.com', 'Land Rover', 'Land Rover',
  '2015', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #701', 'Option: Full Option | Details: Autography 5.0',
  'archived', 1, '2025-08-26 11:53:57'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #701'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'rgrgger frgr', '+971561238477', 'gwgwgw@gmail.com', 'Kia', 'GCC',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #702', 'Option: Basic | Details: 2.0L',
  'archived', 1, '2025-08-26 12:22:56'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #702'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Fawad Khalid', '+971521600416', 'fahad808.fk@gmail.com', 'Land Rover', 'Lr3',
  '2009', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #703', 'Option: Full Option | Details: 4.0',
  'archived', 1, '2025-08-26 12:49:56'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #703'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'ANNE DEE', '+971523851788', 'juliaannedomingo1@gmail.com', 'Nissan', 'kicks',
  '2020', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #704', 'Option: Basic | Details: 1.6L',
  'archived', 1, '2025-08-26 13:07:07'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #704'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Jajshs Shsjsj', '+971528012223', 'fa7d_h@hotmail.com', 'Tesla', '2022',
  '2022', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #705', 'Option: Full Option | Details: Electric',
  'archived', 1, '2025-08-26 13:17:14'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #705'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ramesh Prabhu', '+971522941232', 'rameshprabhu86@gmail.com', 'Chevrolet', 'Cruze lt',
  '2014', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #706', 'Option: Full Option | Details: 1.8',
  'archived', 1, '2025-08-26 13:23:53'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #706'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Warda Sohail', '+971521332556', 'wardasohail89@gmail.com', 'Mazda', 'CX-9',
  '2010', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #707', 'Option: Full Option | Details: V6',
  'archived', 1, '2025-08-26 13:47:35'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #707'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Farhan Shaikh', '+971509131500', 'farhan-shaikh@live.in', 'Ford', 'Bronco',
  '2021', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #708', 'Option: Mid Option | Details: 2.3 lt inline 4 cylinder 4 door',
  'archived', 1, '2025-08-26 14:08:56'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #708'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Aymen Selmi', '+971585105789', '3daymen@gmail.com', 'Lexus', 'Rc350',
  '2015', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #709', 'Option: Full Option | Details: Naturally aspirated V6',
  'archived', 1, '2025-08-26 14:31:20'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #709'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Madina narimanova', '+971509787078', 'madinanarimanova1988@gmail.com', 'Mercedes-Benz', 'A220',
  '2019', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #710', 'Option: Full Option | Details: 2.0',
  'archived', 1, '2025-08-26 15:07:56'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #710'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sunil kumar', '+971505946379', 'sunilblossom@yahoo.com', 'Renault', 'Symbol',
  '2016', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #711', 'Option: Basic | Details: 1.4L',
  'archived', 1, '2025-08-26 16:56:35'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #711'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Elvis Alva', '+971508338437', 'elvisjoseph@windowslive.com', 'Ford', 'Figo',
  '2018', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #712', 'Option: Basic | Details: 1.5l',
  'archived', 1, '2025-08-26 18:28:28'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #712'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Leni Lakshman', '+971529566555', 'leni.lakshman@gmail.com', 'Nissan', 'Pathfinder',
  '2014', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #713', 'Option: Full Option | Details: 3',
  'archived', 1, '2025-08-26 20:08:01'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #713'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Saba Hashim', '+971505056885', 'sabachick7@gmail.com', 'Toyota', 'Sr5',
  '2013', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #714', 'Option: Basic | Details: 4',
  'archived', 1, '2025-08-27 00:02:17'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #714'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Akshay Sharma', '+971555742969', 'akshsysharma204@gmail.com', 'Land Rover', '2013',
  '2013', '260,000 - and more', 'Dubai', 'WP Valuation Lead #716', 'Option: Mid Option | Details: 5.0',
  'archived', 1, '2025-08-27 01:33:58'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #716'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'ahmed alyammahi', '+971564888404', 'ahmed.alyammahi1996@gmail.com', 'Mercedes-Benz', 'cl 500',
  '2004', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #717', 'Option: Full Option | Details: 5.0 l v8',
  'archived', 1, '2025-08-27 07:17:47'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #717'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Shady Enow', '+971567744126', 'shadymoheb@outlook.com', 'Hyundai', 'Creta',
  '2016', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #719', 'Option: Mid Option | Details: 1.6L mid range',
  'archived', 1, '2025-08-27 10:20:14'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #719'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Salwan Saad', '+971588844983', 'salwanaljareh@gmail.com', 'Dodge', 'Charger',
  '2021', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #720', 'Option: Full Option | Details: 3.5L',
  'archived', 1, '2025-08-27 13:49:32'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #720'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Shazeb Shaikh', '+971505171891', 'sshazeb777@gmail.com', 'Nissan', 'Altima',
  '2015', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #721', 'Option: Full Option | Details: 2.5L',
  'archived', 1, '2025-08-27 13:49:32'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #721'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Surabhi Pillai', '+971556121363', 'pillai.surabhi@yahoo.com', 'Volkswagen', 'Golf TSI SEL 1.4',
  '2015', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #722', 'Option: Full Option | Details: 1.5',
  'archived', 1, '2025-08-27 14:17:33'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #722'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Denisa Chiru', '+971585347737', 'denisacarinachiru@gmail.com', 'BMW', '750 Li Berlina',
  '2016', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #723', 'Option: Full Option | Details: 4.4 L, 523 HP',
  'archived', 1, '2025-08-27 14:25:54'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #723'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abuzar Delajan', '+971543029591', 'abuzardelajan@gmail.com', 'Honda', '2006',
  '2006', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #724', 'Option: Mid Option | Details: Honda civic 2006 model 2.0',
  'archived', 1, '2025-08-27 15:05:26'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #724'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Farhana Qureshi', '+971502431722', 'farhanaaqureshii@gmail.com', 'Renault', 'Dastur',
  '2020', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #725', 'Option: Mid Option | Details: 1.6',
  'archived', 1, '2025-08-27 15:17:55'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #725'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Shaher DAWUD', '+971500000000', 'shaher.dawud.jamos@gmail.com', 'Infiniti', 'QX80',
  '2016', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #726', 'Option: Full Option | Details: GCC',
  'archived', 1, '2025-08-27 15:58:45'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #726'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'MEHMOOD Khan', '+971504997237', 'mehmoodkhant999@gmail.com', 'Lexus', 'ES 350',
  '2015', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #727', 'Option: Full Option | Details: V6',
  'archived', 1, '2025-08-27 15:58:51'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #727'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Saud AlShamsi', '+971561444554', 'saud.al.shamsi@hotmail.com', 'Nissan', 'Super safari',
  '2021', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #728', 'Option: Full Option | Details: 0',
  'archived', 1, '2025-08-27 16:43:30'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #728'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Jack Hami', '+971555576414', 'jalshami.17@gmail.com', 'Nissan', 'Armada',
  '2006', '260,000 - and more', 'Dubai', 'WP Valuation Lead #729', 'Option: Mid Option | Details: .',
  'archived', 1, '2025-08-27 16:51:45'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #729'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Shidhin T S', '+971527524211', '2shidhints@gmail.com', 'Renault', 'Koleos',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #730', 'Option: Basic | Details: 2.5',
  'archived', 1, '2025-08-27 16:56:54'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #730'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Eldho David', '+971505102633', 'eldhopdavid1@gmail.com', 'Toyota', 'Yaris',
  '2020', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #731', 'Option: Basic | Details: 1.5L',
  'archived', 1, '2025-08-27 17:00:54'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #731'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohamad Agha', '+971565685554', 'busaif.agha@gmail.com', 'Jetour', 'T2',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #732', 'Option: Full Option | Details: 17000',
  'archived', 1, '2025-08-27 17:10:19'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #732'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Wasim Shaik', '+971501391359', 'prince.wasim16@gmail.com', 'Chevrolet', 'Cruze',
  '2015', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #735', 'Option: Mid Option | Details: 1.4L turbo',
  'archived', 1, '2025-08-27 19:17:52'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #735'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sanchit Aron', '+971505068229', 'sanaron@yahoo.com', 'Toyota', 'Camry',
  '2015', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #736', 'Option: Full Option | Details: 2.5L',
  'archived', 1, '2025-08-27 19:29:25'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #736'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Zain Hassan', '+971564814868', 'zainulhassan1996@gmail.com', 'Nissan', 'Maxima',
  '2017', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #737', 'Option: Mid Option | Details: 3.5L',
  'archived', 1, '2025-08-27 19:40:29'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #737'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Prasad Porkulath', '+971508574725', 'prasad.porkulath@gmail.com', 'Nissan', 'Sentra',
  '2020', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #738', 'Option: Full Option | Details: 1.8',
  'archived', 1, '2025-08-27 19:54:03'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #738'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'L K', '+971551300333', 'kkz3abi@yahoo.com', 'Volkswagen', 'ID 4',
  '2022', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #739', 'Option: Full Option | Details: Miles 40500',
  'archived', 1, '2025-08-27 19:58:04'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #739'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Arafat Arafat', '+971506059091', 'yasir.huawei@outlook.com', 'Audi', 'A5',
  '2013', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #740', 'Option: Full Option | Details: 2.0L',
  'archived', 1, '2025-08-27 20:17:30'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #740'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'zaid ahmed', '+971565638204', 'bruhidkwhat@gmail.com', 'McLaren', '765lt',
  '2020', '0 - 20,000', 'Dubai', 'WP Valuation Lead #741', 'Option: Full Option | Details: 4.0',
  'archived', 1, '2025-08-27 20:21:13'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #741'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Aymen Bouhalfaya', '+971502923988', 'bouhalfayaaymen0@gmail.com', 'Alfa Romeo', 'Giulietta',
  '2015', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #742', 'Option: Full Option | Details: 1.8',
  'archived', 1, '2025-08-27 20:58:59'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #742'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ahmed Ali', '+971567269012', 'ahmed.aly@gmail.com', 'Audi', 'A4',
  '2012', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #744', 'Option: Basic | Details: 2.0',
  'archived', 1, '2025-08-28 01:47:17'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #744'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Kashif Bashir', '+971551243619', 'kashifbrothers2020@gmail.com', 'Land Rover', 'Range Rover sports',
  '2010', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #745', 'Option: Mid Option | Details: 5.0',
  'archived', 1, '2025-08-28 05:53:31'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #745'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'mohsin ali', '+971556829779', 'mohsinali13@gmail.com', 'Audi', 'Q5',
  '2017', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #746', 'Option: Full Option | Details: 2.0L turbo sline quattro',
  'archived', 1, '2025-08-28 06:18:02'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #746'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'M Kassem', '+971528110503', 'taymour91@gmail.com', 'Ford', 'Edge',
  '2013', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #748', 'Option: Full Option | Details: 3.5',
  'archived', 1, '2025-08-28 08:35:29'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #748'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Albin Paul', '+971528764634', 'albin.paul@firstsg.com', 'Nissan', 'Sentra',
  '2016', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #749', 'Option: Mid Option | Details: 1.8',
  'archived', 1, '2025-08-28 10:30:39'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #749'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Muhammad Azam', '+971527916893', 'azam.azzi3@gmail.com', 'Hyundai', 'i10',
  '2015', '260,000 - and more', 'Dubai', 'WP Valuation Lead #750', 'Option: Full Option | Details: 1.2l',
  'archived', 1, '2025-08-28 10:57:58'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #750'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Surya Prakash', '+971501030856', 'suryaprakasha147@gmail.com', 'Mitsubishi', 'Attrage',
  '2019', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #751', 'Option: Basic | Details: 1.3',
  'archived', 1, '2025-08-28 11:08:39'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #751'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Nemanja Jovanovic', '+971521422227', 'nemanjanele76@gmail.com', 'BMW', 'X1',
  '2019', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #752', 'Option: Full Option | Details: 2.0',
  'archived', 1, '2025-08-28 11:19:48'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #752'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ashok Shukla', '+971561824849', 'ashu0724.as@gmail.com', 'Audi', '2022',
  '2022', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #753', 'Option: Full Option | Details: 2.0',
  'archived', 1, '2025-08-28 11:40:20'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #753'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ibrahim Salim', '+971581767828', 'bzjakkxn@gmail.com', 'Toyota', 'Alphard',
  '2015', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #755', 'Option: Full Option | Details: Full option',
  'archived', 1, '2025-08-28 13:23:16'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #755'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Jamil Ahmed', '+971505536773', 'jdg004@yahoo.com', 'Honda', 'Accord',
  '2011', '260,000 - and more', 'Dubai', 'WP Valuation Lead #756', 'Option: Mid Option | Details: 2.4L',
  'archived', 1, '2025-08-28 13:48:20'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #756'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Moiz Ali', '+971556556538', 'moizali786@hotmail.com', 'Mercedes-Benz', 'S500',
  '2008', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #757', 'Option: Full Option | Details: 5.0 L',
  'archived', 1, '2025-08-28 14:16:16'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #757'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'My Hoon', '+971526792566', 'myhoon123@gmail.com', 'Toyota', 'Land cruiser',
  '2006', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #758', 'Option: Mid Option | Details: 6 s',
  'archived', 1, '2025-08-28 14:56:32'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #758'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Maaz Kampli', '+971545171577', 'mohammedmaaz3@gmail.com', 'Mazda', 'CX-9',
  '2019', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #759', 'Option: Full Option | Details: 2.0 Top',
  'archived', 1, '2025-08-28 15:05:11'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #759'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Gina Florina', '+971502870233', 'gina.florina32@icloud.com', 'Jeep', 'Renegade',
  '2018', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #760', 'Option: Mid Option | Details: 2.4',
  'archived', 1, '2025-08-28 15:31:31'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #760'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Yasar Pervez', '+971561676144', 'ypervez@yahoo.com', 'Honda', 'Civic',
  '2008', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #761', 'Option: Mid Option | Details: 1.8',
  'archived', 1, '2025-08-28 16:13:34'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #761'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'aksh gill afaf', '+971556544335', 'xecemmii@gmail.com', 'Volkswagen', 'passat',
  '2017', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #762', 'Option: Basic | Details: 2.5 ltrs',
  'archived', 1, '2025-08-28 17:05:29'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #762'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'MIRASH NR', '+971585295494', 'mirashnr@gmail.com', 'Kia', 'EX',
  '2014', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #763', 'Option: Mid Option | Details: 1.4l',
  'archived', 1, '2025-08-28 17:25:10'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #763'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Imran Mohammed', '+971554688755', 'imran.mohammed2410@yahoo.com', 'Nissan', 'Patrol',
  '2017', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #764', 'Option: Full Option | Details: 4.0',
  'archived', 1, '2025-08-28 20:29:43'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #764'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'SALIM ALKOJAH', '+971502124425', 'sal@gmail.com', 'Infiniti', 'G35',
  '2007', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #768', 'Option: Full Option | Details: 3.5',
  'archived', 1, '2025-08-28 22:35:11'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #768'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Muhammad Ahmed Jamil', '+971545381676', 'm.aj44@hotmail.com', 'GMC', 'Yukon XL',
  '2021', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #769', 'Option: Full Option | Details: 3.0',
  'archived', 1, '2025-08-28 23:28:40'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #769'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ambady Anil', '+971566198271', 'ambadyanil271@gmail.com', 'Lexus', 'ES350',
  '2009', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #770', 'Option: Full Option | Details: 3.6L,V6',
  'archived', 1, '2025-08-29 02:23:23'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #770'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'mohammad hamad', '+971509879448', 'xpozzop@gmai.com', 'Kia', 'cerato',
  '2008', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #771', 'Option: Basic | Details: 100k km perfect condition',
  'archived', 1, '2025-08-29 04:48:55'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #771'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Rajesh Rajasreedharan', '+971524392141', 'rajesh.rvs2000@gmail.com', 'Honda', 'Crv',
  '2013', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #772', 'Option: Mid Option | Details: 2.5l',
  'archived', 1, '2025-08-29 06:57:16'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #772'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Shirley Alcantara', '+971523496583', 'snalcantara@gmail.com', 'Peugeot', 'partner',
  '2020', '260,000 - and more', 'Dubai', 'WP Valuation Lead #773', 'Option: Full Option | Details: 274798',
  'archived', 1, '2025-08-29 07:48:36'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #773'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abdullah Naji', '+971527102282', 'al3ammry211@gmail.com', 'Nissan', 'Patrol SE Platinum city',
  '2016', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #774', 'Option: Full Option | Details: 5.6L',
  'archived', 1, '2025-08-29 08:16:00'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #774'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'shaiful islam', '+971547678904', 'saiful_islam737@yahoo.com', 'Suzuki', '2017',
  '2017', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #775', 'Option: Full Option | Details: 1.4',
  'archived', 1, '2025-08-29 08:37:48'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #775'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Maryam Ali', '+971563744477', 'mariamalieisa@gmail.com', 'Hongqi', 'Ousado',
  '2024', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #777', 'Option: Full Option | Details: New, No Accidents',
  'archived', 1, '2025-08-29 11:10:05'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #777'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Faisal Azmi', '+971505616557', 'faisalballu446@gmail.com', 'Chevrolet', 'Captiva',
  '2011', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #778', 'Option: Mid Option | Details: 2.4',
  'archived', 1, '2025-08-29 11:55:49'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #778'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'SHANFEER ABDUL RAZAK KOYANGODAN', '+971501236924', 'koyagodan@gmail.com', 'Nissan', 'tidda',
  '2009', '260,000 - and more', 'Dubai', 'WP Valuation Lead #779', 'Option: Mid Option | Details: 1.6',
  'archived', 1, '2025-08-29 12:01:02'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #779'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'PROTOMACH TECHNICAL TRADING', '+971547891436', 'protomach@auh.ae', 'Volkswagen', 'TRANSPORTER',
  '2017', '260,000 - and more', 'Dubai', 'WP Valuation Lead #780', 'Option: Mid Option | Details: CARGO VAN',
  'archived', 1, '2025-08-29 14:02:53'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #780'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Faiz Cader', '+971545209425', 'faizfaiz1465@gmail.com', 'Dodge', 'Dodge charger',
  '2018', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #781', 'Option: Mid Option | Details: Dodge charger sxt plus v6',
  'archived', 1, '2025-08-29 14:57:17'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #781'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Gautham Pankaj', '+971554899981', 'gautham706@gmail.com', 'Mazda', '3',
  '2016', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #782', 'Option: Full Option | Details: 2.0',
  'archived', 1, '2025-08-29 15:49:29'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #782'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ahmed Mohd', '+971582947776', 'ahmed.gm.sky1ine@gmail.com', 'Lexus', 'Ls 430',
  '2002', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #783', 'Option: Mid Option | Details: V8',
  'archived', 1, '2025-08-29 16:15:13'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #783'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abheesh Nair', '+971559254924', 'abheeshnair@gmail.com', 'Nissan', 'murano',
  '2010', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #784', 'Option: Full Option | Details: 3.5',
  'archived', 1, '2025-08-29 17:06:31'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #784'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Jithin Mathew', '+971509414630', 'jimmy.jithin00@gmail.com', 'Nissan', 'Maxima',
  '2017', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #785', 'Option: Full Option | Details: 3.5',
  'archived', 1, '2025-08-29 17:17:42'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #785'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sanaa Chaker', '+971526631228', 'sanouachaker@gmail.com', 'Hyundai', 'I30',
  '2015', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #786', 'Option: Mid Option | Details: 1.6',
  'archived', 1, '2025-08-29 17:46:20'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #786'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohamed Mostafa', '+971507902237', 'donmidocr7@gmail.com', 'Kia', 'Optima',
  '2014', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #787', 'Option: Mid Option | Details: 2.4 Kia optima 2014 GCC panorama mid option',
  'archived', 1, '2025-08-29 18:09:38'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #787'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Raymond Santos', '+971544229682', 'raydrums129@outlook.com', 'Chevrolet', 'Trax',
  '2015', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #788', 'Option: Full Option | Details: 1.8L, LTZ Full Option',
  'archived', 1, '2025-08-29 18:17:56'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #788'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Hsjs Shsj', '+971557740722', 'hank.hank533321@gmail.com', 'BMW', '330i',
  '2021', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #789', 'Option: Full Option | Details: 2.0l',
  'archived', 1, '2025-08-29 19:22:27'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #789'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Muhammad Faizan', '+971565487857', 'chutiya.banata@gmail.com', 'Subaru', '2015',
  '2015', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #790', 'Option: Mid Option | Details: 2.5L',
  'archived', 1, '2025-08-29 20:54:00'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #790'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'GURNOOR SINGH', '+971582525287', 'ajmangurnoor@gmail.com', 'Chrysler', '200C',
  '2013', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #791', 'Option: Mid Option | Details: 2.4l engine v4',
  'archived', 1, '2025-08-29 22:16:59'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #791'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Taha Rashid', '+971543364566', 'taharashid2006@gmail.com', 'Nissan', 'Altima',
  '2015', '260,000 - and more', 'Dubai', 'WP Valuation Lead #792', 'Option: Full Option | Details: 2.5 SL',
  'archived', 1, '2025-08-29 23:35:58'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #792'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Yoga Chandran', '+971568093515', 'yogaece@gmail.com', 'Renault', 'Duster',
  '2020', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #793', 'Option: Full Option | Details: 2.0L',
  'archived', 1, '2025-08-30 08:11:04'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #793'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Karm Salem', '+971529001735', 'abu_haya@outlook.com', 'Tesla', '3',
  '2024', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #794', 'Option: Basic | Details: Original paint',
  'archived', 1, '2025-08-30 09:04:28'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #794'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'S S', '+971507274114', 's.almatrooshi@hotmail.com', 'Land Rover', 'Range Rover Sport',
  '2018', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #795', 'Option: Full Option | Details: Black RR',
  'archived', 1, '2025-08-30 09:43:04'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #795'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Gautham Pankaj', '+971554899981', 'gautham706@gmail.com', 'Mazda', '3',
  '2016', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #796', 'Option: Full Option | Details: 2.0',
  'archived', 1, '2025-08-30 09:58:03'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #796'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Farzana Allikhan', '+971528355096', 'farzana_alli@hotmail.co.uk', 'Jaguar', 'XFS',
  '2016', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #797', 'Option: Full Option | Details: 3.0L supercharge, brown leather interior',
  'archived', 1, '2025-08-30 10:40:04'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #797'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ibrahim Ahmed', '+971556399587', 'ibrahim.ahmed29@gmail.com', 'Nissan', 'Armada',
  '2012', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #798', 'Option: Mid Option | Details: Se mid option v8',
  'archived', 1, '2025-08-30 11:58:28'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #798'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'SUHAIL BABU', '+971564619313', 'suhailbhai333@gmail.com', 'Lexus', 'LS 430 FULL ULTRA',
  '2004', '260,000 - and more', 'Dubai', 'WP Valuation Lead #799', 'Option: Full Option | Details: 4.3L FULL OPTION',
  'archived', 1, '2025-08-30 12:11:19'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #799'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mubeen Oden', '+971569936992', 'mubeeno@gmail.com', 'Infiniti', 'EX35',
  '2012', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #800', 'Option: Full Option | Details: 3.5L',
  'archived', 1, '2025-08-30 13:40:45'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #800'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Rus Rus', '+971555666040', 'russlaning@yahoo.com', 'Tesla', 'Model X 100D',
  '2017', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #801', 'Option: Full Option | Details: 100D',
  'archived', 1, '2025-08-30 20:13:01'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #801'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Utku Hddr', '+971585451131', 'utkuhddr@gmail.com', 'Dodge', 'Challenger',
  '2020', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #802', 'Option: Basic | Details: 3.6 305hp',
  'archived', 1, '2025-08-30 22:02:52'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #802'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Dinesh Yadav', '+971524199805', 'dy772896@gmail.com', 'Lincoln', 'Mks',
  '2014', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #803', 'Option: Full Option | Details: 3.5l',
  'archived', 1, '2025-08-31 02:34:35'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #803'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Chukwudi Ikebude', '+971585124904', 'adijatfacilitiesmanagement@gmail.com', 'Mercedes-Benz', 'A220',
  '2019', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #804', 'Option: Full Option | Details: 4.0L',
  'archived', 1, '2025-08-31 09:19:14'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #804'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'GAGAN DUA', '+971585943317', 'gagandua@rediffmail.com', 'Honda', 'Honda Civic LX Sports',
  '2021', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #805', 'Option: Full Option | Details: 1.6L',
  'archived', 1, '2025-08-31 09:20:48'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #805'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Meeta Sugandh', '+971553367737', 'meeta.sugandh@gmail.com', 'Hyundai', 'Santafae',
  '2013', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #806', 'Option: Full Option | Details: Full option',
  'archived', 1, '2025-08-31 10:52:42'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #806'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ghassan Sawalhi', '+971505957261', 'ghassansawalhi@yahoo.com', 'Infiniti', 'JX35',
  '2013', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #807', 'Option: Full Option | Details: 3.0',
  'archived', 1, '2025-08-31 12:20:42'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #807'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ali Imran', '+971585874160', 'aliimranmughalg@gmail.com', 'Kia', 'X Line',
  '2024', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #808', 'Option: Mid Option | Details: Kia Sportage X.line 2.4 AWD',
  'archived', 1, '2025-08-31 12:38:59'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #808'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Hajar Sahwil', '+971508474125', 'hajar.sehwail@hotmail.com', 'Jetour', 'X90 plus',
  '2023', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #809', 'Option: Full Option | Details: 1.6L',
  'archived', 1, '2025-08-31 12:50:17'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #809'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Adarsh Tiwari', '+971504857029', 'shybean1910@gmail.com', 'Chevrolet', 'Captiva',
  '2009', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #810', 'Option: Mid Option | Details: Make & Model: Chevrolet Captiva 🔹 Year: 2009 🔹 Origin: South Korea 🔹 Engine: 2.4L (2400cc), Petrol 🔹 Transmission: Automatic 🔹 Drivetrain: Front Wheel Drive (FWD) 🔹 Seating Capacity: 7 Seats (spacious family SUV) 🔹 Odometer: [Add your mileage here] 🔹 Color: Black (exterior), [add interior color if you want] 🔹 Weight: 1800 KG 🔹 Fuel Tank Capacity: Approx. 65 liters 🔹 Features: Air Conditioning Power Steering & Power Windows Central Locking & Keyless Entry Alloy Wheels Cruise Control ABS Brakes & Airbags Rear AC Vents Foldable 3rd Row Seats Audio System with CD/Radio ✅ Condition: Well-maintained, comfortable family SUV, reliable engine. ✅ Registration: Valid (UAE). ✅ Perfect for family use with 7 seats.',
  'archived', 1, '2025-08-31 13:40:26'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #810'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ronald Eugenio', '+971562244773', 'roneugenio1129@gmail.com', 'Toyota', 'Camry',
  '2004', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #811', 'Option: Basic | Details: 2.4 L',
  'archived', 1, '2025-08-31 15:51:24'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #811'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Fady Malika', '+971553433072', 'fadyyacoup@gmail.com', 'Ford', 'Lariat',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #812', 'Option: Full Option | Details: 3.5 hybird',
  'archived', 1, '2025-08-31 17:16:10'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #812'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Subhan Syed', '+971509877294', 'miansubhan77@gmail.com', 'Mercedes-Benz', 'Glk 350',
  '2013', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #813', 'Option: Full Option | Details: 3.5L',
  'archived', 1, '2025-08-31 21:06:33'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #813'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'saqib awan', '+971557661792', 'saqib_h_awan@hotmail.com', 'Lexus', 'ls430',
  '2001', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #814', 'Option: Full Option | Details: 4.3L',
  'archived', 1, '2025-08-31 22:36:43'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #814'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammed Ashraf Madambi', '+971507385569', 'ashrafmpm7@gmail.com', 'Hyundai', '2013',
  '2013', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #815', 'Option: Full Option | Details: 1.6',
  'archived', 1, '2025-09-01 04:32:47'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #815'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mayank Jaiswal', '+971504566915', 'mayankjaiswalcivil@gmail.com', 'BMW', '645 ci smg',
  '2004', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #816', 'Option: Full Option | Details: 4.4l',
  'archived', 1, '2025-09-01 07:46:23'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #816'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ayub Mohammed', '+971569049431', 'ayubuae4@gmail.com', 'Nissan', 'Versa SV',
  '2021', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #817', 'Option: Mid Option | Details: 1.6L',
  'archived', 1, '2025-09-01 08:47:21'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #817'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammed Tayeb', '+971506481419', 'dnuwaid2@gmail.com', 'GMC', 'Terrain',
  '2012', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #818', 'Option: Mid Option | Details: 3.0 V6',
  'archived', 1, '2025-09-01 08:55:42'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #818'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'FARRUKH SHAHZAD', '+971585496006', 'farrukh.shahzad243@gmail.com', 'Hyundai', 'sonata',
  '2013', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #819', 'Option: Mid Option | Details: 2.4L',
  'archived', 1, '2025-09-01 10:48:36'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #819'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'menon dhin', '+971589474867', 'menondhin@gmail.com', 'Nissan', 'x trail',
  '2024', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #820', 'Option: Mid Option | Details: 2.5',
  'archived', 1, '2025-09-01 11:04:10'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #820'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Piramanayagam Kasi', '+971566764732', 'k.piramanayagam@gmail.com', 'Mazda', '3',
  '2011', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #821', 'Option: Mid Option | Details: 3.0l',
  'archived', 1, '2025-09-01 11:21:08'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #821'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohamed Fawzan', '+971559624249', 'mohamedfawzan.t.s@gmail.com', 'Jaguar', 'XJL',
  '2016', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #822', 'Option: Mid Option | Details: 3.0 SC V6',
  'archived', 1, '2025-09-01 11:39:34'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #822'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abdurrehman Fahad', '+971582418827', 'abdurrehman.ammar345@gmail.com', 'Kia', 'Sorento',
  '2019', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #823', 'Option: Basic | Details: 2.5 liters 7 Seater',
  'archived', 1, '2025-09-01 12:52:35'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #823'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohamad M', '+971506554304', 'mvajid@gmail.com', 'Nissan', 'Patrol Safari',
  '2021', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #825', 'Option: Full Option | Details: Safari T-1 F/L + SR',
  'archived', 1, '2025-09-01 20:19:40'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #825'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Younus Puliyangal', '+971501956573', 'younusslm@gmail.com', 'Mitsubishi', 'Pajero',
  '2007', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #826', 'Option: Mid Option | Details: 3.0',
  'archived', 1, '2025-09-01 21:56:14'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #826'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Rikaz Mohamed', '+971506453552', 'rikaz7post@yahoo.com', 'Suzuki', '2015',
  '2015', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #827', 'Option: Basic | Details: 1.5',
  'archived', 1, '2025-09-01 22:01:35'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #827'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'A J', '+971588180404', 'newoffice009911@gmail.com', 'Ford', 'Mustang',
  '2014', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #828', 'Option: Full Option | Details: Manual v6 3.7l',
  'archived', 1, '2025-09-02 01:44:23'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #828'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'JASPAL SINGH', '+971555555555', 'jaspal.dubai7@gmail.com', 'Lexus', 'Gx460',
  '2020', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #829', 'Option: Full Option | Details: 4.6',
  'archived', 1, '2025-09-02 02:19:53'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #829'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'MS M', '+971506504158', 'mandazhath@gmail.com', 'Mazda', '3',
  '2013', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #830', 'Option: Mid Option | Details: 1.5l',
  'archived', 1, '2025-09-02 04:49:06'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #830'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'aa aa', '+971502000001', 'erfr@aaa.ca', 'Toyota', 'prado',
  '2015', '260,000 - and more', 'Dubai', 'WP Valuation Lead #832', 'Option: Basic | Details: 2.7L',
  'archived', 1, '2025-09-02 07:07:42'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #832'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Tarun D', '+971565079130', 'tarun220@yahoo.com', 'Chevrolet', 'Chevrolet Lumina',
  '2006', '260,000 - and more', 'Dubai', 'WP Valuation Lead #833', 'Option: Mid Option | Details: 5.7L',
  'archived', 1, '2025-09-02 07:15:46'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #833'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Tahseen khan', '+971552179897', 'khan.tahseen23@gmail.com', 'Infiniti', 'ex37',
  '2013', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #834', 'Option: Full Option | Details: 3.7',
  'archived', 1, '2025-09-02 09:44:12'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #834'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Asif Imran', '+971569986572', 'itsasifimran@gmail.com', 'BMW', 'x1',
  '2015', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #835', 'Option: Full Option | Details: 2',
  'archived', 1, '2025-09-02 11:13:53'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #835'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohamed EL MAHDI', '+971529096036', 'm7med2014@yahoo.com', 'Dodge', 'Sxt',
  '2019', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #836', 'Option: Basic | Details: V6',
  'archived', 1, '2025-09-02 11:28:27'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #836'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Subhan Ali', '+971526049332', 'subhanali200224@gmail.com', 'Chevrolet', 'Aveo',
  '2011', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #837', 'Option: Basic | Details: 1.6 ltr',
  'archived', 1, '2025-09-02 16:59:51'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #837'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Gg Gggh', '+971522222222', 'ghhhj@gmail.com', 'Porsche', 'Cayman',
  '2016', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #839', 'Option: Basic | Details: 2.7',
  'archived', 1, '2025-09-02 20:30:09'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #839'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ali Imran', '+971506293230', 'osman.aliimran@gmail.com', 'Volkswagen', 'golf gti',
  '2022', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #840', 'Option: Mid Option | Details: 2.0L TT',
  'archived', 1, '2025-09-03 07:07:27'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #840'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohamad Souki', '+971508459498', 'mohdsuki@hotmail.com', 'Mercedes-Benz', 'E-300',
  '2014', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #841', 'Option: Full Option | Details: 3.0L',
  'archived', 1, '2025-09-03 07:26:38'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #841'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'sainath Reddy', '+971523292271', 'sainath.marunganti@gmail.com', 'Audi', 'Audi Q5',
  '2014', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #842', 'Option: Basic | Details: 2.0',
  'archived', 1, '2025-09-03 07:56:07'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #842'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammed Imran', '+971551716286', 'imran@zimallc.com', 'Toyota', 'PRADO',
  '2007', '260,000 - and more', 'Dubai', 'WP Valuation Lead #843', 'Option: Mid Option | Details: Origin-Japan',
  'archived', 1, '2025-09-03 08:10:44'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #843'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mathias Ladino', '+573115137953', 'mathiladinoh01@gmail.com', 'Rolls Royce', 'Rolls Royce cullinan body kit mansory black badge series Infiniti',
  '2021', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #844', 'Option: Full Option | Details: Interior color Orange, 500hp, exterior color black,4 doors, body type suv',
  'archived', 1, '2025-09-03 08:16:52'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #844'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Shamsul Islam', '+971502422183', 'mianshams@gmail.com', 'Kia', 'Carens',
  '2023', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #845', 'Option: Basic | Details: 1.5',
  'archived', 1, '2025-09-03 08:51:11'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #845'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Philip Gamil', '+971506763769', 'philipgamil88@yahoo.com', 'Hyundai', 'Accent',
  '2014', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #846', 'Option: Basic | Details: GCC 2014 ,Second Owner /202,000 KM',
  'archived', 1, '2025-09-03 09:11:31'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #846'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'jayson colandog', '+971507840621', 'jayson.colandog@yahoo.com', 'Hyundai', 'Veloster',
  '2019', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #848', 'Option: Full Option | Details: Sport hatchbak 4cylinders 2L automatic 3doors',
  'archived', 1, '2025-09-03 09:49:19'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #848'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Yaser Abusaad', '+971506348048', 'maryam.a.alnajjar@gmail.com', 'Nissan', 'Altima',
  '2008', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #849', 'Option: Mid Option | Details: 2.5 L',
  'archived', 1, '2025-09-03 09:50:50'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #849'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Aishwarya Sangani', '+971521955506', 'sanganiaishwarya@hotmail.com', 'Nissan', 'Kicks',
  '2019', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #850', 'Option: Mid Option | Details: Kicks S, 230,000kms driven',
  'archived', 1, '2025-09-03 10:21:43'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #850'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'joby baby', '+971553808901', 'jobyvb10@gmail.com', 'Nissan', '2012',
  '2012', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #851', 'Option: Mid Option | Details: 2.0l',
  'archived', 1, '2025-09-03 10:54:06'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #851'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Maher Elhag', '+971502205722', 'maherelhag@hotmail.com', 'Mercedes-Benz', 'G63 AMG',
  '2018', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #852', 'Option: Full Option | Details: 5.5L',
  'archived', 1, '2025-09-03 11:25:09'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #852'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'a a', '+915666333433', 'aa@gmail.com', 'Honda', '2012',
  '2012', '260,000 - and more', 'Dubai', 'WP Valuation Lead #853', 'Option: Basic | Details: 2.4',
  'archived', 1, '2025-09-03 11:55:02'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #853'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Visakh Pradeep', '+971506174787', 'visakhpradeep@gmail.com', 'Kia', 'Seltos',
  '2022', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #854', 'Option: Basic | Details: 1.6L',
  'archived', 1, '2025-09-03 12:36:16'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #854'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Nancy Abdalla', '+971504049564', 'nancysayedawad@gmail.com', 'Land Rover', 'Range rover',
  '2016', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #855', 'Option: Full Option | Details: 3',
  'archived', 1, '2025-09-03 12:45:52'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #855'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'MOHAMMED NIYAS', '+971523844209', 'niyast32@gmail.com', 'Mazda', '6',
  '2009', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #856', 'Option: Basic | Details: 2.5L',
  'archived', 1, '2025-09-03 12:47:40'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #856'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Firozr Wagle', '+971554568292', 'firoz.wagle@gmail.com', 'Volkswagen', 'Passat',
  '2019', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #857', 'Option: Mid Option | Details: Gcc specs, 137000 kms',
  'archived', 1, '2025-09-03 13:28:03'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #857'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'huss ras', '+971557098765', 'ramymalik@gmail.com', 'Hyundai', 'sonata',
  '2014', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #858', 'Option: Mid Option | Details: 2.5L',
  'archived', 1, '2025-09-03 15:01:01'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #858'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Dhanush Shriyan', '+971528903665', 'dhanush8411@gmail.com', 'Chevrolet', 'Captiva',
  '2021', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #859', 'Option: Mid Option | Details: 1.5L turbo',
  'archived', 1, '2025-09-03 15:18:31'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #859'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sultan Baslaib', '+971545443444', 'sssbaslaib79@gmail.com', 'BMW', 'M2',
  '2024', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #860', 'Option: Full Option | Details: M TwinPower Turbo inline 6-cylinder petrol engine',
  'archived', 1, '2025-09-03 15:52:53'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #860'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'padmender singh', '+971559897427', 'padmendersingh@gmail.com', 'Audi', '2015',
  '2015', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #861', 'Option: Mid Option | Details: 2 .0 L turbo',
  'archived', 1, '2025-09-03 16:04:08'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #861'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Shafeer Shaferr', '+971529967858', 'shafeer@gmail.com', 'Audi', 'A8',
  '2011', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #862', 'Option: Full Option | Details: 4.0',
  'archived', 1, '2025-09-03 16:42:12'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #862'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Suhel Shaikh', '+971504584139', 'sssuhail73@gmail.com', 'Mitsubishi', 'Lancer',
  '2016', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #863', 'Option: Mid Option | Details: 2.0',
  'archived', 1, '2025-09-03 16:47:51'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #863'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mahmoud Ammouri', '+971507847713', 'mahmoud.ammouri62@gmail.com', 'Peugeot', '207 cc',
  '2009', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #864', 'Option: Mid Option | Details: 2009 1.5 cc Convertable',
  'archived', 1, '2025-09-03 17:11:04'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #864'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Anwar Raja', '+971568073218', 'moonraja03@gmail.com', 'Infiniti', 'Jx35',
  '2013', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #865', 'Option: Full Option | Details: 3.0',
  'archived', 1, '2025-09-03 17:15:09'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #865'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammed Adel', '+971545458797', 'moe3adel@gmail.com', 'Mercedes-Benz', 'GLC 300',
  '2018', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #866', 'Option: Mid Option | Details: 2.0L - RWD',
  'archived', 1, '2025-09-03 17:16:20'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #866'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohamad Bassam', '+971502080118', 'mb0506934093@gmail.com', 'BMW', '550i',
  '2011', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #867', 'Option: Full Option | Details: 4.4L v8 twin turbo',
  'archived', 1, '2025-09-03 22:20:10'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #867'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Madhu Manku', '+919849726249', 'madhuveera0011@gmail.com', 'Tata', 'Xma',
  '2023', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #871', 'Option: Basic | Details: 11.4',
  'archived', 1, '2025-09-04 06:16:45'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #871'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Hjjjjj Nnnnnnn', '+971555555555', 'jjjjjjjj@gmail.com', 'Mitsubishi', 'Asx',
  '2024', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #872', 'Option: Basic | Details: 2.0 L',
  'archived', 1, '2025-09-04 06:17:26'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #872'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'vipin jose', '+971508705412', 'bullsguys@gmail.com', 'Toyota', 'exr',
  '2015', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #873', 'Option: Mid Option | Details: 2.4l',
  'archived', 1, '2025-09-04 07:28:13'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #873'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Niyas Yousuf', '+971563526998', 'niyasy92@gmail.com', 'Honda', 'Accord',
  '2008', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #874', 'Option: Mid Option | Details: 3.5 v6',
  'archived', 1, '2025-09-04 08:02:30'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #874'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Marie Abubo', '+971506199854', 'mardandrew@gmail.com', 'Renault', 'Duster',
  '2021', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #875', 'Option: Full Option | Details: 2021 Renault Duster 1.6 SE 4 cylinder engine 6-speed CVT transmission and a 4x2 drive train Fuel consumption15.2km/L 5 seater, 350 camera, cruise control, keyless, fog lights, 17-inch wheels Full option',
  'archived', 1, '2025-09-04 08:52:06'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #875'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Nissan Altima', '+971501393317', 'sajangp938@gmail.com', 'Nissan', 'Altima sv 2.5',
  '2018', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #876', 'Option: Full Option | Details: Nissan altima sv',
  'archived', 1, '2025-09-04 09:00:16'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #876'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Rudra Luitel', '+971522702064', 'rudraluitel@yahoo.com', 'Toyota', 'Camry',
  '2003', '260,000 - and more', 'Dubai', 'WP Valuation Lead #877', 'Option: Mid Option | Details: 3.0',
  'archived', 1, '2025-09-04 09:23:53'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #877'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'sabu ms', '+971561150130', 'sabumarath@gmail.com', 'Nissan', 'Altima',
  '2005', '260,000 - and more', 'Dubai', 'WP Valuation Lead #878', 'Option: Mid Option | Details: 2.5s',
  'archived', 1, '2025-09-04 09:28:14'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #878'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Aloy Pasion', '+971544582917', 'aloypsion@gmail.com', 'Mitsubishi', 'Pajero',
  '2018', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #879', 'Option: Full Option | Details: 3.0 4x4 Full option',
  'archived', 1, '2025-09-04 09:45:24'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #879'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'olya ali', '+971522897948', 'olya88ali@gmail.com', 'Toyota', 'corolla IM',
  '2018', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #880', 'Option: Full Option | Details: corolla hatchback IM 2018 canadian specs 83000km',
  'archived', 1, '2025-09-04 09:52:57'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #880'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Haitham Hasan', '+971544495134', 'alhaitham2022@gmail.com', 'Dodge', 'Charger',
  '2015', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #881', 'Option: Full Option | Details: 3.6L full option',
  'archived', 1, '2025-09-04 11:13:38'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #881'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ibrahim Eladawy', '+971554038785', 'ibrahimaladawe2@gmail.com', 'Mercedes-Benz', 'C300',
  '2020', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #882', 'Option: Full Option | Details: 2l',
  'archived', 1, '2025-09-04 12:40:14'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #882'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Rahul Varandani', '+971557051945', 'ricky.varandani@outlook.com', 'Ford', 'Escape',
  '2014', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #884', 'Option: Mid Option | Details: 2.5L',
  'archived', 1, '2025-09-04 17:39:20'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #884'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Nancy Fares', '+971505917611', 'nancyfaress@gmail.com', 'Nissan', 'Sunny',
  '2015', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #885', 'Option: Full Option | Details: 1.5L',
  'archived', 1, '2025-09-04 18:03:11'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #885'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Motasem Qawariq', '+971552896645', 'motasemkowarik@yahoo.com', 'BMW', '530i',
  '2017', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #886', 'Option: Full Option | Details: Luxury Mkit no dents',
  'archived', 1, '2025-09-04 18:19:35'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #886'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Kanaran Kunju', '+971565389693', 'dangeorgeipe@gmail.com', 'Dodge', 'SE',
  '2016', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #889', 'Option: Basic | Details: 3.6 L',
  'archived', 1, '2025-09-04 22:51:26'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #889'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Niyas Yousuf', '+971563526998', 'niyasy92@gmail.com', 'Honda', 'Accord',
  '2008', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #890', 'Option: Mid Option | Details: 3.5 v6',
  'archived', 1, '2025-09-05 09:12:00'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #890'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mevludin Tiric', '+971509101372', 'mevludintiric@gmail.com', 'Infiniti', 'Qx60',
  '2016', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #891', 'Option: Full Option | Details: Suv 3.5 V6',
  'archived', 1, '2025-09-05 09:43:45'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #891'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Razik Mattara', '+971564303447', 'rzkmunna0@gmail.com', 'Ford', 'Ecosport',
  '2016', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #892', 'Option: Mid Option | Details: 1.5l',
  'archived', 1, '2025-09-05 12:20:35'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #892'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sean W', '+971585450087', 'sw1994sw@gmail.com', 'Ford', 'Mustang GT',
  '2022', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #893', 'Option: Full Option | Details: 5.0L GT Premium. 32k km. Active exhaust, blind spot monitor, lane assist. Excellent condition',
  'archived', 1, '2025-09-05 12:48:35'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #893'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ahmed Murshed', '+971543546654', 'ahmed.murshed665@gmail.com', 'Lexus', 'GS 460',
  '2010', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #894', 'Option: Full Option | Details: 4.6L V8',
  'archived', 1, '2025-09-05 15:29:07'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #894'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'O O', '+971501173290', '..@hot.ca', 'Mazda', 'Cx-30',
  '2024', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #895', 'Option: Mid Option | Details: 41401KM',
  'archived', 1, '2025-09-05 18:28:22'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #895'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammed Hussain', '+971585779435', 's4ubl19978@gmail.com', 'Porsche', 'Panamera',
  '2010', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #896', 'Option: Mid Option | Details: 4.8l',
  'archived', 1, '2025-09-05 18:28:39'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #896'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'FOUZER RAHUMAN', '+971509053452', 'sfouzer@yahoo.com', 'Hyundai', 'TUCSON',
  '2009', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #898', 'Option: Basic | Details: 2.0',
  'archived', 1, '2025-09-06 01:54:43'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #898'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ali K', '+971545096708', 'bashaarkhanbiz@gmail.com', 'Audi', 'S7',
  '2014', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #899', 'Option: Full Option | Details: 4.0 V8 sportback',
  'archived', 1, '2025-09-06 03:46:44'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #899'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'MATHEW JOHN', '+971505973394', 'mathewjohn13@hotmail.com', 'Nissan', 'Tiida',
  '2006', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #900', 'Option: Basic | Details: 1.6 L',
  'archived', 1, '2025-09-06 06:29:57'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #900'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Farman Khan', '+971501522739', 'farmankhan560@gmail.com', 'Volkswagen', 'Jetta',
  '2014', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #901', 'Option: Full Option | Details: 2.0L full option with sunroof and cruise',
  'archived', 1, '2025-09-06 09:42:14'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #901'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Arshiyah Kaiser', '+971553924963', 'arshiyah@me.com', 'Aston Martin', 'Vantage',
  '2019', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #902', 'Option: Mid Option | Details: V8, 4.0L',
  'archived', 1, '2025-09-06 09:45:25'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #902'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'faisal kp', '+971544402827', 'fizaizaf@gmail.com', 'GMC', 'GMC Acadia',
  '2015', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #903', 'Option: Full Option | Details: 140000 km',
  'archived', 1, '2025-09-06 09:58:22'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #903'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Shreedhar Shanmugam', '+971552799616', 'shree681@gmail.com', 'Chery', 'Tiggo 7',
  '2018', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #905', 'Option: Mid Option | Details: 1.5',
  'archived', 1, '2025-09-06 13:18:38'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #905'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Zahoor Rahman', '+971508300421', 'zahoorkhan_mt@yahoo.com', 'Hyundai', 'Genesis',
  '2019', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #906', 'Option: Full Option | Details: 3.8L',
  'archived', 1, '2025-09-06 15:14:15'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #906'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Adnan Hasan', '+971545243608', 'adnan.mashhadi@gmail.com', 'Nissan', 'Murrano',
  '2015', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #907', 'Option: Full Option | Details: 3 l',
  'archived', 1, '2025-09-06 15:44:21'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #907'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Binesh Rajan', '+971561155152', 'binnyazerty@gmail.com', 'Mitsubishi', 'Pajero',
  '2013', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #909', 'Option: Full Option | Details: 3.5 l',
  'archived', 1, '2025-09-06 16:20:40'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #909'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Saravanan Annamalai', '+971504659283', 'sarav001@gmail.com', 'Mini', 'Cooper clubman S',
  '2017', '0 - 20,000', 'Dubai', 'WP Valuation Lead #910', 'Option: Full Option | Details: 1.6 L',
  'archived', 1, '2025-09-06 17:28:07'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #910'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ahmed Kjan', '+971525900786', 'mbahadur1@gmail.com', 'Hyundai', 'Sonata',
  '2015', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #912', 'Option: Mid Option | Details: Sport',
  'archived', 1, '2025-09-06 19:43:14'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #912'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Raza Ahma', '+971545822608', 'anzulaqeel@icloud.com', 'Audi', 'A8',
  '2012', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #914', 'Option: Mid Option | Details: 4.5',
  'archived', 1, '2025-09-06 21:12:39'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #914'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Salah Haridy', '+971582687140', 'salahbhit@gmail.com', 'Peugeot', '508',
  '2018', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #915', 'Option: Full Option | Details: 1.6 Turbo - full option',
  'archived', 1, '2025-09-06 22:44:05'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #915'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ava marteen', '+971563458745', 'avamarteen2@gmail.com', 'Bugatti', 'Chiron',
  '2020', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #917', 'Option: Full Option | Details: 3.0',
  'archived', 1, '2025-09-07 00:23:34'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #917'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Titto V', '+971522808925', 'tittovgregory@gmail.com', 'Mitsubishi', 'Lancers',
  '2015', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #918', 'Option: Mid Option | Details: 2',
  'archived', 1, '2025-09-07 05:47:15'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #918'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Rashed Almuharrami', '+971526658255', 'rashidaliuae583@gmail.com', 'Toyota', 'Camry',
  '2018', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #919', 'Option: Full Option | Details: SE 4v',
  'archived', 1, '2025-09-07 12:22:04'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #919'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ria Vineeth', '+971556311774', 'raj.vin2005@gmail.com', 'Peugeot', 'RCZ',
  '2012', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #920', 'Option: Mid Option | Details: 1.6L Turbo',
  'archived', 1, '2025-09-07 12:39:11'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #920'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Syed Hassan', '+971557723593', 'ghazni.hassan@gmail.com', 'Mercedes-Benz', 'dlc 300',
  '2022', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #922', 'Option: Full Option | Details: 2.0l',
  'archived', 1, '2025-09-07 12:46:05'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #922'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Muhammad Ashiq', '+971528073130', 'ashiiqoo888@gmail.com', 'Lamborghini', 'Huracan',
  '2021', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #923', 'Option: Full Option | Details: 700hp',
  'archived', 1, '2025-09-07 12:49:08'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #923'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Bisher Al Khalidi', '+971506230124', 'bkhalidi@gmail.com', 'Ford', 'Expedition',
  '2021', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #924', 'Option: Full Option | Details: 3.5L',
  'archived', 1, '2025-09-07 13:04:11'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #924'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Kazi Mahir', '+971567859037', 'kazimahir1221@gmail.com', 'Kia', 'Optima',
  '2018', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #927', 'Option: Full Option | Details: 2.4L EX',
  'archived', 1, '2025-09-07 13:17:45'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #927'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Saif Raees', '+971557320869', 'saifr5274@gmail.com', 'Toyota', 'Hilux pickup',
  '2007', '260,000 - and more', 'Dubai', 'WP Valuation Lead #928', 'Option: Mid Option | Details: It’s white color hilux 2007 model with 7 lake km driven',
  'archived', 1, '2025-09-07 13:30:06'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #928'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mahmoud khalouf', '+971529192030', 'mr_mk2010@hotmail.com', 'Nissan', '2019',
  '2019', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #929', 'Option: Full Option | Details: 400',
  'archived', 1, '2025-09-07 13:31:19'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #929'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'PRASHANT MENON', '+971543469587', 'menonrash@rediffmail.com', 'Toyota', 'Fortuner',
  '2022', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #930', 'Option: Full Option | Details: 4.0L',
  'archived', 1, '2025-09-07 13:38:04'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #930'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Alameen Ali', '+971561123130', 'alameen.ali1999@gmail.com', 'Ford', 'Ford focus',
  '2018', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #931', 'Option: Full Option | Details: Airbag malfunction issue',
  'archived', 1, '2025-09-07 13:59:31'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #931'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mandar M', '+971557425299', 'mandarmasteruae@gmail.com', 'Dodge', 'SXT',
  '2021', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #932', 'Option: Mid Option | Details: 3.6',
  'archived', 1, '2025-09-07 14:25:21'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #932'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mustafa Mohd', '+971526061390', 'm1786444@gmail.com', 'GMC', 'Slt',
  '2016', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #934', 'Option: Full Option | Details: 5.3',
  'archived', 1, '2025-09-07 14:29:13'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #934'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sharon Rulloda', '+971504568452', 'shairulloda@gmail.com', 'Audi', 'A4',
  '2007', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #935', 'Option: Full Option | Details: Good',
  'archived', 1, '2025-09-07 15:45:29'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #935'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Gaurav Agrawal', '+971552317264', 'gaurav8880@yahoo.com', 'Ford', 'Explorer',
  '2022', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #936', 'Option: Full Option | Details: ST (Sports Trim), Full Option, 3 L, V 6, Ecobosst, 400 HP',
  'archived', 1, '2025-09-07 17:51:39'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #936'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Thomas B', '+971558432389', 'mclipz85@gmail.com', 'Renault', 'KOLEOS',
  '2017', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #937', 'Option: Basic | Details: 2.5L',
  'archived', 1, '2025-09-07 20:12:53'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #937'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Idris Shabbir', '+971566455372', 'idrisshabbir5253@gmail.com', 'Nissan', 'Sentra',
  '2020', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #938', 'Option: Mid Option | Details: 1.6 ltrs, Red, immaculate condition',
  'archived', 1, '2025-09-07 20:25:47'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #938'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Joseph Malak', '+971563763230', 'josephmofeed@gmail.com', 'Mitsubishi', 'ASX',
  '2017', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #939', 'Option: Basic | Details: 2000 cc',
  'archived', 1, '2025-09-07 21:01:45'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #939'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Shijith PM', '+971504629207', 'pm.shijith@gmail.com', 'Jeep', 'Grand Cherokee',
  '2019', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #941', 'Option: Full Option | Details: 3.6',
  'archived', 1, '2025-09-08 03:10:28'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #941'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Anupriya Goyal', '+971506032006', 'anupriya.goyal@yahoo.com', 'BMW', 'X3 full option',
  '2017', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #942', 'Option: Full Option | Details: Still under service cintract',
  'archived', 1, '2025-09-08 03:13:22'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #942'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Pavan Deepak', '+971504553857', 'pvndpk@gmail.com', 'Ford', 'Bronco sport',
  '2022', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #943', 'Option: Mid Option | Details: 1.5 turbo',
  'archived', 1, '2025-09-08 05:13:06'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #943'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Gina Galcescu', '+971502870233', 'gina.florina32@icloud.com', 'Jeep', 'Renegade',
  '2018', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #944', 'Option: Basic | Details: 2.4',
  'archived', 1, '2025-09-08 07:11:19'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #944'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'HAMZA MAHMOUD', '+971502669179', 'hamzastudy.2005@gmail.com', 'Chevrolet', 'TRAVERS',
  '2012', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #945', 'Option: Mid Option | Details: 3.6L',
  'archived', 1, '2025-09-08 07:50:01'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #945'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Syed Murtuza', '+971569455603', 'syedmurtuza46@gmail.com', 'Volkswagen', 'Golf GTI',
  '2016', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #947', 'Option: Full Option | Details: Golf GTI',
  'archived', 1, '2025-09-08 08:57:13'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #947'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ibrahim Salim', '+971581767828', 'ibrahimmohdsalim1@gmail.com', 'Toyota', 'Alphard',
  '2015', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #948', 'Option: Full Option | Details: 3.5l',
  'archived', 1, '2025-09-08 09:08:08'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #948'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'nizam muhammad', '+971569239150', 'nizam1977@hotmail.com', 'Nissan', 'sentra',
  '2020', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #949', 'Option: Full Option | Details: 1.6',
  'archived', 1, '2025-09-08 11:38:36'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #949'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'M Quais', '+971585881845', 'quaisking786@gmail.com', 'Honda', 'Accord',
  '2012', '260,000 - and more', 'Dubai', 'WP Valuation Lead #950', 'Option: Mid Option | Details: Accord Sedan',
  'archived', 1, '2025-09-08 12:21:53'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #950'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Theressa Boyatac', '+971504689258', 'theressa.boyatac@icloud.com', 'Nissan', 'xtrail',
  '2019', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #951', 'Option: Mid Option | Details: 2.0',
  'archived', 1, '2025-09-08 15:03:40'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #951'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohamed Adam', '+971509668604', 'moadam97@outloom.com', 'Lexus', 'Is 200t',
  '2016', '260,000 - and more', 'Dubai', 'WP Valuation Lead #953', 'Option: Full Option | Details: 2.0L',
  'archived', 1, '2025-09-08 17:53:23'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #953'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'khader shashaa', '+971553828100', 'khader.shashaa@gmail.com', 'Porsche', '2015',
  '2015', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #954', 'Option: Full Option | Details: 3.4l',
  'archived', 1, '2025-09-08 18:35:47'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #954'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohd Faraz', '+971505041433', 'mohdfaraz957@gmail.com', 'GAC', 'GAC GA8',
  '2022', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #955', 'Option: Full Option | Details: 2.0L',
  'archived', 1, '2025-09-08 20:41:14'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #955'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Yunus Fazly', '+971521133128', 'yunusfb408@gmail.com', 'Audi', 'S3',
  '2017', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #956', 'Option: Full Option | Details: 2.0 TFSI',
  'archived', 1, '2025-09-08 21:53:04'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #956'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mehnaaz Ahmef', '+971561556285', 'emailmehnaaz14@gmail.com', 'MG', 'ZS Trophy',
  '2022', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #957', 'Option: Full Option | Details: 3.5',
  'archived', 1, '2025-09-08 22:43:30'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #957'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohamed Eladham', '+971545605535', 'mizowed01@gmail.com', 'Mercedes-Benz', 'C300',
  '2019', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #958', 'Option: Full Option | Details: 2.0L',
  'archived', 1, '2025-09-09 05:15:31'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #958'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mario Coelho', '+971556998757', 'alidafernandes07@gmail.com', 'Toyota', '2013',
  '2013', '260,000 - and more', 'Dubai', 'WP Valuation Lead #959', 'Option: Basic | Details: 2.7l',
  'archived', 1, '2025-09-09 05:33:39'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #959'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'M Jahanzaib', '+971504788221', 'jahanzaib@gmail.com', 'Nissan', 'Altima',
  '2012', '260,000 - and more', 'Dubai', 'WP Valuation Lead #960', 'Option: Mid Option | Details: 2.5',
  'archived', 1, '2025-09-09 06:15:18'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #960'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Muhammad Omer', '+971566443481', 'm.omer@al-muhandes.com', 'Toyota', 'Corolla',
  '2022', '0 - 20,000', 'Dubai', 'WP Valuation Lead #961', 'Option: Mid Option | Details: 1.6l',
  'archived', 1, '2025-09-09 06:32:27'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #961'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'sitaram Jangid', '+971545818148', 'sitaram@aptustrading.com', 'Jaguar', 'f pace',
  '2018', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #962', 'Option: Full Option | Details: 3.0L',
  'archived', 1, '2025-09-09 07:01:25'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #962'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Noor Mohamed', '+971502880857', 'eaznoor@gmail.com', 'Honda', 'honda civic',
  '2008', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #963', 'Option: Mid Option | Details: 1.8 lxi',
  'archived', 1, '2025-09-09 08:09:47'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #963'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'syed zafarulla', '+971553557690', 'zafarmailing@gmail.com', 'Jaguar', '2011',
  '2011', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #964', 'Option: Mid Option | Details: New tyres major service done',
  'archived', 1, '2025-09-09 09:17:46'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #964'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Preetham Monteiro', '+971506969164', 'monteirop7179@gmail.com', 'Ford', 'mustang',
  '2015', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #965', 'Option: Full Option | Details: 2.4 turbo',
  'archived', 1, '2025-09-09 20:28:44'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #965'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammad Al Ghbary', '+971543999260', 'mohammad-alimam1@hotmail.com', 'Lexus', 'LS430',
  '2003', '260,000 - and more', 'Dubai', 'WP Valuation Lead #966', 'Option: Mid Option | Details: 4.3L',
  'archived', 1, '2025-09-09 21:23:06'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #966'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Yaser Abdulrahman', '+971568625076', 'yaserhu@gmail.com', 'Lincoln', 'Mkx',
  '2008', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #967', 'Option: Full Option | Details: Full option',
  'archived', 1, '2025-09-10 06:46:02'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #967'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Shaidur Rahman', '+971543962023', 'jeddah_ec@yahoo.com', 'Toyota', 'Yaris',
  '2012', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #968', 'Option: Full Option | Details: 1.3ltr',
  'archived', 1, '2025-09-10 07:34:39'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #968'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Oliver Garcia', '+971547903573', 'olivergarcia1920@gmail.com', 'Dodge', 'Charger',
  '2014', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #969', 'Option: Full Option | Details: 3.6L',
  'archived', 1, '2025-09-10 08:30:45'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #969'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'unni Pillai', '+971558350643', 'upillai@gmolx.com', 'Mercedes-Benz', 'AMG E 63S',
  '2021', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #970', 'Option: Full Option | Details: 5.0',
  'archived', 1, '2025-09-10 08:57:10'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #970'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'CELINE MOUSTAQUIL', '+971506311834', 'celinekudu@yahoo.com', 'Honda', 'CRV',
  '2008', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #971', 'Option: Mid Option | Details: 2.0',
  'archived', 1, '2025-09-10 09:20:56'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #971'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohieddin K', '+971506128116', 'moheymmk@gmail.com', 'Mercedes-Benz', 'GLS 500',
  '2017', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #972', 'Option: Full Option | Details: V8 Full Option',
  'archived', 1, '2025-09-10 13:39:11'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #972'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Nehal Rizvi', '+971566206903', 'nehalvolcano96@gmail.com', 'Mazda', 'Mazda 6',
  '2005', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #973', 'Option: Mid Option | Details: 2.2',
  'archived', 1, '2025-09-10 14:24:39'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #973'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'M Ruslan', '+971555666040', 'russlaning@yahoo.com', 'Kia', 'Telluride',
  '2020', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #974', 'Option: Full Option | Details: Top of the line GT VIP Seats',
  'archived', 1, '2025-09-10 16:01:02'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #974'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'k mal', '+971555555555', 'kmal10380@gmail.com', 'Chevrolet', 'captiva',
  '2016', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #975', 'Option: Full Option | Details: 3.0l',
  'archived', 1, '2025-09-10 16:55:23'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #975'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Faisal Liaqat', '+971555722463', 'ummerubab171@gmail.com', 'Exeed', 'VX',
  '2024', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #976', 'Option: Full Option | Details: Original paint',
  'archived', 1, '2025-09-10 22:02:43'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #976'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Farooq Jaffer', '+971563370382', 'farooqjaffer341@gmail.com', 'Volkswagen', 'Golf gti',
  '2019', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #977', 'Option: Mid Option | Details: 2.0 turbo',
  'archived', 1, '2025-09-11 00:55:27'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #977'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'BRONCO uno', '+971509157778', 'renier_perez18@yahoo.com', 'Honda', 'Honda city',
  '2020', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #978', 'Option: Basic | Details: 1.6 engine',
  'archived', 1, '2025-09-11 02:53:57'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #978'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sharjeel Nasir', '+971558242712', 'sharjeelnasir914@gmail.com', 'Nissan', '2010',
  '2010', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #979', 'Option: Full Option | Details: 2.5z',
  'archived', 1, '2025-09-11 05:50:52'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #979'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'AMITH ananthakrishnan', '0567950627', 'amith.seine@gmail.com', 'BMW', '318i',
  '2018', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #980', 'Option: Mid Option | Details: 1.5',
  'archived', 1, '2025-09-11 06:32:54'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #980'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'wa wa', '+971554437120', 'waleed5452003@gmail.com', 'Toyota', 'rav4',
  '2015', '260,000 - and more', 'Dubai', 'WP Valuation Lead #981', 'Option: Mid Option | Details: 265000 km',
  'archived', 1, '2025-09-11 06:40:34'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #981'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Emely Comia', '+971585051763', 'pemie.cruz@yahoo.com', 'Chevrolet', 'Sonic',
  '2016', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #982', 'Option: Full Option | Details: Make/Model: Chevrolet Sonic – Year: 2016 – Engine: 1.6L Automatic (Korean specs) – Mileage: 140,000 km – Color: White – Registration: Valid until (April/2026) – Condition: Excellent, no faults or defects (all previous minor issues repaired) – Asking Price: AED 15,000 (negotiable) – Contact: 0585051763 (WhatsApp/call)',
  'archived', 1, '2025-09-11 07:12:04'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #982'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammed alrayyes', '+971505751056', 'mrayyes1980@gmail.com', 'Mazda', 'cx9',
  '2014', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #983', 'Option: Full Option | Details: 6',
  'archived', 1, '2025-09-11 08:19:06'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #983'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'h k', '+971568965421', 'gjkklhkljh@yahoo.com', 'Mercedes-Benz', 'c200',
  '2019', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #984', 'Option: Mid Option | Details: gcc',
  'archived', 1, '2025-09-11 11:13:18'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #984'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Zenen Anand', '+971504829045', 'gzenes@gmail.com', 'Mitsubishi', 'Lancer EX',
  '2015', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #985', 'Option: Mid Option | Details: 2.0L',
  'archived', 1, '2025-09-11 11:39:50'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #985'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Bassem Magdi', '+971505078896', 'bassemagdi@gmail.com', 'Ford', 'Fusion',
  '2019', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #986', 'Option: Full Option | Details: 2.4L full options ecoboost',
  'archived', 1, '2025-09-11 12:04:00'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #986'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Vishnu Pushkaran', '+971588376269', 'vishnuakp@gmail.com', 'BMW', '2015',
  '2015', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #987', 'Option: Mid Option | Details: 1.6L twin power turbo',
  'archived', 1, '2025-09-11 12:27:03'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #987'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'selvakumar shanmugam', '+971551055217', 'sanjayselva2005@gmail.com', 'Honda', '2009',
  '2009', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #988', 'Option: Full Option | Details: 2.0',
  'archived', 1, '2025-09-11 12:32:10'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #988'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Imran Pathan', '+971552904020', 'imran_pathan@live.in', 'Toyota', 'RAV4',
  '2024', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #989', 'Option: Full Option | Details: 2.5L Hybrid VXR',
  'archived', 1, '2025-09-11 13:00:38'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #989'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Samir Mohamed', '+971552530089', 'samverr2004@gmail.com', 'Volkswagen', 'Golf',
  '2018', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #990', 'Option: Basic | Details: Tsi engine base model non gcc',
  'archived', 1, '2025-09-11 13:05:01'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #990'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Aamena Adam', '+971543368576', 'aamena.adam08@gmail.com', 'Opel', 'Grandland X',
  '2023', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #991', 'Option: Basic | Details: Gs line 1.6',
  'archived', 1, '2025-09-11 13:06:34'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #991'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'nabeel ahmed', '+971545686961', 'nabeelukp@gmail.com', 'Nissan', 'altima',
  '2008', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #992', 'Option: Full Option | Details: good condition for running, no mechanical fault / repair. perfect inside also',
  'archived', 1, '2025-09-11 13:53:02'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #992'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Faray Nasir', '+971585996930', 'fbn795@gmail.com', 'Lexus', 'RX 350',
  '2018', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #993', 'Option: Full Option | Details: RX 350',
  'archived', 1, '2025-09-11 16:50:51'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #993'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Brian Cogs', '+971585805112', 'boiltre@gmail.com', 'Audi', 'Q5',
  '2017', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #994', 'Option: Basic | Details: 2L',
  'archived', 1, '2025-09-11 19:12:02'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #994'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Moh Ayub', '+971562620556', 'goldstarelwctronics@icloud.com', 'Toyota', 'Toyota Corolla cross',
  '2024', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #995', 'Option: Full Option | Details: 1.8litre hybrid gli',
  'archived', 1, '2025-09-11 23:47:09'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #995'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Prem Lal Puri', '+971553314239', 'prempuri619@gmail.com', 'Mazda', '2002',
  '2002', '260,000 - and more', 'Dubai', 'WP Valuation Lead #996', 'Option: Mid Option | Details: Mazda - 626 lx - Japan - G.V.W.1800 - Engine N0- FS984992',
  'archived', 1, '2025-09-12 07:57:01'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #996'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Anasahmed Sarkawas', '+971508673347', 'anas@alsalaami.com', 'Nissan', 'Patrol',
  '2013', '260,000 - and more', 'Dubai', 'WP Valuation Lead #997', 'Option: Full Option | Details: 5.6L',
  'archived', 1, '2025-09-12 10:32:45'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #997'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Moiz Hassan', '+971566850120', 'moizhassan50@gmail.com', 'Land Rover', '2015',
  '2015', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #998', 'Option: Full Option | Details: 2.0',
  'archived', 1, '2025-09-12 13:18:13'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #998'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sharon Raj', '+971562303192', 'saishaan0114@gmail.com', 'Renault', 'Duster',
  '2015', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1000', 'Option: Mid Option | Details: 2.0L',
  'archived', 1, '2025-09-12 18:12:47'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1000'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Eisa Al otaibi', '+971563622021', 'eisaplayz7@gmail.com', 'Toyota', 'Fortuner',
  '2012', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1001', 'Option: Full Option | Details: Toyota Fortuner SR5 4.0L V6',
  'archived', 1, '2025-09-12 18:40:26'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1001'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ronald Eugenio', '+971562244773', 'roneugenio1129@gmail.com', 'Toyota', 'Camry',
  '2004', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1002', 'Option: Basic | Details: 2.4L',
  'archived', 1, '2025-09-12 19:08:46'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1002'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Rashed Zarzour', '+971564484745', 'rashedyu80@gmail.com', 'Toyota', 'Fortuner',
  '2018', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1003', 'Option: Full Option | Details: 6v 4l',
  'archived', 1, '2025-09-12 19:24:23'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1003'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Christine Rosete', '+971567192127', 'barosete1208@yahoo.com', 'Ford', '2014',
  '2014', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1004', 'Option: Full Option | Details: 2.0',
  'archived', 1, '2025-09-12 20:00:12'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1004'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Tin Rosete', '+971567192127', 'barosete1208@yahoo.com', 'Ford', '2014',
  '2014', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1005', 'Option: Full Option | Details: 2.0',
  'archived', 1, '2025-09-12 20:33:55'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1005'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'yhutgg gvbhnn', '+971503098777', 'hj@gmail.com', 'BMW', '325i',
  '2009', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1006', 'Option: Mid Option | Details: 3',
  'archived', 1, '2025-09-12 21:30:13'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1006'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohamed Usman', '+971567299792', 'usmaneer@gmail.com', 'Mercedes-Benz', 'GLC 300',
  '2018', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1007', 'Option: Mid Option | Details: Accident free Vehicle - No dent and Scretch - Original Paint - New Tyres and Battery - Freeze Chill AC - Large Boot Space - Smooth Engine (No need to spend single dirham, just buy and drive). *Zero5six7two9nine7nine2* Mileage : only 87000 KM Contact : 0567299792 *Timepass People Stay Away* Car Features: 2.0L Turbocharged I4 petrol engine, 7-speed automatic transmission, and standard 4MATIC all-wheel drive in some configurations. Key features include LED daytime running lights, power tailgate, power windows, heated door mirrors with side turn signals, and a power liftgate. Inside, it offers climate control, a central infotainment display, and various comfort features like heated mirrors, with available premium sound systems and heated steering wheels',
  'archived', 1, '2025-09-12 21:34:01'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1007'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'ASHLEY DANIEL', '+971501430218', 'athensgcm@gmail.com', 'Nissan', 'MAXIMA',
  '2016', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1008', 'Option: Mid Option | Details: 3.5L',
  'archived', 1, '2025-09-13 05:08:20'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1008'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ronilo De perio', '+971569829776', 'rbdeperio@gmail.com', 'Mitsubishi', 'Lancer',
  '2009', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #1009', 'Option: Basic | Details: 1.3L',
  'archived', 1, '2025-09-13 06:43:28'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1009'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Humaid Alkaabi', '+971555524556', 'abc12v34@gmail.com', 'Mercedes-Benz', 'E300',
  '2014', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1011', 'Option: Mid Option | Details: 3.0',
  'archived', 1, '2025-09-13 08:20:13'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1011'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'kelly cooper', '+971585708029', 'kellycooper16x@gmail.com', 'Mazda', '6',
  '2020', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1012', 'Option: Mid Option | Details: 2.5',
  'archived', 1, '2025-09-13 08:53:15'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1012'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'ABDELRAHMAN zakaria', '+971563055372', 'abdelrahmanzakaria.5b.br.sips@gmail.com', 'Kia', 'optima',
  '2018', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #1013', 'Option: Full Option | Details: full option non gcc american specs perfect condition wwarranty still ongoing v4 2500 cc xenon lights big sc',
  'archived', 1, '2025-09-13 09:53:59'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1013'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ahmad Mukhtiar', '+971565062823', 'ahmadmukhtiar@gmail.com', 'Toyota', 'Corolla',
  '2013', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #1014', 'Option: Full Option | Details: 1.3L',
  'archived', 1, '2025-09-13 10:26:59'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1014'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Velavan M', '+971586425011', 'mvelavan@hotmail.com', 'Toyota', 'Camry',
  '2024', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #1015', 'Option: Full Option | Details: Hybrid 2.5',
  'archived', 1, '2025-09-13 10:45:16'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1015'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Allister Theron', '+971551611731', 'allistairtheron3@gmail.com', 'Ford', 'Ford',
  '2013', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1016', 'Option: Full Option | Details: Explorer Sport',
  'archived', 1, '2025-09-13 10:52:10'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1016'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'varun valsan', '+971565553080', 'varun.valsan1@gmail.com', 'Dodge', 'durango',
  '2021', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1017', 'Option: Mid Option | Details: v6',
  'archived', 1, '2025-09-13 11:38:25'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1017'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Shams KV', '+971503582560', 'alfanaruae@gmail.com', 'Nissan', '2011',
  '2011', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1018', 'Option: Mid Option | Details: 1.6',
  'archived', 1, '2025-09-13 15:28:23'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1018'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Shamsu KV', '+971503582560', 'alfanaruae@gmail.com', 'Nissan', '2011',
  '2011', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #1019', 'Option: Mid Option | Details: 1.3',
  'archived', 1, '2025-09-13 15:45:55'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1019'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Maya Zouhair', '+971526196772', 'mayadabaghdady@gmail.com', 'Mercedes-Benz', 'C200',
  '2021', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1020', 'Option: Basic | Details: 100,000 km',
  'archived', 1, '2025-09-13 17:10:11'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1020'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Adnan Jaber', '+971561365887', 'adnan.sohaib047@gmail.com', 'Nissan', 'ALTIMA 3.5SL',
  '2018', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1022', 'Option: Full Option | Details: 3.5SL',
  'archived', 1, '2025-09-13 18:26:33'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1022'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Waqas Ahmed', '+971502378169', 'waqasbamta36@gmail.com', 'Honda', 'Civic',
  '2010', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1023', 'Option: Full Option | Details: 1.8 vti',
  'archived', 1, '2025-09-13 19:51:07'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1023'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ahmed andalla', '+971508440500', 'alshnasi@hotmail.com', 'Ford', 'F150',
  '2018', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1024', 'Option: Mid Option | Details: 3.5',
  'archived', 1, '2025-09-13 19:57:55'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1024'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Antonio Castaldi', '+971566160701', 'antonio.castaldi1985@gmail.com', 'Mercedes-Benz', 'Cls 63 AMG',
  '2012', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1025', 'Option: Full Option | Details: 55',
  'archived', 1, '2025-09-13 20:01:42'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1025'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sabeel K', '+971507294386', 'ksabeel86@gmail.com', 'Hyundai', 'TUCSON',
  '2012', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1026', 'Option: Full Option | Details: 2.0',
  'archived', 1, '2025-09-13 20:40:50'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1026'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Muhammad Ali Baig', '+971503604700', 'mohammadalibaig92@gmail.com', 'Chevrolet', 'Cruze',
  '2014', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1028', 'Option: Mid Option | Details: 2.0L',
  'archived', 1, '2025-09-14 08:11:01'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1028'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Basel Almaqtari', '+971504431144', 'basel247@gmail.com', 'Mercedes-Benz', 'E350',
  '2010', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1029', 'Option: Full Option | Details: 3.5 L .AMG Kit',
  'archived', 1, '2025-09-14 08:19:27'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1029'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Jigna Sini', '+971525796761', 'jignadevalia85@gmail.com', 'Mitsubishi', 'Rosa',
  '2016', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1030', 'Option: Full Option | Details: 100 ltr',
  'archived', 1, '2025-09-14 09:01:59'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1030'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohamad .', '+971506073887', 'na@nas.com', 'Kia', 'Cerato KOUP',
  '2013', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1031', 'Option: Full Option | Details: 2.0L, Full Option, 285KMS, GCC',
  'archived', 1, '2025-09-14 09:31:13'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1031'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'jack jack', '+971565031475', 'aj_armaghanin@icloud.com', 'Chevrolet', 'RS',
  '2017', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1032', 'Option: Full Option | Details: 3.6L',
  'archived', 1, '2025-09-14 09:51:44'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1032'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Eldho Jo', '+971505144283', 'eldhosejose007@gmail.com', 'Honda', 'Ex',
  '2022', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #1033', 'Option: Full Option | Details: 1.5T',
  'archived', 1, '2025-09-14 09:56:35'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1033'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Falguni Desai', '+971553070473', 'falguninileshdesai@gmail.com', 'Toyota', 'Rav4',
  '2003', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1034', 'Option: Basic | Details: 2.5L',
  'archived', 1, '2025-09-14 11:33:08'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1034'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Majed Mahmoud', '+971528338151', 'majed.royal2014@gmail.com', 'Volkswagen', 'Passat',
  '2016', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1035', 'Option: Full Option | Details: Passat - sport - 2.5L top off the rang',
  'archived', 1, '2025-09-14 11:48:50'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1035'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Anil Bhingare', '+971523319694', 'anilrbhingare@gmail.com', 'Audi', 'Quadra',
  '2017', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1036', 'Option: Mid Option | Details: V5',
  'archived', 1, '2025-09-14 12:29:53'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1036'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ricky Arora', '+971501357811', 'me4684.ricky@gmail.com', 'Chevrolet', 'Cruze',
  '2016', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1037', 'Option: Full Option | Details: GCC 1.8',
  'archived', 1, '2025-09-14 12:38:22'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1037'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Vineet Bhandari', '+971554195056', 'buynsellajman@gmail.com', 'Chevrolet', 'Captiva',
  '2010', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1038', 'Option: Basic | Details: 2.4',
  'archived', 1, '2025-09-14 12:56:25'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1038'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Manoj Warrier', '+971558663454', 'manojntop@gmail.com', 'Renault', 'Koleos',
  '2022', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #1039', 'Option: Full Option | Details: 2.5L',
  'archived', 1, '2025-09-14 13:49:20'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1039'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Yousuf Paracha', '+971585408943', 'yousufparacha@hotmail.com', 'Mazda', 'Maza 3',
  '2019', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1040', 'Option: Basic | Details: 1.6',
  'archived', 1, '2025-09-14 14:41:44'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1040'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Arlo fonz Capili', '+971563300373', 'afpcapili@gmail.com', 'Honda', 'Civic',
  '2018', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1041', 'Option: Full Option | Details: 1.5L turbo. Hatchback with mods',
  'archived', 1, '2025-09-14 15:34:20'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1041'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohd Imran', '+971588813326', 'mohdimran6112@gmail.com', 'Ford', 'EcoSport',
  '2016', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1042', 'Option: Mid Option | Details: Mid options',
  'archived', 1, '2025-09-14 16:30:29'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1042'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Taam Abdulmajid', '+971508586482', 'taamabdulmajid@gmail.com', 'Mitsubishi', 'Attrage',
  '2021', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #1043', 'Option: Mid Option | Details: 1.2L',
  'archived', 1, '2025-09-14 16:34:10'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1043'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'sekh wasim akram', '+971557688191', 'wasimakram9297@gmail.com', 'Hyundai', 'Accent',
  '2013', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1045', 'Option: Basic | Details: 1.6L',
  'archived', 1, '2025-09-14 17:28:59'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1045'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammad Zahid', '+971589328804', 'z786warsi@gmail.com', 'Kia', 'Sonet',
  '2023', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #1046', 'Option: Full Option | Details: 1.5L',
  'archived', 1, '2025-09-14 18:47:26'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1046'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Vatsal Dave', '+971552703382', 'dave.vatsal@gmail.com', 'BMW', 'X5 50I M Sport',
  '2011', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1047', 'Option: Full Option | Details: 4.4',
  'archived', 1, '2025-09-14 19:27:49'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1047'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Rahul Shukla', '+971543432471', 'mailme.rahulshukla@gmail.com', 'Kia', 'Optima',
  '2014', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1048', 'Option: Full Option | Details: 2.0lL',
  'archived', 1, '2025-09-14 19:43:31'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1048'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Tahir Tahir', '+971504945676', 'saud.beyat@gmail.com', 'Toyota', 'Land Cruiser',
  '2023', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1049', 'Option: Full Option | Details: Gxr 3.5 turbo',
  'archived', 1, '2025-09-14 19:50:56'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1049'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sandeep Singh', '+971588930668', 'deepsan752@gmail.com', 'Chrysler', '300 C',
  '2014', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1050', 'Option: Full Option | Details: 3.6 L',
  'archived', 1, '2025-09-14 20:35:52'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1050'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abdulrahman Altakriti', '+971585797969', 'tako.af@aol.com', 'Alfa Romeo', '159',
  '2007', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1051', 'Option: Full Option | Details: New engine new clutch packs 2.2 jts limited edition',
  'archived', 1, '2025-09-14 22:47:38'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1051'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sainath Reddy Marunganti', '+971523292271', 'sai.unixsg@gmail.com', 'Audi', 'Audi Q5',
  '2014', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1054', 'Option: Basic | Details: 2.0',
  'archived', 1, '2025-09-15 03:27:03'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1054'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Jake G', '+971501643526', 'jake@gmail.com', 'Renault', 'koleos',
  '2015', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1055', 'Option: Full Option | Details: luxury edition, pan roof, leather seats, bose sound system, digital thermostat, heated seats',
  'archived', 1, '2025-09-15 04:10:45'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1055'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'HANEEF MAHROOF', '+971555815001', 'haneefabbaad@gmail.com', 'JAC', 'J6',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #1056', 'Option: Mid Option | Details: 2 LTR',
  'archived', 1, '2025-09-15 06:06:25'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1056'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Jeanet Deocampo', '+971555151466', 'r_ziannen@yahoo.com', 'Renault', 'Fluence',
  '2012', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1057', 'Option: Basic | Details: Sedan 1.6',
  'archived', 1, '2025-09-15 06:15:12'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1057'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Faraz Mansoor', '+971549993235', 'farazmansoor7@gmail.com', 'Hyundai', 'Elantra',
  '2021', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1058', 'Option: Mid Option | Details: 2.0',
  'archived', 1, '2025-09-15 06:33:30'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1058'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'cherry antipala', '+971504769212', 'chix.antipala@gmail.com', 'Mitsubishi', 'lancer ex',
  '2016', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1059', 'Option: Basic | Details: 1.6L',
  'archived', 1, '2025-09-15 06:40:22'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1059'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Hesss Al ali', '+971505820081', 'hessa-9o9i@hotmail.com', 'Mercedes-Benz', 'A250',
  '2019', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1060', 'Option: Full Option | Details: 11800km',
  'archived', 1, '2025-09-15 06:58:33'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1060'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'HANAN ASHRAF', '+971525174948', 'hanan@wabdesign.net', 'Infiniti', 'FX35',
  '2007', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1061', 'Option: Full Option | Details: Have infotainment',
  'archived', 1, '2025-09-15 08:07:41'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1061'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Nandakumar Parangen', '+971562832030', 'nandukuniyan@yahoo.com', 'Volvo', 'Xc90',
  '2016', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #1062', 'Option: Full Option | Details: 2Lit Full Spec SS',
  'archived', 1, '2025-09-15 10:51:51'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1062'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sherif Ahmed', '+971566440475', 'sherif_m_fathy@hotmail.com', 'Dodge', 'Charger',
  '2010', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1063', 'Option: Full Option | Details: 3.6L SXT Full option',
  'archived', 1, '2025-09-15 11:43:50'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1063'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'ERWIN TAMAYO', '+971563590833', 'erwin011510@yahoo.com', 'Jeep', '2015 Jeep Grand Cherokee',
  '2015', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1064', 'Option: Full Option | Details: V6',
  'archived', 1, '2025-09-15 12:49:32'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1064'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Paiza Solano', '+971566930827', 'azaip801@yahoo.com', 'Ford', 'Ecosport',
  '2015', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1065', 'Option: Basic | Details: 112000 millage',
  'archived', 1, '2025-09-15 13:44:54'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1065'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ahmed Abdullah', '+971582263829', 'fadi.kolours45@gmail.com', 'Nissan', 'Sunny',
  '2013', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1066', 'Option: Mid Option | Details: 1.5L',
  'archived', 1, '2025-09-15 15:27:34'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1066'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Nesrine Ben slama', '+971502465997', 'nesrine.b.slema@gmail.com', 'Dodge', 'Challenger Sxt',
  '2018', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #1067', 'Option: Full Option | Details: Canadian',
  'archived', 1, '2025-09-15 16:48:21'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1067'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Kasem Khobi', '+971503204515', 'kasem.alkhobi@gmail.com', 'Renault', 'Koloes',
  '2017', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1068', 'Option: Basic | Details: 2.5',
  'archived', 1, '2025-09-15 17:36:21'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1068'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Nimda Sherpa', '+971557593755', 'nimda.sherpa1985@yahoo.com', 'Toyota', 'Rush',
  '2023', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #1069', 'Option: Basic | Details: 1.5L , EX',
  'archived', 1, '2025-09-15 20:42:12'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1069'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Danish Mohammed', '+971561943717', 'daniahmilan@gmail.com', 'Lincoln', 'Continental',
  '2017', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1070', 'Option: Basic | Details: 3.7',
  'archived', 1, '2025-09-15 21:18:57'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1070'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mahmoud Awwad', '+971528220229', 'scorpion197711@icloud.com', 'Honda', 'CRV',
  '2015', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1071', 'Option: Mid Option | Details: 2.4L GCC FULL AGENCY MAINTENANCE',
  'archived', 1, '2025-09-16 06:09:54'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1071'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ahmed Adel', '+971509885164', 'eng.ahmed.adel13@gmail.com', 'Peugeot', '508',
  '2017', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1072', 'Option: Full Option | Details: 1.6L',
  'archived', 1, '2025-09-16 06:49:29'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1072'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ala Salameh', '+971555500266', 'alaa3scorp@gmail.com', 'Mercedes-Benz', 'SLK 350 blueefficiency',
  '2012', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1073', 'Option: Full Option | Details: 3.5L',
  'archived', 1, '2025-09-16 08:47:03'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1073'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Bryan Pineda', '+971502576881', 'nayrbretsel@gmail.com', 'Dodge', 'Neon',
  '2017', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1074', 'Option: Mid Option | Details: 1.6l',
  'archived', 1, '2025-09-16 09:53:15'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1074'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Prashant Chaturvedi', '+971523899319', 'prachat@aol.com', 'Mazda', '3',
  '2006', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1075', 'Option: Basic | Details: 1.4L',
  'archived', 1, '2025-09-16 14:08:07'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1075'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Riaz Ahmed', '+971543972957', 'riazahmd444@gmail.com', 'Nissan', 'Altima',
  '2015', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1076', 'Option: Full Option | Details: 2.5 SL',
  'archived', 1, '2025-09-16 14:19:27'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1076'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mahran Ali', '+971545532162', 'mahranalimaqbool@gmail.com', 'Lexus', 'Ls 460',
  '2011', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1077', 'Option: Mid Option | Details: 4.6l',
  'archived', 1, '2025-09-16 14:30:36'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1077'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Farah Assaf', '+971545555104', 'farahassaf82@gmail.com', 'Nissan', 'Armada',
  '2022', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #1078', 'Option: Full Option | Details: 5.6L',
  'archived', 1, '2025-09-16 15:53:01'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1078'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Karan Gupta', '+971502576465', 'karan.gupta74@gmail.com', 'Land Rover', 'Defender 130 P400 SE',
  '2023', '0 - 20,000', 'Dubai', 'WP Valuation Lead #1079', 'Option: Full Option | Details: p400 SE',
  'archived', 1, '2025-09-16 16:23:33'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1079'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'shy ju', '+971528022527', 'shyjuunithil@gmail.com', 'Toyota', 'fortuner',
  '2013', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1080', 'Option: Mid Option | Details: 4.0',
  'archived', 1, '2025-09-16 21:04:13'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1080'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abhilash Kalamthodi', '+971564795816', 'abhilashkalamthodi@gmail.com', 'Kia', 'Optima',
  '2015', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #1081', 'Option: Full Option | Details: EX GDI 2.4L',
  'archived', 1, '2025-09-17 06:56:53'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1081'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'POTHAREDDY PALANCHA', '+971556229956', 'pothareddy01@yahoo.com', 'Mitsubishi', 'PAJERO',
  '2015', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1082', 'Option: Basic | Details: 3.5L',
  'archived', 1, '2025-09-17 08:05:23'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1082'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'sheik dawood abdulrahm', '+971556027362', 'sheikdawood88@yahoo.com', 'Nissan', 'altima',
  '2011', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1083', 'Option: Mid Option | Details: 2.0',
  'archived', 1, '2025-09-17 08:21:45'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1083'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'fareez ahmed', '+971566853628', 'fareezdxb@gmail.com', 'Ford', 'feista',
  '2013', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1085', 'Option: Mid Option | Details: hatchback',
  'archived', 1, '2025-09-17 12:23:26'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1085'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Rizwan Ghafoor', '+971558054867', 'rgnv.trdg@gmail.com', 'Cadillac', 'Cadillac',
  '2021', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1086', 'Option: Full Option | Details: Premium luxury platinum',
  'archived', 1, '2025-09-17 12:47:44'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1086'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'uzair Akbar', '+971552422843', 'ozair.ozil84@gmail.com', 'Honda', 'civic',
  '2006', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1087', 'Option: Mid Option | Details: 1.8L',
  'archived', 1, '2025-09-17 13:08:57'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1087'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sampath Kumar', '+971504588697', 'sampath2008@hotmail.com', 'Mercedes-Benz', 'GLE400 AMG',
  '2016', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1088', 'Option: Mid Option | Details: 3.0L',
  'archived', 1, '2025-09-17 13:25:39'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1088'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Krish Jake', '+971505963254', 'dangeorgeipe@gmail.com', 'Dodge', 'SXT',
  '2016', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1089', 'Option: Basic | Details: 3.6L',
  'archived', 1, '2025-09-17 15:51:23'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1089'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Omar Ahmed', '+971501619343', 'omarsamsam698@gmail.com', 'Mercedes-Benz', 'ML350',
  '2008', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1090', 'Option: Basic | Details: 3.5 liter v6',
  'archived', 1, '2025-09-17 16:29:32'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1090'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Shafique Mohammad', '+971505956181', 'shafique@gmx.com', 'Renault', 'Megane',
  '2015', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #1091', 'Option: Full Option | Details: 1.5',
  'archived', 1, '2025-09-17 16:44:03'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1091'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'X X', '+971552365553', 'red-ish@hotmail.com', 'Lexus', 'RCF',
  '2019', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1092', 'Option: Full Option | Details: 8',
  'archived', 1, '2025-09-17 17:24:08'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1092'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Malek Osama', '+971562200950', 'malekosama20000@gmail.com', 'Jeep', 'Cherokee',
  '2007', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1093', 'Option: Mid Option | Details: 3.7L',
  'archived', 1, '2025-09-17 19:33:17'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1093'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammad Zubaier', '+971501311245', 'zub3ir@gmail.com', 'Kia', 'Optima',
  '2012', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1095', 'Option: Full Option | Details: 2.4ltr',
  'archived', 1, '2025-09-17 20:19:12'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1095'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Krishan Kant', '+971521990693', '1200kumar@gmail.com', 'Geely', 'EMGRAND X7 SPORTS',
  '2017', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1096', 'Option: Mid Option | Details: 2.4 CVVT',
  'archived', 1, '2025-09-18 04:50:24'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1096'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Alniyas Hussain', '+971525232654', 'nivasbud@gmail.com', 'Dodge', 'challenger',
  '2015', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1097', 'Option: Mid Option | Details: 3.6l',
  'archived', 1, '2025-09-18 04:50:43'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1097'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'SDFD SDFSD', '+971545854522', 'fsadfsa@gmail.com', 'Nissan', '2015',
  '2016', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #1098', 'Option: Full Option | Details: 1.6',
  'archived', 1, '2025-09-18 06:02:18'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1098'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Joude Al Sharif', '+971525164282', 'alsharifjoude@gmail.com', 'Mazda', 'Cx-5',
  '2022', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #1099', 'Option: Mid Option | Details: 2.5L',
  'archived', 1, '2025-09-18 11:17:26'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1099'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'bong cabuhat', '+971507919214', 'ermercabuhat@yahoo.com', 'Changan', 'CS75',
  '2018', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1100', 'Option: Basic | Details: 1.8',
  'archived', 1, '2025-09-18 12:04:57'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1100'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Rasheed Azhar', '+971543009705', 'rahimiit44@gmail.com', 'Nissan', '2008',
  '2008', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1101', 'Option: Full Option | Details: 2.5',
  'archived', 1, '2025-09-18 14:50:43'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1101'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Dave Tripp', '+971556479678', 'mr_tripp_2000@yahoo.com', 'Infiniti', 'G37',
  '2011', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1102', 'Option: Full Option | Details: 3.5L, convertible',
  'archived', 1, '2025-09-18 15:05:36'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1102'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Rais Meer', '+971555120010', 'moonkhan302@gmail.com', 'Hyundai', '2025',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #1103', 'Option: Full Option | Details: 1',
  'archived', 1, '2025-09-18 17:14:59'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1103'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Rahul Vijayan', '+971566017173', 'rahulkovilil@gmail.com', 'Ford', 'Ford Escape XLT v6',
  '2012', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1104', 'Option: Full Option | Details: 3.0 L, AWD',
  'archived', 1, '2025-09-18 20:14:07'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1104'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Minu Chacko', '+971563912643', 'minu.hilton@gmail.com', 'Changan', 'CS95',
  '2022', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #1105', 'Option: Full Option | Details: 2.0L 4X4 Royal',
  'archived', 1, '2025-09-19 00:43:57'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1105'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Joseph Smith', '+971555071917', 'josephcsmith@live.com', 'Jaguar', 'XE sport',
  '2016', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1106', 'Option: Full Option | Details: 2.0L',
  'archived', 1, '2025-09-19 03:19:09'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1106'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Syed Ahmef', '+971506315831', 'arsh1226@yahoo.com', 'Hyundai', 'Accent',
  '2013', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1107', 'Option: Basic | Details: 3',
  'archived', 1, '2025-09-19 04:57:35'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1107'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'shahzad zubair', '+971558455924', 'sheryzubair@gmail.com', 'Ford', 'explorer',
  '2014', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1108', 'Option: Full Option | Details: 3.5',
  'archived', 1, '2025-09-19 05:18:06'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1108'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Afsal Mohammed', '+971562453231', 'afsal3231@yahoo.com', 'Infiniti', 'QX80',
  '2016', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1109', 'Option: Full Option | Details: 5.6L',
  'archived', 1, '2025-09-19 05:51:13'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1109'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Bashrulla Durani', '+971563867800', 'ksalmandd@gmail.com', 'Kia', 'Sorento',
  '2020', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1110', 'Option: Mid Option | Details: 2.4L 4 cylinder 7 seat',
  'archived', 1, '2025-09-19 07:41:51'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1110'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Christina Hutchinson', '+971553050713', 'hutchine@msn.com', 'Hummer', 'H3',
  '2006', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1111', 'Option: Mid Option | Details: 3.5L, Mid Range, Fair Condition',
  'archived', 1, '2025-09-19 07:52:53'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1111'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Indrajith S', '+971505954689', 'indru007@gmail.com', 'Ford', 'Mustang',
  '2020', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1112', 'Option: Mid Option | Details: 2020 Ford Mustang EcoBoost with the 2.3L engine | 90,000km | Sporty coupe | High Performance Package with Active Exhaust |330 horsepower 350 lb-ft of torque | 10-speed automatic transmission | Performance upgrades unique grille, hood vents, and a rear spoiler | Rear-wheel drive | High Performance Package: Includes upgraded brakes, suspension, aerodynamic elements, and a unique appearance. Safety: Equipped with stability control, traction control, and rear view camera',
  'archived', 1, '2025-09-19 08:45:53'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1112'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'zemin salim', '+971507054026', 'zeminsalim@gmail.com', 'Toyota', 'Yaris',
  '2015', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #1113', 'Option: Mid Option | Details: Yaris 2015 GCC',
  'archived', 1, '2025-09-19 08:50:56'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1113'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Noor Mohammad Altiti', '+971545533102', 'yazeedwt88@gmail.com', 'BMW', '318-ci',
  '2004', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1114', 'Option: Full Option | Details: 2l',
  'archived', 1, '2025-09-19 09:55:19'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1114'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Tuayyeb Hussain', '+971508984697', 'tuayyeb.hussain10@gmail.com', 'Mazda', 'Cx9',
  '2014', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1115', 'Option: Mid Option | Details: V6 GT AWD',
  'archived', 1, '2025-09-19 11:36:43'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1115'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sidney Fernandes', '+971566708813', 'chefsidney@gmail.com', 'Infiniti', 'Qx70',
  '2015', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1116', 'Option: Full Option | Details: 3.7',
  'archived', 1, '2025-09-19 11:59:31'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1116'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Jobin Paul', '+971527758935', 'jobinpaul9@gmail.com', 'Peugeot', '2oo8',
  '2015', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #1117', 'Option: Full Option | Details: Good condition .no accident',
  'archived', 1, '2025-09-20 02:41:55'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1117'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Harish Boopathy', '+971505106108', 'harishboopathy8@gmail.com', 'Jeep', 'Compass',
  '2018', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1118', 'Option: Mid Option | Details: 2.4L',
  'archived', 1, '2025-09-20 02:50:22'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1118'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Saeed Hasan', '+971582248023', 'saeedhasan19@hotmail.com', 'Porsche', 'Cayman',
  '2016', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1119', 'Option: Full Option | Details: 2.7L',
  'archived', 1, '2025-09-20 04:49:46'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1119'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'gerard xavier', '+971586325185', 'jwaits73@yahoo.com', 'Chevrolet', 'cruize',
  '2012', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1120', 'Option: Mid Option | Details: 3.0',
  'archived', 1, '2025-09-20 05:06:17'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1120'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Wael Zaatari', '+971502946160', 'waelztt@hotmail.com', 'Renault', 'Symbol',
  '2017', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1121', 'Option: Mid Option | Details: 1.6L sedan',
  'archived', 1, '2025-09-20 05:09:37'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1121'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohamed Shafeeq', '+971545994470', 'mohammedshafeeq786@gmail.com', 'Ford', 'Fiesta',
  '2015', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1122', 'Option: Mid Option | Details: 1.6 L',
  'archived', 1, '2025-09-20 05:49:59'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1122'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Yasir Idrees', '+971506817883', 'yasir_idrees@outlook.com', 'Infiniti', 'Q50',
  '2023', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #1123', 'Option: Full Option | Details: 3.0 v6',
  'archived', 1, '2025-09-20 07:30:44'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1123'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Duminda Udaya', '+971505504278', 'chefudayakumara@gmail.com', 'Honda', 'Accord',
  '2008', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1125', 'Option: Mid Option | Details: 2.4L',
  'archived', 1, '2025-09-20 09:01:03'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1125'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mahbooba Hussain', '+971508676717', 'mahbooba.h@adcb.com', 'Nissan', 'Patrol',
  '2016', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1126', 'Option: Mid Option | Details: Nissan patrol with Nemo kit added',
  'archived', 1, '2025-09-20 09:21:32'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1126'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Bashar Al Aridi', '+971563626100', 'bashararidi@gmail.com', 'Geely', 'Monjaro',
  '2024', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #1127', 'Option: Full Option | Details: GF full option',
  'archived', 1, '2025-09-20 11:00:42'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1127'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sunil K', '+971504436931', 'sunil7nair@gmail.com', 'Toyota', 'Rav4',
  '2015', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1129', 'Option: Full Option | Details: 2.5 L VXR',
  'archived', 1, '2025-09-20 13:58:54'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1129'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'YASIN MIAH', '+971566138313', 'yaseen50212@gmail.com', 'Toyota', '2013 Toyota Model',
  '2013', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1131', 'Option: Mid Option | Details: 4',
  'archived', 1, '2025-09-20 15:38:12'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1131'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abd Al', '+971521369745', 'aa@gma.com', 'Kia', 'Optima',
  '2019', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1132', 'Option: Mid Option | Details: 2.4k',
  'archived', 1, '2025-09-20 16:18:52'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1132'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Steve Gyan', '+971588104477', 'stevegyancih@gmail.com', 'Land Rover', 'Velar',
  '2019', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #1133', 'Option: Full Option | Details: 2.0',
  'archived', 1, '2025-09-20 16:25:16'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1133'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ahmed Al sabri', '+971589893031', 'fahad808.fk@gmail.com', 'Mercedes-Benz', 'G63',
  '2013', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #1136', 'Option: Full Option | Details: 6',
  'archived', 1, '2025-09-20 20:30:27'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1136'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'mohamed alghawi', '+971553939505', 'mohd.alghawi@gmail.com', 'BMW', 'X6',
  '2014', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1137', 'Option: Full Option | Details: 5.0 executive',
  'archived', 1, '2025-09-20 20:42:29'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1137'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Farooq Ahmad', '+971568599809', 'hafizahmad3891@gmail.com', 'Honda', 'Accord',
  '2008', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #1138', 'Option: Mid Option | Details: 2',
  'archived', 1, '2025-09-20 21:44:58'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1138'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Tariq Rizvi', '+971509345736', 'mtariq.rizvi7@gmail.com', 'Infiniti', 'QX70',
  '2015', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1141', 'Option: Mid Option | Details: 3.7L',
  'archived', 1, '2025-09-21 05:41:20'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1141'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sachin Komre', '+971508091778', 'skomre@gmail.com', 'Suzuki', 'Swift glx',
  '2023', '0 - 20,000', 'Dubai', 'WP Valuation Lead #1142', 'Option: Full Option | Details: 1.2 l',
  'archived', 1, '2025-09-21 08:56:55'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1142'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Saad Khan', '+971504092269', 'saadkhan.afreedi@gmail.com', 'Lexus', 'Gx 460',
  '2023', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #1143', 'Option: Mid Option | Details: 4.6L',
  'archived', 1, '2025-09-21 09:11:57'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1143'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Lazar Lesnjak', '+971522908844', 'lazarlesnjak8@gmail.com', 'Audi', 'q5',
  '2019', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #1144', 'Option: Basic | Details: 2.0',
  'archived', 1, '2025-09-21 09:42:02'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1144'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Eman Taha', '+971507570599', 'eman.mohamed21@icloud.com', 'Chevrolet', 'Groove',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #1145', 'Option: Full Option | Details: Premium',
  'archived', 1, '2025-09-21 09:52:41'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1145'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'RAJESH RAVINDRAN', '+971504204837', 'rajeshmakkattil@gmail.com', 'Nissan', 'pathfinder',
  '2014', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1146', 'Option: Full Option | Details: full option SV',
  'archived', 1, '2025-09-21 10:49:24'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1146'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Khalid Pookkayil', '+971508639883', 'kldpkyl38@gmail.com', 'Toyota', 'FJ cruiser',
  '2013', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1147', 'Option: Mid Option | Details: Good',
  'archived', 1, '2025-09-21 10:56:13'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1147'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Willy Naseer', '+971585337666', 'willynaseer@gmail.com', 'Subaru', 'xv',
  '2012', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1149', 'Option: Full Option | Details: 2.0',
  'archived', 1, '2025-09-21 12:18:09'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1149'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'ahmad obeid', '+971559172716', 'ahmadobeid89@outlook.com', 'Nissan', 'rogue',
  '2017', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1150', 'Option: Full Option | Details: 2.5',
  'archived', 1, '2025-09-21 12:20:44'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1150'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'nufail kandoth', '+971545800128', 'nufail.kandoth@gmail.com', 'Nissan', 'sunny',
  '2009', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #1151', 'Option: Mid Option | Details: 3.0',
  'archived', 1, '2025-09-21 12:46:50'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1151'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Varghese Dominic', '+971561701558', 'varghesewsg@gmail.com', 'GMC', 'Terrain',
  '2015', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1152', 'Option: Full Option | Details: 3.6l full opts',
  'archived', 1, '2025-09-21 14:20:02'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1152'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abdullah Arif', '+971501173849', 'arif.abdullah772@gmail.com', 'Lexus', 'IS 500',
  '2022', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #1153', 'Option: Full Option | Details: 4.6L V8',
  'archived', 1, '2025-09-21 15:13:01'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1153'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Nieto Algarme', '+971564545561', 'psyprez2823@yahoo.com', 'Mitsubishi', 'Lancer EX',
  '2016', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1154', 'Option: Mid Option | Details: 2.0',
  'archived', 1, '2025-09-21 16:20:18'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1154'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Saqer juma', '+971543575727', 'saqerjuma_33@icloud.com', 'Ram', 'Limited',
  '2020', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1155', 'Option: Full Option | Details: dodge ram limited full option gcc no accident no paint agency service untill 70k the car mileage now is 95k in immaculate condition',
  'archived', 1, '2025-09-21 16:25:59'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1155'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ryan Kyffin', '+971585075699', 'ryankyffin10@live.com', 'Geely', 'Coolray',
  '2024', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #1156', 'Option: Full Option | Details: GF+',
  'archived', 1, '2025-09-21 17:08:17'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1156'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Showkat Ganaie', '+971549916399', 'rehabprofessional4swsend@gmail.com', 'Hyundai', 'Sonata',
  '2016', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1157', 'Option: Full Option | Details: 2016 Hyundai Sonata 2.4 (American specs), currently in Dubai and registered in Ras Al Khaimah. The car has 215,000 km, is accident-free, and in excellent condition—no maintenance needed, just drive. I am the first owner in the UAE, all four tires are brand new, and the license is valid until 27 February 2026. Selling only because I’m upgrading.',
  'archived', 1, '2025-09-21 17:38:58'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1157'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'vrushabh chotalia', '+971526910082', 'vrushabh.c@hotmail.com', 'Ford', 'focus',
  '2017', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1158', 'Option: Mid Option | Details: 1.5',
  'archived', 1, '2025-09-21 20:09:00'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1158'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Kwame Twum', '+971527938956', 'kwamejob2021@gmail.com', 'Peugeot', 'Partner',
  '2016', '0 - 20,000', 'Dubai', 'WP Valuation Lead #1159', 'Option: Full Option | Details: 1.8lt',
  'archived', 1, '2025-09-21 21:57:48'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1159'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Tammy Abraham', '+971558863776', 'tammyabraham99@icloud.com', 'Audi', 'Rs q8',
  '2021', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #1161', 'Option: Full Option | Details: 4',
  'archived', 1, '2025-09-22 03:46:26'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1161'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'muhammad shoaib', '+971545180299', 'shoaibjadoon@gmail.com', 'Chevrolet', 'tahoe',
  '2015', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1162', 'Option: Full Option | Details: 5.3L LTZ',
  'archived', 1, '2025-09-22 05:42:36'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1162'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'ARAVIND R', '+971567647324', 'aravindimpact@gmail.com', 'Nissan', 'Maxima',
  '2014', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1163', 'Option: Mid Option | Details: Nissan Maxima SV – 2014 (GCC Specs) Clean and well-maintained, in excellent running condition. ✅ No mechanical issues ✅ 4 brand new tyres ✅ 1-year valid Mulkhiya Model: 2014 – SV Version (GCC Specs) Perfect for a smooth and comfortable drive.',
  'archived', 1, '2025-09-22 05:46:08'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1163'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'sharif shon', '+971505445346', 'warehousespi02@gmail.com', 'Honda', 'accord',
  '2008', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1164', 'Option: Full Option | Details: 2.4',
  'archived', 1, '2025-09-22 05:48:49'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1164'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammed Sherif', '+971552504595', 'sherif.mohammed08@gmail.com', 'Jaguar', 'XF',
  '2013', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1165', 'Option: Full Option | Details: 2.0L V4',
  'archived', 1, '2025-09-22 05:55:07'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1165'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Lyn Meriell Tolosa', '+971527533261', 'lynmeriell.tolosa@gmail.com', 'Hyundai', 'elantra',
  '2018', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1166', 'Option: Mid Option | Details: 2.0L',
  'archived', 1, '2025-09-22 06:13:44'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1166'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Denis Nikolaev', '+971585955935', 'dnicolaev92@gmail.com', 'Dodge', 'Challenger',
  '2021', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #1167', 'Option: Mid Option | Details: 3.6 V6',
  'archived', 1, '2025-09-22 08:32:48'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1167'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'sagar khairwal', '+971565094761', 'hr@iwwdxb.com', 'Toyota', 'sequoia',
  '2012', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #1168', 'Option: Full Option | Details: 270000kms',
  'archived', 1, '2025-09-22 09:23:05'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1168'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ameer Hamza', '+971501051950', 'ameerhamza32@hotmail.com', 'Nissan', '2013',
  '2013', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #1169', 'Option: Basic | Details: Nissan sentra 2013 drive 260000km',
  'archived', 1, '2025-09-22 09:27:40'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1169'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Khaled Esmat', '+971558841067', 'khaledesmat@hotmail.com', 'Mercedes-Benz', 'C 200',
  '2016', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #1170', 'Option: Mid Option | Details: 2.0L',
  'archived', 1, '2025-09-22 09:36:42'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1170'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Muhammad Saad', '+971545060089', 'saadrokz5@gmail.com', 'Kia', 'sportage x line 2.5',
  '2024', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #1172', 'Option: Full Option | Details: Kia Sportge X-Line 2024 AWD ( All Wheel Drive) 13,000 miles only American specs 2.5L 4 cylinder Full option Panoramic sunroof Cruise control Prefect AC working 19" Alloy rims LED headlights ,DRLs and Tail lights Dual zone automatic climate control 12.3" Touchscreen Display Smart Key Entry Blind Spot Collision Avoidance Lane keeping Assistant Rear parking sensor Luxury SUV Family Car Smells Like Brand New ( RECENTLY OIL AND FILTER CHANGED ) AVAILABLE FOR EXPORT AND LOCAL USE DEMAND : 72.000 AED ( SLIGHTLY NEGOTIABLE UPON VIEWING ONLY ) Contact : +971 54 506 0089',
  'archived', 1, '2025-09-22 09:39:04'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1172'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'syed waqas haider', '+971565890462', 'syedwaqas19900@gmail.com', 'Infiniti', 'fx35',
  '2006', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #1173', 'Option: Full Option | Details: 3.5l',
  'archived', 1, '2025-09-22 09:50:17'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1173'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'ARSALAAN MANDLIK', '+971569044911', 'arsalaanm99@gmail.com', 'Renault', 'symbol',
  '2017', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1174', 'Option: Basic | Details: 1.6L',
  'archived', 1, '2025-09-22 10:25:40'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1174'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammed Shameer', '+971504976625', 'shameershami1280@gmail.com', 'Hyundai', 'Sonata',
  '2011', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1175', 'Option: Basic | Details: 2.0',
  'archived', 1, '2025-09-22 11:14:45'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1175'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Muhammad Ashraf Abbasi', '+971509977207', 'ashraf.abbasi@msn.com', 'Ford', 'Explorer',
  '2015', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1177', 'Option: Mid Option | Details: 3.5L',
  'archived', 1, '2025-09-22 21:17:11'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1177'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Firouzeh D', '+971555096906', 'firouzehdoozandeh90@gmail.com', 'Ford', 'Focus',
  '2017', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1178', 'Option: Basic | Details: 140,000 km-gcc-no accident',
  'archived', 1, '2025-09-22 22:17:21'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1178'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Daryl Mallare', '+971501980426', 'mallaredaryl@gmail.com', 'Kia', 'Pegas',
  '2024', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #1180', 'Option: Full Option | Details: 1.4L',
  'archived', 1, '2025-09-23 03:15:10'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1180'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Wael Ezzeldine', '+971544493339', 'ezzeddine.wael@yahoo.com', 'Mercedes-Benz', 'ML 350',
  '2008', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1181', 'Option: Mid Option | Details: Well maintained and clean engine',
  'archived', 1, '2025-09-23 04:10:26'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1181'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Keswin S', '+971503453744', 'keswins@icloud.com', 'Mercedes-Benz', 'GLC 250',
  '2019', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #1182', 'Option: Full Option | Details: 2.0',
  'archived', 1, '2025-09-23 04:44:41'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1182'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'ANITA NATH', '+971568274211', 'kaur.anita1699@gmail.com', 'Lexus', 'LS 430',
  '2001', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1183', 'Option: Full Option | Details: 4.0L',
  'archived', 1, '2025-09-23 05:44:23'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1183'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Dinesh P', '+971505519384', 'dpai99@gmail.com', 'BMW', 'IX 40',
  '2023', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1184', 'Option: Full Option | Details: EV',
  'archived', 1, '2025-09-23 06:53:55'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1184'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sai C', '+971569848248', 'saichakri123@gmail.com', 'Chevrolet', 'Captiva',
  '2023', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1185', 'Option: Full Option | Details: 1.5 Turbo, Premier',
  'archived', 1, '2025-09-23 07:40:41'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1185'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Nadia Nazier', '+971501343227', 'nadia.nazier@gmail.com', 'Mercedes-Benz', 'CLA250',
  '2017', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1186', 'Option: Mid Option | Details: 4Matic',
  'archived', 1, '2025-09-23 09:14:59'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1186'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ajnas Rahman', '+971505142447', 'ajinasrahman@gmail.com', 'Mitsubishi', 'Mits',
  '2017', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1187', 'Option: Mid Option | Details: 1.3 L',
  'archived', 1, '2025-09-23 09:55:53'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1187'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Arsen Khassiev', '+971555755184', 'arsen.khassiev@gmail.com', 'Mercedes-Benz', 'E200',
  '2020', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #1188', 'Option: Full Option | Details: 2.0',
  'archived', 1, '2025-09-23 10:09:42'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1188'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'J J', '+971555555555', 'hj@gmail.com', 'Cadillac', 'Le',
  '2024', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #1189', 'Option: Mid Option | Details: 3.0',
  'archived', 1, '2025-09-23 10:12:17'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1189'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abdul Zahur', '+971545760062', 'farooqsiddiqui1972@gmail.com', 'Jaguar', 'E pace',
  '2019', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1190', 'Option: Full Option | Details: 250',
  'archived', 1, '2025-09-23 11:08:16'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1190'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Asif Hussain', '+971543325445', 'azifhussain123@gmail.com', 'Dodge', 'Challenger',
  '2022', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1191', 'Option: Mid Option | Details: 3.6L',
  'archived', 1, '2025-09-23 11:46:13'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1191'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Denson Oracion', '+971505442652', 'miketorralba080@gmail.com', 'Kia', 'Carnival',
  '2019', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #1193', 'Option: Basic | Details: V6 3.5',
  'archived', 1, '2025-09-23 12:24:48'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1193'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Alvin Vargheese', '+971522712226', 'alvinbinov@gmail.com', 'Tesla', 'Model 3',
  '2023', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1194', 'Option: Full Option | Details: Standard plus Rear wheel drive',
  'archived', 1, '2025-09-23 16:02:15'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1194'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sa A', '+971507514633', 'saharasghar1995@outlook.com', 'Mercedes-Benz', 'Glc 43 amg',
  '2017', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1195', 'Option: Full Option | Details: 4.l',
  'archived', 1, '2025-09-23 17:11:32'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1195'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Erik De Los Santos', '+971588698815', 'jonerikdelo@gmail.com', 'Land Rover', 'Lr4',
  '2010', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1196', 'Option: Full Option | Details: 4.0 v6',
  'archived', 1, '2025-09-23 17:39:34'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1196'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Andy S', '+971547231139', 'krishnan.ananth@outlook.com', 'Jeep', 'Rubicon',
  '2021', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #1197', 'Option: Full Option | Details: 3.6 ltr V6',
  'archived', 1, '2025-09-23 17:40:22'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1197'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Rao Ehtasham', '+971566044093', 'raoehtasham@gmail.com', 'Suzuki', 'Baleno',
  '2020', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1200', 'Option: Full Option | Details: 1.4',
  'archived', 1, '2025-09-23 20:13:51'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1200'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Amzath Khan', '+971505602479', 'amzathk@gmail.com', 'Toyota', 'Corolla',
  '2013', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1201', 'Option: Full Option | Details: 1.8L',
  'archived', 1, '2025-09-23 20:37:17'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1201'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Meer Abbas', '+971503839760', 'irfanabbas9@gmail.com', 'JAC', 'J5',
  '2015', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #1202', 'Option: Basic | Details: 1.8L',
  'archived', 1, '2025-09-23 21:16:05'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1202'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Tamer Issa', '+971555527801', 'tamerissapt@gmsil.com', 'Suzuki', 'Gls',
  '2023', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #1203', 'Option: Full Option | Details: Grand vitara 2023 fine 34000km .full service history and under warranty',
  'archived', 1, '2025-09-23 21:59:00'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1203'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'MOHAMED MED', '+971505697956', 'mashriky@hotmail.com', 'Renault', 'koleos',
  '2024', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #1207', 'Option: Full Option | Details: LE',
  'archived', 1, '2025-09-24 03:19:38'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1207'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Tt Tt', '+971556328415', 'tt@tr.cc', 'Geely', 'Coolray',
  '2024', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #1208', 'Option: Basic | Details: GL',
  'archived', 1, '2025-09-24 04:44:16'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1208'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Harish Boopathy', '+971505106108', 'harishboopathy8@gmail.com', 'Jeep', 'Trailer-hawk',
  '2018', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1209', 'Option: Mid Option | Details: 2.4L 4*4 sport',
  'archived', 1, '2025-09-24 07:44:14'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1209'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'adnan Adnan', '+971506730109', 'adnan.mukhtar@hotmail.com', 'Mazda', '2',
  '2013', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1210', 'Option: Basic | Details: 1.6',
  'archived', 1, '2025-09-24 07:47:09'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1210'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'BILQIS QARI', '+971506547373', 'bilqisqari@gmail.com', 'Toyota', 'CH-R',
  '2023', '0 - 20,000', 'Dubai', 'WP Valuation Lead #1211', 'Option: Mid Option | Details: 1500 - 1999 cc, HYBRID, 5 SEATER, FULLY AUTOMATIC',
  'archived', 1, '2025-09-24 07:47:55'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1211'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'MUBASHIR MOHAMMED', '+971556062224', 'mubashir44@gmail.com', 'Audi', 'A8L',
  '2020', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1212', 'Option: Mid Option | Details: 3.1',
  'archived', 1, '2025-09-24 07:57:17'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1212'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Feras Nassir', '+971566660083', 'feras_hariri@hotmail.com', 'Nissan', 'Super safari',
  '2017', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1213', 'Option: Full Option | Details: 4.8',
  'archived', 1, '2025-09-24 08:28:18'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1213'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohamed Fahad Dasthakeer Alim', '+971564020146', 'fahadmohamed2003@gmail.com', 'MG', 'RX8 Black Edition',
  '2023', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #1214', 'Option: Full Option | Details: 2.0 L',
  'archived', 1, '2025-09-24 09:06:43'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1214'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Jumaa Alfalahi', '+971506119402', 'alfalahi888@gmail.com', 'Nissan', 'Patrol',
  '2022', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #1215', 'Option: Full Option | Details: No',
  'archived', 1, '2025-09-24 09:14:57'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1215'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ahmad jawad Khawasi', '+971547576262', 'khawasi1997@gmail.com', 'Honda', 'Sonata',
  '2021', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1216', 'Option: Mid Option | Details: 2.5l',
  'archived', 1, '2025-09-24 09:21:30'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1216'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Haider Hasnain', '+971503066794', 'syedhnh@gmail.com', 'Jeep', 'Wrangler',
  '2023', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #1217', 'Option: Mid Option | Details: Sahara Unlimited',
  'archived', 1, '2025-09-24 09:24:06'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1217'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ghilu John', '+971561468099', 'ghilugjohn@gmail.com', 'Nissan', 'Sunny',
  '2017', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1218', 'Option: Mid Option | Details: 1.5',
  'archived', 1, '2025-09-24 10:05:49'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1218'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Shaik riyaz Ahamad', '+971586300170', 'riyaz67mj23@gmail.com', 'Nissan', 'Altima coupe',
  '2010', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1219', 'Option: Full Option | Details: 2.5L, with bose sound system, sunroof, rear camera etc',
  'archived', 1, '2025-09-24 10:07:48'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1219'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'VISH NARAIN', '+971559203148', 'vishwarupe@gmail.com', 'Tesla', 'Y',
  '2022', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1222', 'Option: Full Option | Details: Extended range',
  'archived', 1, '2025-09-24 11:59:25'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1222'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Anandh Kandaswamy', '+971561732080', 'anandh23@gmail.com', 'Chevrolet', 'captiva',
  '2014', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #1223', 'Option: Mid Option | Details: 1.75',
  'archived', 1, '2025-09-24 11:59:33'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1223'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ajmal Vi', '+971523411416', 'ajmalvk777@gmail.com', 'Lexus', 'Ls430',
  '2001', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1224', 'Option: Full Option | Details: 4.3',
  'archived', 1, '2025-09-24 12:46:02'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1224'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Aditya Pancasakto', '+971527941894', 'aditya.pancasakti@gmail.com', 'Ford', 'Explorer XLT',
  '2017', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1225', 'Option: Mid Option | Details: XLT',
  'archived', 1, '2025-09-24 13:58:38'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1225'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'nitesh jangir', '+971504794824', 'niteshjangir38@gmail.com', 'Renault', 'Koleos',
  '2020', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1228', 'Option: Mid Option | Details: 2.5',
  'archived', 1, '2025-09-24 20:10:49'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1228'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mahmoud Aly', '+971527322515', 'alsadrahhoney@gmail.com', 'Changan', 'Alsvin',
  '2020', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #1229', 'Option: Basic | Details: 1.5L',
  'archived', 1, '2025-09-24 22:01:01'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1229'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abu Baker Abdalla', '+971551008118', 'bakerhassan77@gmail.com', 'Ford', 'Ecosport',
  '2015', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1230', 'Option: Mid Option | Details: Average condition',
  'archived', 1, '2025-09-25 02:09:08'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1230'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'SHAMSUL ONN', '+971563080395', 'shamsul.bahrin@yahoo.com.sg', 'Porsche', 'Cayman',
  '2017', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1231', 'Option: Full Option | Details: 2.0L turbo',
  'archived', 1, '2025-09-25 03:44:18'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1231'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abdul Wahab', '+971507486832', 'svwahab@hotmail.com', 'Ford', 'Escspe',
  '2016', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1232', 'Option: Mid Option | Details: Escape',
  'archived', 1, '2025-09-25 04:37:58'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1232'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'William N', '+971556069152', 'ams.wile2@gmail.com', 'Toyota', 'yaris',
  '2009', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1233', 'Option: Basic | Details: hatchback 1.3L',
  'archived', 1, '2025-09-25 04:47:11'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1233'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ketan Jain', '+971525348996', 'ketanjain90@gmail.com', 'Nissan', 'Altima',
  '2010', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1234', 'Option: Full Option | Details: 2.5 SL',
  'archived', 1, '2025-09-25 05:39:27'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1234'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abel Shajan', '+971554330898', 'abelshajan@gmail.com', 'Jeep', 'Grand Cherokee',
  '2015', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1235', 'Option: Full Option | Details: Limited 3.6L V6',
  'archived', 1, '2025-09-25 07:10:14'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1235'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Tesfay Afeworki', '+971561527239', 'santosafeworki@gmail.com', 'Nissan', 'Qashiqai',
  '2008', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #1236', 'Option: Mid Option | Details: 2.0',
  'archived', 1, '2025-09-25 07:41:57'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1236'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'JALEEL SHAIK', '+971557932787', 'jaleelmech008@gmail.com', 'Volkswagen', 'touareg',
  '2015', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1237', 'Option: Full Option | Details: 3.6 liters V6 engine , sports line , 4 wheel drive , off road drive. have 7 services package',
  'archived', 1, '2025-09-25 07:49:21'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1237'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ahmad Tawam', '+971561016449', 'a_tawam23@hotmail.com', 'BMW', '440i',
  '2017', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1238', 'Option: Full Option | Details: 2017 BMW 440i 145,000 KM GCC Spec Full Service History Full Carbon Fiber Kit Fully Modded Stage 2 Fully Tuned @ Car Code Performance Dubai Dyno Test 550 HP',
  'archived', 1, '2025-09-25 07:53:12'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1238'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'mohamed fahath', '+971506580581', 'pcishj@papchase.com', 'Mercedes-Benz', 'c 200',
  '2019', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1239', 'Option: Basic | Details: good conditon',
  'archived', 1, '2025-09-25 07:56:29'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1239'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammed Munawar', '+971553139753', 'mavaericl.investment2706@gmail.com', 'Toyota', 'Land Curiser',
  '2020', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1240', 'Option: Full Option | Details: 3.0',
  'archived', 1, '2025-09-25 08:18:58'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1240'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ahsan Ahmed', '+971551361254', 'aaalor546@gmail.com', 'Nissan', 'Kicks',
  '2020', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #1241', 'Option: Full Option | Details: 1.6L',
  'archived', 1, '2025-09-25 08:43:06'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1241'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Fahim Shafi', '+971569117612', 'fahimshafi7@gmail.com', 'Tesla', 'Tesla Model S',
  '2023', '0 - 20,000', 'Dubai', 'WP Valuation Lead #1243', 'Option: Full Option | Details: Long Range',
  'archived', 1, '2025-09-25 09:16:14'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1243'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Joseph Christy', '+971528611504', 'josephchristy6947@gmail.com', 'Mitsubishi', 'Lancer',
  '2015', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #1244', 'Option: Basic | Details: 2.0',
  'archived', 1, '2025-09-25 10:34:03'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1244'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Muhammad Usman Ali Akbar', '+971506350466', 'chefmanibaba@gmail.com', 'Chevrolet', 'Camaro',
  '2013', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1246', 'Option: Mid Option | Details: V6',
  'archived', 1, '2025-09-25 15:25:52'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1246'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Marc Radley', '+971552001535', 'm-radley@hotmail.com', 'Ford', 'F150 Raptor',
  '2017', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1247', 'Option: Full Option | Details: GCC full option and full service history',
  'archived', 1, '2025-09-25 15:39:28'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1247'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'V N', '+971563740938', 'vnenwani@gmail.com', 'Audi', 'Sq8',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #1249', 'Option: Full Option | Details: 4.0',
  'archived', 1, '2025-09-25 22:38:28'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1249'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Amjjad Khan', '+971506948167', 'amjadkh@gmail.com', 'Nissan', 'Versa SV',
  '2021', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1250', 'Option: Mid Option | Details: 1.6',
  'archived', 1, '2025-09-26 03:51:03'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1250'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Basel Gazioglu', '+971504442837', 'baseloghli@gmail.com', 'Porsche', '718 Cayman GTS',
  '2019', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #1251', 'Option: Full Option | Details: 390 hp',
  'archived', 1, '2025-09-26 04:31:33'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1251'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'RAJA THANGANADAR', '+971557676533', 'rajabrf@gmail.com', 'Toyota', 'yaris',
  '2008', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #1253', 'Option: Basic | Details: 1.5',
  'archived', 1, '2025-09-26 04:56:27'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1253'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Omar Hachwi', '+971564845609', 'omarhachwe@gmail.com', 'Chevrolet', 'Rs',
  '2016', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1254', 'Option: Full Option | Details: 3.6L',
  'archived', 1, '2025-09-26 05:20:02'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1254'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'sandesh kudav', '+971502729622', 'kudavstudio@gmail.com', 'Chevrolet', 'aveo',
  '2018', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1255', 'Option: Mid Option | Details: 1.6l',
  'archived', 1, '2025-09-26 05:39:38'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1255'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ahmed Hamdy', '+971501701921', 'hammdi.hadia@gmail.com', 'Toyota', 'Corolla',
  '2015', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1256', 'Option: Mid Option | Details: 1.6 SE',
  'archived', 1, '2025-09-26 06:07:48'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1256'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'mehdi harizi', '+971509418888', 'mehdiharizi@yahoo.com', 'Toyota', 'Yaris',
  '2015', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1257', 'Option: Mid Option | Details: Hatchback 1.5 liter',
  'archived', 1, '2025-09-26 06:29:37'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1257'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Lawrence Sevilla', '+971526084988', 'claudiuslawrence@gmail.com', 'Ford', 'Explorer ST',
  '2021', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1258', 'Option: Full Option | Details: 3.0L Bi Turbo',
  'archived', 1, '2025-09-26 07:11:38'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1258'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Harish Boopathy', '+971505106108', 'harish.boopathy@yahoo.com', 'Jeep', 'Compass',
  '2018', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1259', 'Option: Mid Option | Details: 2.4 L',
  'archived', 1, '2025-09-26 09:39:05'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1259'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abid Ullah', '+971582319925', 'cr7abidullah@gmail.com', 'Toyota', 'Land Cruiser VXR',
  '2018', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #1260', 'Option: Full Option | Details: V8 VXR full new with all the accessories from Toyota',
  'archived', 1, '2025-09-26 10:15:14'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1260'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ghufran Kaiser', '+971521252436', 'bghufran5@gmail.com', 'Volkswagen', 'R32 Golf V6 3.2 litre',
  '2009', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1261', 'Option: Full Option | Details: ecu error with the car 3.2 litre v6 engine all parts available',
  'archived', 1, '2025-09-26 10:33:42'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1261'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Taym Wali', '+971585932655', 'taymwali2013@gmail.com', 'Mitsubishi', '2016',
  '2016', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1262', 'Option: Mid Option | Details: 3.5L',
  'archived', 1, '2025-09-26 10:43:10'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1262'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Nitish Kumar', '+971555354039', 'nitishrana767@gmail.com', 'Suzuki', 'Ertiga',
  '2015', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1263', 'Option: Basic | Details: 1.3 litr',
  'archived', 1, '2025-09-26 10:57:23'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1263'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Hadil Khalafallah', '+971544323030', 'hadil.ghassan@hotmail.com', 'BMW', 'Li 740',
  '2012', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1264', 'Option: Full Option | Details: 3.0L',
  'archived', 1, '2025-09-26 12:03:05'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1264'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abrar Siddiqui', '+971508892724', 'siddiqui6211@gmail.com', 'Nissan', 'ALTIMA',
  '2013', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1265', 'Option: Mid Option | Details: 2.tl',
  'archived', 1, '2025-09-26 12:18:40'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1265'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Kunal K', '+971505648062', 'kp10@duck.com', 'Tesla', 'Model 3',
  '2023', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #1266', 'Option: Mid Option | Details: Electric',
  'archived', 1, '2025-09-26 12:34:43'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1266'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Israr Khan', '+971504520623', 'daniels.mugerwa@leosuk.com', 'Nissan', 'patrol',
  '2021', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1267', 'Option: Full Option | Details: 4-5.0L',
  'archived', 1, '2025-09-26 13:26:27'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1267'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ansnd Kaushik', '+971562362294', 'anandkaushik85@gmail.com', 'Jaguar', 'F pace',
  '2020', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #1269', 'Option: Full Option | Details: R SPORTS 2.5',
  'archived', 1, '2025-09-26 14:08:55'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1269'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'chiranjib dey', '+971585620146', 'raj.game143@gmail.com', 'Ford', 'Explorer',
  '2021', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1270', 'Option: Full Option | Details: 2.3L',
  'archived', 1, '2025-09-26 20:22:15'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1270'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sakthivel Shanmugam', '+971545251522', 'semmaisakthivel@gmail.com', 'Toyota', 'Rav4',
  '2014', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1272', 'Option: Full Option | Details: 2.5',
  'archived', 1, '2025-09-26 21:36:16'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1272'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Kerlos Ramses', '+971505282494', 'ectokero@gmail.com', 'Chevrolet', 'Traverse LT',
  '2018', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #1273', 'Option: Full Option | Details: 3.6L',
  'archived', 1, '2025-09-26 21:58:32'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1273'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Maram Nedal', '+971562023054', 'maram-nidal89@hotmail.com', 'Hyundai', 'Grand santafe',
  '2015', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1275', 'Option: Full Option | Details: V6 full option',
  'archived', 1, '2025-09-27 04:42:37'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1275'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mo Fakhry', '+971552502006', 'm93@gmail.com', 'Kia', 'K5',
  '2021', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1276', 'Option: Full Option | Details: 1.6',
  'archived', 1, '2025-09-27 05:56:35'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1276'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Hameed Buhari', '+971525145926', 'hameedsuriyaimpex@gmail.com', 'Mazda', 'Mazda 3',
  '2010', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1278', 'Option: Full Option | Details: 1.6L',
  'archived', 1, '2025-09-27 07:29:11'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1278'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Krisha Narang', '+971529242626', 'krisha.narang@gmail.com', 'Mitsubishi', 'Pajero',
  '2016', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1279', 'Option: Full Option | Details: 3.5 L, full ops, 5 door',
  'archived', 1, '2025-09-27 08:11:58'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1279'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Amr Arbab', '+971566674717', 'amrarbab@hotmail.com', 'Nissan', '2016',
  '2022', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1280', 'Option: Full Option | Details: Changed body kit Nissan patrol from 2016-2022 v8',
  'archived', 1, '2025-09-27 08:46:07'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1280'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Fakhar Imam', '+971506109622', 'ad.fari22@gmail.com', 'Chevrolet', 'Cruze',
  '2015', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #1281', 'Option: Mid Option | Details: 1.8l white color sedan',
  'archived', 1, '2025-09-27 08:57:27'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1281'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Bryan Lester', '+971502576881', 'nayrbretsel@gmail.com', 'Dodge', 'Neon',
  '2017', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1282', 'Option: Mid Option | Details: 1.6L',
  'archived', 1, '2025-09-27 09:01:11'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1282'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ali Alnuaimi', '+971508276920', 'alaoy777@hotmail.ck', 'Kia', 'Telluride',
  '2019', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1283', 'Option: Full Option | Details: Gt line',
  'archived', 1, '2025-09-27 09:08:49'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1283'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Venkat Srini', '+971568319619', 'kvsmahal@icloud.com', 'Audi', 'A8',
  '2018', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #1284', 'Option: Full Option | Details: 3.0L',
  'archived', 1, '2025-09-27 09:18:51'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1284'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Jasmine Bayani', '+971585722327', 'jasmine.v@hotmail.com', 'Ford', 'Ecosport',
  '2014', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1285', 'Option: Basic | Details: Silver',
  'archived', 1, '2025-09-27 09:23:16'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1285'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Firas Al Sayegh', '+971506688216', 'firasalsayegh@gmail.com', 'Audi', 'Q7',
  '2013', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1286', 'Option: Mid Option | Details: 3.0L V6',
  'archived', 1, '2025-09-27 09:31:43'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1286'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ahmed Abdulla', '+971506184432', 'remariam@yahoo.com', 'Chevrolet', 'Tahoo',
  '2011', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #1287', 'Option: Full Option | Details: Ltz',
  'archived', 1, '2025-09-27 09:32:19'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1287'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Venkat Srinivasan', '+971568319619', 'kvsmahal@icloud.com', 'Audi', 'A8',
  '2018', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #1288', 'Option: Full Option | Details: 3.0L',
  'archived', 1, '2025-09-27 09:56:24'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1288'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Karan Veer Singh', '+971528812915', 'thakursumiths@gmail.com', 'Audi', '2018',
  '2018', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #1289', 'Option: Full Option | Details: Audi 2018',
  'archived', 1, '2025-09-27 10:43:25'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1289'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sandeep Panday', '+971556232020', 'sandeepnp@gmail.com', 'Mitsubishi', 'Full Option 3.5L',
  '2012', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1290', 'Option: Full Option | Details: Black with Leather seats and Sunroof only 137k done',
  'archived', 1, '2025-09-27 11:25:06'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1290'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Fg Vh', '+971544854834', 'hmdismail27@gmail.com', 'Nissan', 'S',
  '2018', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1292', 'Option: Mid Option | Details: 1.6',
  'archived', 1, '2025-09-28 02:00:51'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1292'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'franklin chacko', '+971558540906', 'franklinkoothur@gmail.com', 'Nissan', '2005',
  '2005', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1293', 'Option: Mid Option | Details: 2.4',
  'archived', 1, '2025-09-28 02:48:52'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1293'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'rico o', '+971523784952', 'rbapril1@gmail.com', 'Fiat', '500 e Electric',
  '2017', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1294', 'Option: Full Option | Details: electric',
  'archived', 1, '2025-09-28 03:59:22'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1294'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Jasim Jony', '+971545348025', 'mohammedjashim3456@gmail.com', 'Nissan', 'Sentra',
  '2016', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1295', 'Option: Full Option | Details: 1.6',
  'archived', 1, '2025-09-28 05:11:17'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1295'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Tabreez Ahamed', '+971505508337', 'tabrezahamed89@gmail.com', 'Volvo', 'Xc60',
  '2011', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1296', 'Option: Mid Option | Details: 2.0L',
  'archived', 1, '2025-09-28 05:42:02'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1296'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Jubin Abraham', '+971555442766', 'jubinbabyabraham@yahoo.co.in', 'Dodge', 'Charger',
  '2014', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #1297', 'Option: Full Option | Details: V8',
  'archived', 1, '2025-09-28 06:48:51'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1297'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Kosar Chaywala', '+971581492900', 'kosarchay72@gmail.com', 'Toyota', 'Corolla',
  '2014', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1298', 'Option: Mid Option | Details: SE 2.0L',
  'archived', 1, '2025-09-28 06:51:29'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1298'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Danish Siddiq', '+971505436896', 'danishsiddique6192@gmail.com', 'Jeep', 'Grand cherokee',
  '2012', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1299', 'Option: Mid Option | Details: 3.6L',
  'archived', 1, '2025-09-28 07:02:44'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1299'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'SIVARAMAKRISHNAN BALASUBRAMANIAN', '+971568360317', 'sivabalamani1989@gmail.com', 'Toyota', 'Sedan',
  '2022', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1301', 'Option: Mid Option | Details: 3.0',
  'archived', 1, '2025-09-28 07:59:56'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1301'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammed Musleh', '+971554508898', 'memusleh@gmail.com', 'Mini', 'Countryman jwc',
  '2015', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1302', 'Option: Full Option | Details: Gcc 132k kilometers green with white top full option',
  'archived', 1, '2025-09-28 08:18:46'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1302'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Suood Alshehhi', '+971552008575', 'busultan9091@gmail.com', 'Ford', 'F150',
  '2020', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #1303', 'Option: Mid Option | Details: 5.6 L',
  'archived', 1, '2025-09-28 08:22:58'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1303'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Japsimran Singh', '+971545170997', 'japsimran2807@gmail.com', 'Nissan', 'Altima',
  '2006', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1304', 'Option: Basic | Details: 2.5',
  'archived', 1, '2025-09-28 09:40:45'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1304'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Stephil Jose', '+971569808866', 'stephiljose@gmail.com', 'Audi', 'A5',
  '2010', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1308', 'Option: Full Option | Details: 2.0l turbo',
  'archived', 1, '2025-09-28 15:19:48'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1308'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Stephil Jose', '+971569808866', 'stephiljose@gmail.com', 'Audi', 'A5',
  '2010', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1309', 'Option: Full Option | Details: 2.0L turbo',
  'archived', 1, '2025-09-28 15:21:16'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1309'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Imran Sayed', '+971568648313', 'imransayed1228877@gmail.com', 'Hyundai', '2013',
  '2013', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1310', 'Option: Full Option | Details: 1.6 ltr',
  'archived', 1, '2025-09-28 19:04:11'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1310'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Younas Amanullah', '+971551100892', 'younasamanullah619@gmail.com', 'Chevrolet', '2011 American',
  '2011', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1311', 'Option: Full Option | Details: 3.6L',
  'archived', 1, '2025-09-28 20:30:10'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1311'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Gurpinder Lotey', '+971567397087', 'loteygurpinder@gmail.com', 'Jetour', 'X70 plus',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #1312', 'Option: Full Option | Details: Plus',
  'archived', 1, '2025-09-28 23:28:47'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1312'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abdelaziz Yahia', '+971526809717', 'zizo_yehia3@hotmail.com', 'Hyundai', 'Kona',
  '2019', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1313', 'Option: Full Option | Details: SEL 2.0L full option',
  'archived', 1, '2025-09-29 02:10:23'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1313'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'R A', '+971562709370', 'raajveer.ashar@gmail.com', 'Infiniti', 'Q50',
  '2023', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #1314', 'Option: Full Option | Details: 3.5L',
  'archived', 1, '2025-09-29 03:33:45'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1314'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Nbbb Nbbb', '+971555555555', 'bbn@gmail.com', 'Toyota', 'Fj cruiser',
  '2022', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #1315', 'Option: Mid Option | Details: 4L',
  'archived', 1, '2025-09-29 05:07:50'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1315'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'sathish kumar', '+971551272967', 'sathish.sad@gmail.com', 'Renault', '2016',
  '2016', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #1317', 'Option: Full Option | Details: 260000 km',
  'archived', 1, '2025-09-29 07:55:13'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1317'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'FEROZE BASHA', '+971529121250', 'ferozebasha.pfi@gmail.com', 'Nissan', 'altima',
  '2020', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1318', 'Option: Mid Option | Details: 2.5',
  'archived', 1, '2025-09-29 08:35:58'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1318'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Dr Mohammad Imtiyaz', '+971561897941', 'mdimtiyaz200@yahoo.com', 'Volvo', 'S60',
  '2009', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1319', 'Option: Full Option | Details: 2.5 T',
  'archived', 1, '2025-09-29 10:38:20'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1319'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sherwin S', '+971509679947', 'sshagavi16@gmail.com', 'Mitsubishi', 'Pajero Signature Edition',
  '2020', '0 - 20,000', 'Dubai', 'WP Valuation Lead #1320', 'Option: Full Option | Details: 3.8L',
  'archived', 1, '2025-09-29 10:51:11'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1320'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'KLJHGG VCVNJ', '+971508752145', 'bnbcdxf@gmail.com', 'Ford', 'RAPTOR',
  '2024', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1321', 'Option: Full Option | Details: 3.0',
  'archived', 1, '2025-09-29 10:52:21'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1321'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abdul Shakoor', '+971501331207', 'abdulshakoor314@gmail.com', 'Infiniti', 'Q50',
  '2014', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #1322', 'Option: Full Option | Details: 2.0',
  'archived', 1, '2025-09-29 10:57:53'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1322'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Megan Phillips', '+971507823328', 'megan662211@gmail.com', 'Ford', 'Mustang',
  '2018', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1323', 'Option: Mid Option | Details: 2.3L Ecoboost',
  'archived', 1, '2025-09-29 11:39:47'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1323'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sohail Nakedar', '+971544678624', 'sohailnakedar@gmail.com', 'BMW', '2023',
  '2023', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #1324', 'Option: Full Option | Details: 120i joy edition',
  'archived', 1, '2025-09-29 12:47:23'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1324'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Susan Laybourn', '+971506784252', 'susanclairelaybourn@gmail.com', 'BMW', 'X drive 40i',
  '2021', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #1325', 'Option: Full Option | Details: 3.0',
  'archived', 1, '2025-09-29 13:15:16'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1325'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'prasanth abraham', '+971508228433', 'deprasanth@gmail.com', 'Nissan', '2016',
  '2016', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1326', 'Option: Basic | Details: 2.5 L',
  'archived', 1, '2025-09-29 20:06:19'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1326'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sabbir Khan', '+971508881556', 'sabbir2426@hotmail.com', 'Land Rover', 'Range Rover sports',
  '2007', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1327', 'Option: Full Option | Details: 4.0l',
  'archived', 1, '2025-09-29 20:46:04'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1327'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ahmed Amer', '+971565346178', 'a.taha@windowslive.com', 'Dodge', 'Challenger SXT Plus',
  '2017', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1328', 'Option: Full Option | Details: - AL FUTTAIM AGENCY CAR - 3.6L V6 ENGINE - 315 HP - LEATHER VENTED (AC) SEATS - 20" ALLOY WHEELS - REAR VIEW CAMERA AND SENSORS - BIG TOUCH SCREEN - SPOILER - SPORT ACCELERATOR AND BRAKE PEDALS - MILEAGE: 214K KMS - SERVICE CONTRACT WITH AN AUTHORIZED SERVICE PROVIDER (REMAINING 2 MINOR SERVICES) - TRANSFERABLE',
  'archived', 1, '2025-09-30 01:58:46'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1328'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mr Muhammad', '+971506948167', 'iamwaqass@gmail.com', 'Nissan', 'Versa',
  '2021', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1329', 'Option: Mid Option | Details: 1.6L',
  'archived', 1, '2025-09-30 05:09:32'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1329'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'ajmal ansari', '+971507461415', 'ajmal.ansari@yahoo.com', 'Audi', 'A3',
  '2015', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1330', 'Option: Mid Option | Details: 1.5',
  'archived', 1, '2025-09-30 06:31:53'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1330'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'ROCKY OTAYDE', '+971565815898', 'rocky.otayde@yahoo.com', 'Nissan', 'sv',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #1331', 'Option: Full Option | Details: 1.5L',
  'archived', 1, '2025-09-30 09:16:10'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1331'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Adel Nasr', '+971521209455', 'adel3nasr@gmail.com', 'Dodge', 'Neon',
  '2017', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1332', 'Option: Mid Option | Details: 1.6L',
  'archived', 1, '2025-09-30 10:33:28'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1332'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ali Ismail', '+971505428660', 'ali.liby@gmail.com', 'Infiniti', 'Q30',
  '2017', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1333', 'Option: Mid Option | Details: 2.5',
  'archived', 1, '2025-09-30 11:19:56'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1333'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'EARL alphonso', '+971507780866', 'alphonsoearl@gmail.com', 'Ford', 'EDGE',
  '2014', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1334', 'Option: Full Option | Details: LIMITED',
  'archived', 1, '2025-09-30 11:34:42'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1334'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Batool Mir', '+971504042455', 'msali1998@gmail.com', 'Toyota', 'Land Cruiser',
  '2016', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1335', 'Option: Full Option | Details: 4.6L',
  'archived', 1, '2025-09-30 12:01:06'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1335'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'vijay kumar', '+971556703192', 'bhuvan04092014@gmail.com', 'Honda', 'pilot',
  '2012', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1336', 'Option: Mid Option | Details: 3.5',
  'archived', 1, '2025-09-30 13:17:49'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1336'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'amber ansari', '+971502829290', 'amberansari81@gmail.com', 'Honda', 'Accord Coupe',
  '2015', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1337', 'Option: Mid Option | Details: 2.4L',
  'archived', 1, '2025-09-30 15:21:06'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1337'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Haitham Shalhoub', '+971568351860', 'haitham.shalhoub@gmail.com', 'Ford', 'Edge Sport',
  '2012', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1338', 'Option: Full Option | Details: Edge Sport',
  'archived', 1, '2025-09-30 16:18:57'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1338'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammed Moosa', '+971565722339', 'nabeelnaufal778@gmail.com', 'GMC', 'Yukon Denali',
  '2018', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #1339', 'Option: Mid Option | Details: V8 engine 6.2 low mileage car',
  'archived', 1, '2025-10-01 04:16:02'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1339'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Divakaran Koddakat', '+971509226381', 'k_diva70@yahoo.com', 'Honda', 'Pilot',
  '2017', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1340', 'Option: Full Option | Details: 3.5',
  'archived', 1, '2025-10-01 07:30:13'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1340'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Shriram Madhavan', '+971542955529', 'ami.shree@gmail.com', 'Dodge', 'Charger srt',
  '2021', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #1341', 'Option: Full Option | Details: 5.7',
  'archived', 1, '2025-10-01 09:58:28'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1341'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Astle Dsouza', '+971522837881', 'welronastle97@gmail.com', 'MG', 'one',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #1342', 'Option: Full Option | Details: 1.5L turbo',
  'archived', 1, '2025-10-01 10:10:02'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1342'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abdul Zahur', '+971545760026', 'farooqsiddiqui1972@gmail.com', 'Jaguar', 'E pace',
  '2019', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1343', 'Option: Full Option | Details: 250',
  'archived', 1, '2025-10-01 12:22:42'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1343'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Muhammad Alam', '+971526196243', 'muhammadalam7aib@gmail.com', 'Volkswagen', 'Golf',
  '2015', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1344', 'Option: Mid Option | Details: Golf mk7',
  'archived', 1, '2025-10-01 14:02:20'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1344'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Pranav Atri', '+971585756244', 'pranav.atri@icloud.com', 'Dodge', 'Chagrr',
  '2022', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #1345', 'Option: Full Option | Details: 3.6, V6, ventilated seats',
  'archived', 1, '2025-10-01 16:23:52'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1345'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ardie Reyes', '+971501737057', 'ardiereyes09@gmail.com', 'Hyundai', 'Accent',
  '2020', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1346', 'Option: Mid Option | Details: 1.6',
  'archived', 1, '2025-10-01 16:26:42'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1346'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'SHANU SHAJAHAN', '+971525626479', 'shanushanushajahan1@gmail.com', 'Nissan', 'Nissan sunny',
  '2015', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1347', 'Option: Mid Option | Details: 265000 km',
  'archived', 1, '2025-10-01 16:46:36'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1347'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammed Mushtaq Ali', '+917285920677', 'mushtaq510@yahoo.com', 'Suzuki', 'Swift',
  '2011', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1348', 'Option: Mid Option | Details: Diesel',
  'archived', 1, '2025-10-02 02:36:20'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1348'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Weemon Wong', '+971529557712', 'carnage!#@yahoo.com', 'Lexus', 'SC',
  '2004', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1349', 'Option: Full Option | Details: 4.3L V8',
  'archived', 1, '2025-10-02 05:08:17'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1349'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'kunal TT', '+971544335581', 'tiwarikunal05@gmail.com', 'Ford', 'explorer',
  '2013', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #1350', 'Option: Mid Option | Details: 3.5 ltrs XLT',
  'archived', 1, '2025-10-02 06:07:13'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1350'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'velraj G', '+971526501002', 'hecladd@gmail.com', 'Ford', '2013',
  '2013', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1351', 'Option: Mid Option | Details: purple colour 2.3',
  'archived', 1, '2025-10-02 06:09:29'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1351'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'HOUSSAM EDDINE', '+971528786477', 'houssem114@gmail.com', 'Kia', 'OPTIMA',
  '2015', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #1352', 'Option: Mid Option | Details: OPTIMA 2015 WELL MAINTAINED WITH AFFORDABLE PRICE LOW AS 19000 DHS ONLY, URGENT SELL !!!!!',
  'archived', 1, '2025-10-02 06:11:15'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1352'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'AMAL GEORGE', '+971563972464', 'amalgeorge233@gmail.com', 'Nissan', 'sentra',
  '2020', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1353', 'Option: Mid Option | Details: sentra',
  'archived', 1, '2025-10-02 06:55:56'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1353'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'TEJVEER SINGH', '+971562372895', 'tejveer.singh@tapflogulf.com', 'Renault', 'SYMBOL',
  '2020', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1355', 'Option: Basic | Details: 1.6L',
  'archived', 1, '2025-10-02 08:02:02'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1355'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Nina Bach', '+971585171125', 'ninaabach@hotmail.com', 'Mercedes-Benz', 'EQE 350',
  '2023', '0 - 20,000', 'Dubai', 'WP Valuation Lead #1356', 'Option: Full Option | Details: MERCEDES BENZ EQE 350 GCC SUV',
  'archived', 1, '2025-10-02 11:17:11'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1356'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'jose A', '+971502825880', 'jac113778@gmail.com', 'Toyota', 'land cruiser',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #1357', 'Option: Full Option | Details: 3.5L',
  'archived', 1, '2025-10-02 11:51:25'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1357'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Haris Ellithodi ali', '+971556673304', 'dil4haris@gmail.com', 'Nissan', 'Altima',
  '2015', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1358', 'Option: Basic | Details: 148 k km good condition',
  'archived', 1, '2025-10-02 12:41:13'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1358'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abu Hurrarah', '+971545648696', 'abujustintalal@gmail.com', 'Toyota', 'Corolla',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #1359', 'Option: Mid Option | Details: 1.8L LE',
  'archived', 1, '2025-10-04 04:07:20'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1359'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Yahya Alzarooni', '+971508804488', 'y.uae@hotmail.com', 'Tesla', 'Y long range',
  '2022', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1360', 'Option: Full Option | Details: Gcc',
  'archived', 1, '2025-10-04 11:42:09'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1360'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'mariam aldhaheri', '+971545494970', 'mariamaldhaheri-53@outlook.com', 'MG', '6',
  '2023', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #1367', 'Option: Mid Option | Details: 1.5l comfort',
  'archived', 1, '2025-10-06 09:05:38'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1367'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ayman Alam', '+971564158223', 'aymanalam@live.com', 'Ford', 'Mustang',
  '2019', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1370', 'Option: Mid Option | Details: 2.3L',
  'archived', 1, '2025-10-11 22:27:35'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1370'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mona Elazab', '+971525440278', 'monayousrielazab@gmail.com', 'Ford', 'Explorer',
  '2015', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1371', 'Option: Mid Option | Details: 3.0l',
  'archived', 1, '2025-10-12 16:39:03'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1371'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Leo A', '+971585043555', 'leo.5000@icloud.com', 'BMW', 'M5 CS',
  '2021', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #1374', 'Option: Full Option | Details: Korean import, bodywork accident repaired. Mechanically perfect 1/1000 original CS',
  'archived', 1, '2025-10-13 11:23:47'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1374'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Iliass Iliass', '+971506908897', 'melgou@hotmail.fr', 'Audi', '45',
  '2023', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #1386', 'Option: Mid Option | Details: 2',
  'archived', 1, '2025-10-25 11:49:30'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1386'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammad Saleh Ebrar', '+971504898232', 'saleh.ebrar@live.com', 'Toyota', '2015',
  '2020', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1388', 'Option: Full Option | Details: Corolla',
  'archived', 1, '2025-10-25 16:31:10'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1388'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ebrahim Tayabali', '+971552098091', 'tayabaliibrahim@gmail.com', 'Nissan', 'Maxima',
  '2011', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #1392', 'Option: Mid Option | Details: AMERICAN SPECS 245,000 KMS V6 ENGINE BLUETOOTH SERVICE DONE EVERY 4500KMS PADEL SHIFTERS DOUBLE EXHAUST REAR CAM NEW 1 YR OLD TYRES INTERIOR FAIRLY MAINTAINED',
  'archived', 1, '2025-10-29 12:29:22'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1392'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Hussain Almousa', '+971503506411', 'hmh0123a@gmail.com', 'Jeep', 'Compass',
  '2020', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1404', 'Option: Full Option | Details: 2.4L Full Option',
  'archived', 1, '2025-11-02 07:27:42'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1404'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammad saleh', '+971504898232', 'saleh.ebrar@live.com', 'Hyundai', 'i10',
  '2024', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #1418', 'Option: Mid Option | Details: full option',
  'archived', 1, '2025-11-07 14:33:55'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1418'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Asif Nasim', '+971555786977', 'asifnasim@outlook.cok', 'BMW', '318i',
  '2016', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1422', 'Option: Basic | Details: GCC specifications is a compact luxury sedan that typically features a 1.5-liter turbocharged 3-cylinder engine',
  'archived', 1, '2025-11-09 04:48:30'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1422'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Krishnamoorthy Krishnan', '+971529720337', 'akshaykl@hotmail.com', 'Land Rover', 'Evoque',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #1423', 'Option: Full Option | Details: 3',
  'archived', 1, '2025-11-09 05:53:34'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1423'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ahmed Hussien', '+971506641159', 'ahmedshawky5911@gmail.com', 'Nissan', 'Altima',
  '2013', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1427', 'Option: Mid Option | Details: 2.5L',
  'archived', 1, '2025-11-09 20:42:31'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1427'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Majdi Abdulhafiz', '+971558127221', 'majdi_hiap@yahoo.com', 'Mitsubishi', 'Pajero',
  '2005', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #1430', 'Option: Basic | Details: 3.0L',
  'archived', 1, '2025-11-10 09:44:47'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1430'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Syed Hamail Haider', '+971524416455', 'syedhamailhaider512@gmail.com', 'Audi', '2012',
  '2012', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1432', 'Option: Full Option | Details: 3.0L TFSI',
  'archived', 1, '2025-11-10 13:09:47'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1432'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Manolito Dote', '+971562840388', 'manolito_dote@yahoo.com', 'Dodge', 'Ram',
  '2011', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1439', 'Option: Full Option | Details: 5.7',
  'archived', 1, '2025-11-17 06:39:38'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1439'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'a k', '+971560000000', 'a@yahoo.com', 'Honda', 'ex',
  '2016', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1441', 'Option: Mid Option | Details: yes',
  'archived', 1, '2025-11-17 13:21:46'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1441'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Assaf Hussain', '+971529502823', 'assafhussain941@gmail.com', 'Audi', 'A8L',
  '2019', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #1442', 'Option: Full Option | Details: 3.0L',
  'archived', 1, '2025-11-17 14:32:08'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1442'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Muhammed Sufwan', '+971504253609', 'saima.dilsher@gmail.com', 'Geely', 'Tugella',
  '2024', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #1445', 'Option: Full Option | Details: 27000km driven',
  'archived', 1, '2025-11-18 06:09:06'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1445'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Faiq ali Anjum', '+971522845843', 'faikalianjum@gmail.com', 'Audi', 'A6 2.8',
  '2014', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1447', 'Option: Full Option | Details: 2.8L',
  'archived', 1, '2025-11-18 16:48:42'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1447'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'NEVILLE KAPADIA', '+971507880347', 'neville@stalco.ae', 'Toyota', 'COROLLA',
  '2013', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1452', 'Option: Mid Option | Details: 1.6L',
  'archived', 1, '2025-11-19 09:21:46'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1452'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Rajan Katoch', '+971585107413', 'rajankatoch87@gmail.com', 'Infiniti', 'Qx50',
  '2015', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1456', 'Option: Full Option | Details: 3.7L V6',
  'archived', 1, '2025-11-20 05:24:28'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1456'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Subin Gopalan', '+971567569674', 'sgsubing@gmail.com', 'Toyota', 'Yarris',
  '2017', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1460', 'Option: Basic | Details: 1.5L',
  'archived', 1, '2025-11-21 05:26:41'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1460'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Wajid Waseem', '+971507748043', 'iamwj786@gmail.com', 'Mitsubishi', '3.5 GLS MidLine',
  '2017', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1461', 'Option: Basic | Details: Very good condition',
  'archived', 1, '2025-11-21 16:20:25'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1461'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Yousef Almazrouei', '+971504904362', 'yousef1321@hotmail.com', 'Chevrolet', 'Camaro',
  '2018', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1462', 'Option: Mid Option | Details: 3.6L',
  'archived', 1, '2025-11-21 17:36:38'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1462'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Jamariya Jivan', '+971569578625', 'k.kanjijamariya@gmail.com', 'Rolls Royce', 'cullinan',
  '2023', '0 - 20,000', 'Dubai', 'WP Valuation Lead #1465', 'Option: Full Option | Details: 11000 kimi',
  'archived', 1, '2025-11-22 15:54:06'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1465'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Narender Sharma', '+971544811287', 'narendermann123@yahoo.co.in', 'Nissan', 'Juke',
  '2013', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1467', 'Option: Mid Option | Details: 1.6 L',
  'archived', 1, '2025-11-22 19:30:34'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1467'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mufeed PT', '+971588302201', 'mr.mufimufeed@gmail.com', 'Ford', 'Focus',
  '2013', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #1468', 'Option: Full Option | Details: 1.6L',
  'archived', 1, '2025-11-23 08:26:11'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1468'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mufeed PT', '+971588302301', 'mr.mufimufeed@gmail.com', 'Ford', 'Focus',
  '2013', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #1469', 'Option: Full Option | Details: 1.6L',
  'archived', 1, '2025-11-23 08:27:08'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1469'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Jo De leon', '+971568222905', 'louise_me28@yahoo.com', 'Hyundai', 'Tucson',
  '2016', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1471', 'Option: Mid Option | Details: 1.5',
  'archived', 1, '2025-11-23 13:54:02'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1471'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'SUMI faial', '+971501807006', 'adambinfaisal7@gmail.com', 'Toyota', 'yaris',
  '2015', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1472', 'Option: Mid Option | Details: 1.2L',
  'archived', 1, '2025-11-23 17:28:05'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1472'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Dina M', '+971504453559', 'mahmoud.dina@gmail.com', 'Toyota', 'Highlander',
  '2023', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1474', 'Option: Full Option | Details: 3.0L',
  'archived', 1, '2025-11-24 09:45:42'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1474'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Nizam Uddin', '+971558539651', 'nu026542@gmail.com', 'Hyundai', '2021',
  '2021', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1475', 'Option: Mid Option | Details: 1.6 L mid option',
  'archived', 1, '2025-11-24 12:29:18'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1475'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Aftab Ahmad', '+971558584492', 'aftaba1992@gmail.com', 'Suzuki', '2009',
  '2009', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #1476', 'Option: Full Option | Details: White color made in Japan',
  'archived', 1, '2025-11-25 13:36:23'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1476'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammed Alshehhi', '+971566644417', 'a7sas_shehhi@hotmail.fom', 'Nissan', 'Potrol',
  '2020', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #1479', 'Option: Full Option | Details: 5.6l',
  'archived', 1, '2025-11-26 06:59:35'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1479'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Kevin Jones', '+971543243914', 'kkevdj@gmail.com', 'Land Rover', 'Discovery LR3',
  '2009', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1480', 'Option: Full Option | Details: 4.0L V6',
  'archived', 1, '2025-11-26 10:49:45'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1480'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Hashem Ali', '+971544735606', 'phd.3@yahoo.com', 'Mercedes-Benz', 'C300',
  '2021', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #1481', 'Option: Full Option | Details: 2.0l 4 matic',
  'archived', 1, '2025-11-26 14:55:46'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1481'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Victor Pazo', '+971585301195', 'victorpazof@gmail.com', 'Audi', 'TT',
  '2008', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1483', 'Option: Mid Option | Details: 3.2',
  'archived', 1, '2025-11-27 10:19:15'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1483'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Saif Mohammed', '+971562750005', 'saifoo666@hotmail.com', 'Lincoln', 'Mkx',
  '2013', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1488', 'Option: Full Option | Details: V6 3.7',
  'archived', 1, '2025-11-28 09:59:49'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1488'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Rashed Al Yammahi', '+971505798188', 'r.yammahi@gmail.com', 'Jeep', 'Grand cherooke',
  '2014', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1490', 'Option: Full Option | Details: 5.7l V8',
  'archived', 1, '2025-11-29 03:37:47'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1490'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abid Khan', '+971508465462', 'abidkhansafi285@gmail.com', 'Porsche', 'Maccan',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #1491', 'Option: Full Option | Details: Porsche Maccan imported from Taiwan with 2.0L engine',
  'archived', 1, '2025-11-29 11:36:56'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1491'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Amir Hamdi', '+971551043276', 'amir.hashlamoun@gmail.com', 'Maserati', 'Levante sq4',
  '2017', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1493', 'Option: Full Option | Details: V6',
  'archived', 1, '2025-11-30 14:01:48'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1493'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ali Mohammed', '+971589116073', 'atifansar2012@gmail.com', 'Jeep', '2008',
  '2008', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1494', 'Option: Mid Option | Details: 3.5',
  'archived', 1, '2025-11-30 17:06:38'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1494'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'asda asda', '+923222222222', 'asdasd@gmail.com', 'Aston Martin', '2025',
  '2024', '0 - 20,000', 'Dubai', 'WP Valuation Lead #1500', 'Option: Mid Option | Details: asda',
  'archived', 1, '2025-12-04 16:18:48'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1500'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ahmad Alotaibi', '+971506162042', 'ahmed_odeh@hotmail.com', 'Audi', 'Q7',
  '2019', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1503', 'Option: Mid Option | Details: 3.0 L',
  'archived', 1, '2025-12-06 06:33:36'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1503'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ali Al Behery', '+971561191939', 'alibehery730@gmail.com', 'BMW', 'bmw X6 50i full option',
  '2015', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1504', 'Option: Full Option | Details: 4.4L twin turbo V8',
  'archived', 1, '2025-12-06 08:33:59'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1504'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Manzoor Ahmad', '+971549955022', 'mmwani84@gmail.com', 'Kia', 'optima',
  '2018', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1507', 'Option: Full Option | Details: American 2.5',
  'archived', 1, '2025-12-07 09:44:22'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1507'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Shazad Ali', '+971525791440', 'shahzad.muftahaljannah@gmail.com', 'Nissan', 'Nissan nismo',
  '2016', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #1508', 'Option: Mid Option | Details: 247000',
  'archived', 1, '2025-12-07 19:32:24'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1508'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Aman James', '+971581211729', 'aman.james14@gmail.com', 'Dodge', 'Challenger',
  '2017', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1513', 'Option: Mid Option | Details: 3.6 v6 Canadian specs 167k kms',
  'archived', 1, '2025-12-09 16:08:05'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1513'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Alaa Ahmed', '+971566136355', 'alaa2621@gmail.com', 'Mercedes-Benz', 'S500',
  '2007', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1516', 'Option: Full Option | Details: 5.0 L V8',
  'archived', 1, '2025-12-11 22:33:04'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1516'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Kumar Brijwani', '+971503711500', 'kumarbrijwani@yahoo.com', 'Mini', 'Paceman',
  '2013', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1517', 'Option: Full Option | Details: 1.6',
  'archived', 1, '2025-12-12 06:49:23'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1517'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Zeeshan Asghar', '+971507860741', 'zeeshanmughal2107@icloud.com', 'Suzuki', 'SX4',
  '2007', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #1518', 'Option: Mid Option | Details: Suzuki SX4 1.5Lor2.0L',
  'archived', 1, '2025-12-12 08:35:11'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1518'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Zhonghong Zhao', '+971568740668', 'zhonghong1984@hotmail.com', 'Chevrolet', 'Malibu',
  '2016', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1520', 'Option: Basic | Details: 2.5L',
  'archived', 1, '2025-12-13 07:01:50'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1520'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Omar Mohammed', '+971507877768', 'amr66266@gmail.com', 'Honda', 'Acord',
  '2013', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1524', 'Option: Mid Option | Details: Acord',
  'archived', 1, '2025-12-15 15:27:19'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1524'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Sameh Hatem', '+971551351962', 'sameh.s.hatem@gmail.com', 'Suzuki', 'Baleno',
  '2024', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #1528', 'Option: Basic | Details: 61k very clean',
  'archived', 1, '2025-12-16 14:28:31'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1528'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'islam mohamed', '+971552487277', 'islamdubai@gmail.com', 'GMC', 'Seirra',
  '2017', '160,000 - 180,000', 'Dubai', 'WP Valuation Lead #1529', 'Option: Full Option | Details: GMC Sierra 1500 SLT 2017 ### USA Specs, No Accidents, 2 Keys 5.3L 8 Cylinder #### Specifications: Red Color 1. Leather Interior 2. Climate Control 3. Bluetooth / Apple Play / Android 4. Cruise Control 5. Power Seats 6. Anti-Lock Brakes / ABS 7. Alarm/Anti-Theft System 8. Rear View Camera 9. Rear Parking Sensors 10. Side Steps 11. Tri Fold Tonneau Cover 12. Fog Lights 13. 4 Wheel Drive 14. New Tires 15. Profender Monotube 2.0 Suspension. Full Kit',
  'archived', 1, '2025-12-16 19:06:03'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1529'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Abdul Hai', '+971509301143', 'ab.haiosmani@gmail.com', 'Land Rover', 'Se super charged',
  '2015', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1532', 'Option: Full Option | Details: 5.2l',
  'archived', 1, '2025-12-18 13:25:24'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1532'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Noor Alam', '+971564021121', 'shahrukhkhen798@gmail.com', 'MG', 'Rx5 3.0T AWD',
  '2022', '20,000 - 40,000', 'Dubai', 'WP Valuation Lead #1533', 'Option: Full Option | Details: 2.0L Turbo Gcc',
  'archived', 1, '2025-12-18 13:30:49'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1533'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammed Osiul Islam', '+971565226126', 'mohammed.osiulislam@dewa.gov.ae', 'Nissan', '2016',
  '2016', '140,000 - 160,000', 'Dubai', 'WP Valuation Lead #1534', 'Option: Mid Option | Details: 1.6',
  'archived', 1, '2025-12-19 13:28:59'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1534'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'mahmood haghi', '+971506520440', 'drhaghi@hotmail.com', 'BMW', '750',
  '2011', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1540', 'Option: Mid Option | Details: american spec',
  'archived', 1, '2025-12-22 08:31:03'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1540'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'hazem gamal', '+971505033780', 'hazem.gamal05@gmail.com', 'Land Rover', 'range rover evoque',
  '2018', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1541', 'Option: Full Option | Details: رانج روفر ا234يفوك ٢٠١٨ جميع الصيانات وارد امريكا رادار جنوط سبور عداد رحلات فرش جلد كل الامكانيات تعمل بكفاءة *For Sale: 2018 Range Rover Evoque* - *Condition:* Excellent, all services done - *Origin:* US imported - *Features:* Radar, sport rims, trip meter, leather interior, all options working perfectly - *Price:* 46,000 - *Contact:* 0505033780',
  'archived', 1, '2025-12-22 19:19:59'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1541'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Shina Ask', '+971585047707', 'nadira77_92@mail.ru', 'Nissan', 'Altima',
  '2018', '180,000 - 200,000', 'Dubai', 'WP Valuation Lead #1542', 'Option: Basic | Details: 2.0L',
  'archived', 1, '2025-12-23 14:33:32'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1542'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Hardeep Singh', '+971562623176', 'hardeep2030@gmail.com', 'Ford', 'Escape',
  '2013', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1543', 'Option: Mid Option | Details: 2.5L',
  'archived', 1, '2025-12-23 19:36:31'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1543'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Amaan Ur Rahman', '+971544551135', 'amaanrobo@gmail.com', 'Nissan', 'Super safari',
  '2022', '80,000 - 100,000', 'Dubai', 'WP Valuation Lead #1544', 'Option: Full Option | Details: 6 cylinder',
  'archived', 1, '2025-12-24 08:01:53'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1544'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Pashin Goyal', '+971543181000', 'goyalpashin@gmail.com', 'Infiniti', 'QX60',
  '2023', '60,000 - 80,000', 'Dubai', 'WP Valuation Lead #1545', 'Option: Full Option | Details: 70,000km',
  'archived', 1, '2025-12-24 12:50:46'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1545'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammed Jifazahemed', '+971503377947', 'jifazahemed23@gmail.com', 'Hyundai', 'Sonata',
  '2011', '200,000 - 220,000', 'Dubai', 'WP Valuation Lead #1546', 'Option: Full Option | Details: 2.5',
  'archived', 1, '2025-12-24 16:04:13'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1546'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'syed quadri', '+971569384338', 'squadri93@gmail.com', 'Honda', 'Honda city',
  '2008', '220,000 - 240,000', 'Dubai', 'WP Valuation Lead #1547', 'Option: Mid Option | Details: 2.22222+km',
  'archived', 1, '2025-12-24 16:08:08'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1547'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Manjinder Singh', '+971529980019', 'manjindersingh010@gmail.com', 'Nissan', '1.6',
  '2014', '260,000 - and more', 'Dubai', 'WP Valuation Lead #1549', 'Option: Mid Option | Details: 1.6',
  'archived', 1, '2025-12-25 11:02:07'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1549'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Raj Raj', '+971567568456', 'rajaccesssior1000@gmail.com', 'Hyundai', 'Sonta',
  '2014', '120,000 - 140,000', 'Dubai', 'WP Valuation Lead #1555', 'Option: Mid Option | Details: 3.0L etc',
  'archived', 1, '2025-12-28 16:07:51'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1555'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Aqib Mushtaq', '+923073529599', 'aqibch541@gmail.com', 'Suzuki', 'Marghalla',
  '1995', '40,000 - 60,000', 'Dubai', 'WP Valuation Lead #1561', 'Option: Basic | Details: Please ad ko ghor SE readout ki jiye ga taky bd ma AP ye na khy AP ny btaya ni I Want To Sell Suzuki Marghalla *suspension 50% *tyre 80% *power steering *mp3 *pioneer speakers *AC and heater working',
  'archived', 1, '2025-12-31 14:01:08'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1561'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Mohammed Osiul Islam', '+971565226126', 'mohammed.osiulislam@dewa.gov.ae', 'Nissan', '2011',
  '2011', '100,000 - 120,000', 'Dubai', 'WP Valuation Lead #1562', 'Option: Basic | Details: 1.8',
  'archived', 1, '2026-01-01 11:05:11'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1562'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Ali Moghaveleh', '+971555556661', 'ali_mogha@outlook.com', 'Dubai', 'WP Home Inspection #1564', 'Range Rover sport autobiography 2014- red color - gcc specs- no accidents',
  'archived', 1, '2026-01-02 11:53:27'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Home Inspection #1564'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `car_make`, `car_model`,
  `car_year`, `mileage_km`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'Maria H', '+971566577876', 'rnr88@mail.ru', 'Honda', 'accord',
  '2012', '240,000 - 260,000', 'Dubai', 'WP Valuation Lead #1569', 'Option: Mid Option | Details: 2.4',
  'archived', 1, '2026-01-04 16:05:06'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Valuation Lead #1569'
);
INSERT INTO `wtcb_leads` (
  `lead_type`, `full_name`, `phone`, `email`, `emirate`, `subject`, `message`,
  `status`, `email_notified`, `created_at`
) SELECT
  'valuation', 'nafeel hameem', '+971565840935', 'nafeeng@live.com', 'Dubai', 'WP Home Inspection #1680', '2021 attarge mitsubishi 79000km',
  'archived', 1, '2026-03-20 21:43:50'
FROM DUAL WHERE NOT EXISTS (
  SELECT 1 FROM `wtcb_leads` WHERE `subject` = 'WP Home Inspection #1680'
);