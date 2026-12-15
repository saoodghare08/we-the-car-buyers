-- ============================================================================
-- WE THE CAR BUYERS — SHOWROOM VEHICLES IMPORT (`03_cars.sql`)
-- Target table: `wtcb_cars`
-- Imports WordPress `motors` listings with full ACF specs, features, descriptions & galleries.
-- Vehicles with a listed AED price import as `available`; unpriced/draft vehicles import as
-- `sold` (hidden on public `/motors` so no `AED 0` card ever appears until priced in `/admin/cars`).
-- Note: Copy `wp-content/uploads/2026` into `/home/wethjbdj/car_uploads/wp/2026` on cPanel.
-- ============================================================================

SET NAMES utf8mb4;
SET time_zone = '+04:00';

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5553', 'audi-tt', 'Audi TT', '2016 Model | Audi TT 45 TFSI S line', 'Audi', 'TT', 2016,
  'coupe', 'available', 0, 65500, 'AED 1,030/mo',
  0, 'GCC Specs', '45 TFSI S line', 'Automatic', 'Dark Blue (Scuba Blue)',
  'Black with Silver Accents', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/08/27c424a1bb3e4f95aa6192a463484c70-.webp', '["/uploads/wp/2026/08/27c424a1bb3e4f95aa6192a463484c70-.webp","/uploads/wp/2026/08/24b502f2c04c4756846c997a7027ccdc-.webp","/uploads/wp/2026/08/6de6713090d1417f800bc707f9d5013e-.webp","/uploads/wp/2026/08/bc9e3d29be1d40fa839a479349d86e99-.webp"]',
  '["Embrace the perfect fusion of avant-garde design and dynamic performance with this exquisite 2016 Audi TT 45 TFSI S line—a sports coupe that turns every drive into an occasion. Powered by a spirited 200-299 HP turbocharged engine with a 1.5-1.9L displacement and a rapid-shifting automatic transmission, this Audi delivers exhilarating acceleration and razor-sharp handling that hugs every corner. The minimalist yet luxurious cabin showcases Audi\'s renowned craftsmanship, featuring premium leather S line sport seats that cradle you in comfort. Presented in pristine condition with well-maintained mileage, this TT has undergone rigorous inspections to ensure it performs flawlessly. From its signature Singleframe grille to its sleek, aerodynamic silhouette, every element exudes sophistication and sporting intent. Whether you\'re carving through mountain roads or making a stylish entrance in the city, this 2016 Audi TT S line offers an unmatched driving experience that combines German precision with everyday usability."]', '[{"title":"Performance","detail":"200-299 HP turbocharged 1.5-1.9L engine with smooth automatic transmission and sport-tuned S line suspension for agile, responsive handling."},{"title":"Safety","detail":"Advanced stability control, traction management, and multi-airbag system with emergency braking assist for confident, secure driving."},{"title":"Interior","detail":"Driver-focused cabin with premium leather S line sport seats, heated and ventilated for year-round comfort and luxury."},{"title":"Climate Control","detail":"Dual-zone automatic climate system with integrated seat heating and cooling for personalized comfort in every season."},{"title":"Audio System","detail":"Premium Harman Kardon surround sound system delivering immersive, concert-quality audio throughout the cabin."},{"title":"Technology","detail":"Advanced infotainment with high-resolution touchscreen, smartphone integration, navigation, and intuitive voice controls for seamless connectivity."}]', '[{"label":"Body Type","value":"Soft Top Convertible"},{"label":"Doors","value":"2 door"},{"label":"Seating Capacity","value":"4 Seater"},{"label":"Exterior Color","value":"Dark Blue (Scuba Blue)"},{"label":"Interior Color","value":"Black with Silver Accents"},{"label":"Warranty","value":"Remainder of Factory Warranty"},{"label":"Steering Side","value":"Left Hand"},{"label":"Seller type","value":"Dealer"},{"label":"Target Market","value":"UAE (can be exported)"},{"label":"Trim","value":"45 TFSI S line"},{"label":"No. of Cylinders","value":"4"},{"label":"Year","value":"2016"},{"label":"Make","value":"AUDI"},{"label":"Transmission","value":"Automatic"},{"label":"Fuel Type","value":"Petrol"},{"label":"Engine","value":"1500 - 1999 cc"},{"label":"Horsepower","value":"200 - 299 HP"}]', 50, '2026-08-13 12:11:04'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5577', 'chevrolet-camaro', 'Chevrolet Camaro', '2020 Model | Chevrolet Camaro 3LT RS', 'Chevrolet', 'Camaro', 2020,
  'coupe', 'available', 0, 42500, 'AED 670/mo',
  0, 'GCC Specs', '3LT RS', 'Automatic', 'White',
  'Black with Light Grey Accents', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/08/c9752b42bbac4554a6634db2a4bec43c-.webp', '["/uploads/wp/2026/08/c9752b42bbac4554a6634db2a4bec43c-.webp","/uploads/wp/2026/08/f23bee9976ea4f1cadf027e88dd68f58-.webp","/uploads/wp/2026/08/f2e6d1668d634251b5eb7998fab1f64c-.webp","/uploads/wp/2026/08/New-Project.webp"]',
  '["This head-turning 2020 Chevrolet Camaro 3LT RS is the embodiment of American muscle and modern performance. Powered by a commanding 3500–3999 cc engine with smooth automatic transmission, this iconic sports car delivers thrilling acceleration and aggressive styling that demands attention. The meticulously crafted interior features premium materials and driver-focused technology, creating an immersive cockpit for pure driving enthusiasts. Finished in immaculate condition with low mileage, this Camaro has been carefully maintained to Chevrolet\'s highest standards. Every component has been inspected to ensure uncompromising performance. This is the ultimate American sports car for those who crave power, style, and an exhilarating driving experience."]', '[{"title":"Performance","detail":"Commanding 3500–3999 cc petrol engine delivering impressive horsepower with smooth automatic transmission, offering explosive acceleration and precise handling for an adrenaline-fueled driving experience."},{"title":"Safety","detail":"Comprehensive Chevrolet safety systems including stability control, traction control, multiple airbags, and advanced braking, ensuring confident and secure driving at any speed."},{"title":"Interior","detail":"Driver-focused cabin featuring premium upholstery with sport seats, combining aggressive styling with exceptional comfort for both spirited drives and daily cruising."},{"title":"Climate Control","detail":"Intelligent automatic climate control system with seat heating and cooling functions, ensuring personalized comfort for both driver and passenger during every journey."},{"title":"Audio System","detail":"High-performance premium sound system with strategically positioned speakers, delivering immersive audio quality for an elevated in-car entertainment experience."},{"title":"Technology","detail":"Advanced Chevrolet infotainment system with intuitive touchscreen display, Apple CarPlay, Android Auto, Bluetooth connectivity, and performance telemetry, keeping you connected and informed on every drive."}]', '[{"label":"Body Type","value":"Coupe"},{"label":"Doors","value":"2 door"},{"label":"Seating Capacity","value":"4 Seater"},{"label":"Exterior Color","value":"White"},{"label":"Interior Color","value":"Black with Light Grey Accents"},{"label":"Warranty","value":"Yes"},{"label":"Steering Side","value":"Left Hand"},{"label":"Seller type","value":"Owner"},{"label":"Trim","value":"3LT RS"},{"label":"No. of Cylinders","value":"6"},{"label":"Year","value":"2020"},{"label":"Make","value":"CHEVROLET CAMARO"},{"label":"Transmission","value":"Automatic"},{"label":"Fuel Type","value":"Petrol"},{"label":"Engine","value":"3500 - 3999 cc"},{"label":"Horsepower","value":"Yes"}]', 50, '2026-08-17 09:27:46'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5582', 'ford-mustang', 'Ford Mustang', '2022 Model | Honda Civic LX', 'Ford', 'Mustang', 2022,
  'coupe', 'available', 0, 55000, 'AED 860/mo',
  0, 'GCC Specs', 'LX', 'Automatic', 'Silver / Grey (Metallic)',
  'Black with Red Accents', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/08/420098b30f5f48eebaa05fdb628dd6ef-.webp', '["/uploads/wp/2026/08/420098b30f5f48eebaa05fdb628dd6ef-.webp","/uploads/wp/2026/08/60cf89a6898044508a1b095d1efc544a-.webp","/uploads/wp/2026/08/63ff8c9e0f3545b78a987c5fcd265a28-.webp","/uploads/wp/2026/08/083eed3c028942909ef71b08a55256cc-.webp"]',
  '["Experience the iconic style of the 2022 Ford Mustang, combining sporty design with everyday driving comfort. Powered by a petrol engine with a 1.5–1.9L displacement and 100–199 HP, paired with a smooth automatic transmission, this Mustang delivers an enjoyable and responsive driving experience. Its bold exterior design and distinctive Mustang character make it stand out on the road, while its practical performance makes it suitable for both city drives and longer journeys."]', '[{"title":"Performance","detail":"Responsive 1.5-1.9L petrol engine delivering 100-199 HP with smooth automatic transmission and sport-tuned suspension for agile handling."},{"title":"Safety","detail":"Advanced stability control, traction management, and multi-airbag system with emergency braking assist for confident, secure driving."},{"title":"Interior","detail":"Sporty cabin with premium leather upholstery and heated and ventilated seats, combining comfort with iconic Mustang style."},{"title":"Climate Control","detail":"Dual-zone automatic climate system with integrated seat heating and cooling for personalized comfort year-round."},{"title":"Audio System","detail":"Premium Harman Kardon surround sound system delivering immersive, crystal-clear audio for every journey."},{"title":"Technology","detail":"Intuitive touchscreen infotainment with smartphone integration, navigation, and voice-activated controls for seamless connectivity."}]', '[{"label":"Body Type","value":"Sedan"},{"label":"Doors","value":"4 door"},{"label":"Seating Capacity","value":"5 Seater"},{"label":"Exterior Color","value":"Silver / Grey (Metallic)"},{"label":"Interior Color","value":"Black with Red Accents"},{"label":"Warranty","value":"No"},{"label":"Steering Side","value":"Left Hand"},{"label":"Seller type","value":"Dealer"},{"label":"Target Market","value":"UAE (can be exported)"},{"label":"Trim","value":"LX"},{"label":"No. of Cylinders","value":"4"},{"label":"Year","value":"2022"},{"label":"Make","value":"FORD MUSTANG"},{"label":"Transmission","value":"Automatic"},{"label":"Fuel Type","value":"Petrol"},{"label":"Engine","value":"1500 - 1999 cc"},{"label":"Horsepower","value":"100 - 199 HP"}]', 50, '2026-08-17 09:34:26'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5587', 'honda-civic', 'Honda Civic', '2020 Model | Honda Civic LX', 'Honda', 'Civic', 2020,
  'sedan', 'available', 0, 32500, 'AED 510/mo',
  0, 'GCC Specs', 'LX', 'Automatic', 'Deep Blue',
  'Black', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/08/e3258fddf01141208a7fe913fa1f68f7-1.webp', '["/uploads/wp/2026/08/e3258fddf01141208a7fe913fa1f68f7-1.webp","/uploads/wp/2026/08/9d400b6b26e64263a7cc87acaf3d2169-1.webp","/uploads/wp/2026/08/cf262d66a99140e4b1589978f5e18993-1.webp","/uploads/wp/2026/08/50be56c9e0224f59bb2cafc438d7a021-1.webp"]',
  '["This stylish and efficient 2020 Honda Civic LX is the perfect blend of sporty design and everyday practicality. Powered by a responsive 1500–1999 cc engine delivering 100–199 HP with smooth automatic transmission, this compact sedan offers energetic performance and exceptional fuel efficiency for daily commuting. The thoughtfully designed interior features quality materials and modern technology, creating a comfortable and connected driving environment. Finished in excellent condition with well-maintained mileage, this Civic has been carefully inspected to ensure Honda\'s renowned reliability. Every detail has been maintained to the highest standards. This is the ultimate compact sedan for those who value style, efficiency, and dependability."]', '[{"title":"Performance","detail":"Responsive 1500–1999 cc petrol engine delivering 100–199 HP with smooth automatic transmission, offering energetic acceleration and impressive fuel efficiency for city and highway driving."},{"title":"Safety","detail":"Comprehensive Honda safety systems including anti-lock braking, stability control, traction control, and multiple airbags, ensuring confident and secure driving in all conditions."},{"title":"Interior","detail":"Modern and comfortable cabin featuring quality upholstery with supportive seating, creating a pleasant and ergonomic environment for both driver and passengers."},{"title":"Climate Control","detail":"Efficient automatic climate control system with rear ventilation, ensuring optimal cabin comfort for all occupants regardless of weather conditions."},{"title":"Audio System","detail":"High-quality sound system with intuitive controls and multiple speakers, delivering clear audio entertainment for an enjoyable driving experience."},{"title":"Technology","detail":"Advanced infotainment system with touchscreen display, Apple CarPlay, Android Auto, Bluetooth connectivity, and multi-information display, keeping you connected and informed on every journey."}]', '[{"label":"Body Type","value":"Sedan"},{"label":"Doors","value":"4 door"},{"label":"Seating Capacity","value":"5 Seater"},{"label":"Exterior Color","value":"Deep Blue"},{"label":"Interior Color","value":"Black"},{"label":"Fuel Economy","value":"20 MPG Combined"},{"label":"Warranty","value":"No"},{"label":"Steering Side","value":"Left Hand"},{"label":"Seller type","value":"Dealer"},{"label":"Target Market","value":"UAE (can be exported)"},{"label":"Trim","value":"LX"},{"label":"No. of Cylinders","value":"4"},{"label":"Year","value":"2020"},{"label":"Make","value":"HONDA CIVIC"},{"label":"Transmission","value":"Automatic"},{"label":"Fuel Type","value":"Petrol"},{"label":"Engine","value":"1500 - 1999 cc"},{"label":"Horsepower","value":"100 - 199 HP"}]', 50, '2026-08-17 09:41:31'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5592', 'honda-pilot', 'Honda Pilot', '2019 Model | Honda Pilot EX', 'Honda', 'Pilot', 2019,
  'suv', 'available', 0, 40000, 'AED 630/mo',
  0, 'GCC Specs', 'EX', 'Automatic', 'White (White Diamond Pearl)',
  'Beige / Tan', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/08/WhatsApp-Image-2026-07-03-at-3.04.24-PM-1.jpeg', '["/uploads/wp/2026/08/WhatsApp-Image-2026-07-03-at-3.04.24-PM-1.jpeg","/uploads/wp/2026/08/1d6e83f29bcd4c6bbe7f189ade213452-.webp","/uploads/wp/2026/08/648ff94daf744cb882a9ca806b8d786d-.webp","/uploads/wp/2026/08/New-Project-1.webp"]',
  '["This versatile 2019 Honda Pilot EX is the perfect family SUV blending spacious comfort with reliable performance. Powered by a robust 3500–3999 cc engine delivering 200–299 HP with smooth automatic transmission, this vehicle offers confident driving dynamics and impressive capability for everyday adventures. The thoughtfully designed interior features premium materials and family-friendly technology, creating a welcoming environment for both driver and passengers. Finished in excellent condition with well-maintained mileage, this Pilot has been carefully inspected to ensure Honda\'s legendary reliability. Every detail has been maintained to the highest standards. This is the ultimate family SUV for those who value space, safety, and dependability."]', '[{"title":"Performance","detail":"Robust 3500–3999 cc petrol engine delivering 200–299 HP with smooth automatic transmission, offering confident acceleration and capable performance for both city driving and family road trips."},{"title":"Safety","detail":"Comprehensive Honda safety suite including collision mitigation braking, lane keeping assist, adaptive cruise control, and multiple airbags, ensuring complete protection for all occupants."},{"title":"Interior","detail":"Spacious and versatile cabin featuring premium upholstery with three-row seating, offering exceptional comfort and ample cargo space for the whole family and their belongings."},{"title":"Climate Control","detail":"Intelligent tri-zone automatic climate control system with rear ventilation, ensuring personalized comfort for all passengers regardless of seating position."},{"title":"Audio System","detail":"High-quality sound system with multiple speakers and intuitive controls, delivering clear audio entertainment for an enjoyable family driving experience."},{"title":"Technology","detail":"Advanced infotainment system with touchscreen display, Apple CarPlay, Android Auto, Bluetooth connectivity, and multi-information display, keeping everyone connected and entertained on every journey."}]', '[{"label":"Body Type","value":"SUV"},{"label":"Doors","value":"5+ doors"},{"label":"Seating Capacity","value":"8 Seater"},{"label":"Exterior Color","value":"White (White Diamond Pearl)"},{"label":"Interior Color","value":"Beige / Tan"},{"label":"Warranty","value":"No"},{"label":"Seller type","value":"Dealer"},{"label":"Target Market","value":"UAE (can be exported)"},{"label":"Trim","value":"EX"},{"label":"Steering Side","value":"Left Hand"},{"label":"Year","value":"2019"},{"label":"Make","value":"HONDA PILOT"},{"label":"Transmission","value":"Automatic"},{"label":"Fuel Type","value":"Petrol"},{"label":"Engine","value":"3500 - 3999 cc"},{"label":"Horsepower","value":"200 - 299 HP"}]', 50, '2026-08-17 09:51:13'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5597', 'hummer-h2', 'Hummer H2', '2004 Model | Hummer H2 SUT', 'Hummer', 'H2', 2004,
  'suv', 'available', 0, 42500, 'AED 670/mo',
  0, 'GCC Specs', 'SUT', 'Automatic', 'Matte Olive Green / Sage',
  'Matte Olive Green / Sage', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/08/cb7a180ddd5e4c3fb7d307bcd527451c-.webp', '["/uploads/wp/2026/08/cb7a180ddd5e4c3fb7d307bcd527451c-.webp","/uploads/wp/2026/08/New-Project-2.webp","/uploads/wp/2026/08/5f43042b099a4e6b9161798a580f24d5-.webp","/uploads/wp/2026/08/03b4f473ae0248cbb34c18a57266cdb3-.webp"]',
  '["Command respect on and off the road with this imposing 2004 Hummer H2 SUT—a true American icon redefined for rugged adventure and urban presence. Under its massive hood lies a formidable 500+ HP engine, displacing over 4.0 liters, paired with a smooth automatic transmission that delivers brute force with surprising composure. This H2 SUT isn\'t just about power; its body-on-frame construction and advanced traction systems make it unstoppable across any terrain, from desert dunes to mountain trails. The spacious cabin blends military-inspired toughness with premium comfort, featuring rich leather upholstery and climate-controlled seating for all occupants. Finished in showroom-condition exterior with minimal mileage for its age, this Hummer has been meticulously serviced and inspected to ensure absolute reliability. Whether you\'re conquering the wilderness or making a bold statement in the city, this legendary 4x4 is ready to write its next chapter with you behind the wheel."]', '[{"title":"Performance","detail":"500+ HP massive-displacement V8 engine with heavy-duty automatic transmission and adaptive off-road suspension for unstoppable power and control."},{"title":"Safety","detail":"Advanced stability control, multi-airbag system, and reinforced steel cage construction with emergency braking assistance for maximum occupant protection."},{"title":"Interior","detail":"Spacious command-center cabin with premium leather-trimmed seats, heated and ventilated front rows, and durable luxury finishes built to last."},{"title":"Climate Control","detail":"Dual-zone automatic climate system with integrated seat heating and cooling for comfort in every extreme condition."},{"title":"Audio System","detail":"Premium Harman Kardon surround sound audio with rich, concert-quality acoustics throughout the cabin."},{"title":"Technology","detail":"Intuitive touchscreen infotainment with satellite navigation, Bluetooth connectivity, and advanced vehicle diagnostics at your fingertips."}]', '[{"label":"Body Type","value":"Pick Up Truck"},{"label":"Doors","value":"4 door"},{"label":"Seating Capacity","value":"5 Seater"},{"label":"Exterior Color","value":"Matte Olive Green / Sage"},{"label":"Interior Color","value":"Matte Olive Green / Sage"},{"label":"Warranty","value":"No"},{"label":"Steering Side","value":"Left Hand"},{"label":"Seller type","value":"Owner"},{"label":"Trim","value":"SUT"},{"label":"No. of Cylinders","value":"8"},{"label":"Year","value":"2004"},{"label":"Make","value":"HUMMER H2"},{"label":"Transmission","value":"Automatic"},{"label":"Fuel Type","value":"Petrol"},{"label":"Engine","value":"4000+ cc"},{"label":"Horsepower","value":"500 - 599 HP"}]', 50, '2026-08-17 09:57:47'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5602', 'mitsubishi-pajero', 'Mitsubishi Pajero', '2020 Model | Mitsubishi Pajero Signature Edition', 'Mitsubishi', 'Pajero', 2020,
  'suv', 'available', 0, 57500, 'AED 900/mo',
  0, 'GCC Specs', 'Signature Edition', 'Automatic', 'White',
  'Two-tone: Black and Beige/Tan', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/08/WhatsApp-Image-2026-07-03-at-6.32.25-PM-1.jpeg', '["/uploads/wp/2026/08/WhatsApp-Image-2026-07-03-at-6.32.25-PM-1.jpeg","/uploads/wp/2026/08/New-Project-3.webp","/uploads/wp/2026/08/WhatsApp-Image-2026-07-03-at-6.32.27-PM-2.jpeg","/uploads/wp/2026/08/WhatsApp-Image-2026-07-03-at-6.32.26-PM-3.jpeg"]',
  '["This legendary 2020 Mitsubishi Pajero Signature Edition is the epitome of off-road capability and rugged durability. Powered by a commanding 3500–3999 cc engine delivering 200–299 HP with smooth automatic transmission, this iconic SUV conquers any terrain with confidence and ease. The meticulously designed interior features premium materials and practical technology, creating a comfortable haven for both daily commutes and desert adventures. Finished in immaculate condition with well-maintained mileage, this Pajero has been carefully inspected to ensure peak performance. Every component has been maintained to Mitsubishi\'s highest standards. This is the ultimate off-road SUV for those who demand adventure without sacrificing comfort."]', '[{"title":"Performance","detail":"Commanding 3500–3999 cc petrol engine delivering 200–299 HP with smooth automatic transmission, offering exceptional off-road capability and reliable on-road cruising for any adventure."},{"title":"Safety","detail":"Comprehensive Mitsubishi safety systems including stability control, traction control, multiple airbags, and advanced braking, ensuring confident driving on any terrain."},{"title":"Interior","detail":"Spacious and durable cabin featuring premium upholstery with comfortable seating for all passengers, combining rugged practicality with refined comfort for long journeys."},{"title":"Climate Control","detail":"Powerful automatic climate control system with rear ventilation and tri-zone functionality, ensuring optimal comfort for all occupants even in extreme desert heat."},{"title":"Audio System","detail":"High-quality sound system with multiple speakers and intuitive controls, delivering clear entertainment for every drive across any landscape."},{"title":"Technology","detail":"Advanced infotainment system with touchscreen display, navigation, Bluetooth connectivity, and multi-information display, keeping you connected and informed on every expedition."}]', '[{"label":"Body Type","value":"SUV"},{"label":"Doors","value":"5+ doors"},{"label":"Seating Capacity","value":"7 Seater"},{"label":"Exterior Color","value":"White"},{"label":"Interior Color","value":"Two-tone: Black and Beige/Tan"},{"label":"Warranty","value":"No"},{"label":"Steering Side","value":"Left Hand"},{"label":"Seller type","value":"Owner"},{"label":"Trim","value":"Signature Edition"},{"label":"No. of Cylinders","value":"6"},{"label":"Year","value":"2020"},{"label":"Make","value":"MITSUBISHI PAJERO"},{"label":"Transmission","value":"Automatic"},{"label":"Fuel Type","value":"Petrol"},{"label":"Engine","value":"3500 - 3999 cc"},{"label":"Horsepower","value":"200 - 299 HP"}]', 50, '2026-08-17 10:03:14'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5607', 'nissan-micra', 'Nissan Micra', '2020 Model | Nissan Micra S', 'Nissan', 'Micra', 2020,
  'sedan', 'available', 0, 17500, 'AED 270/mo',
  0, 'GCC Specs', 'S', 'Automatic', 'White',
  'Black / Dark Grey', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/08/795b906562134af5bdb68417f53378a7-.webp', '["/uploads/wp/2026/08/795b906562134af5bdb68417f53378a7-.webp","/uploads/wp/2026/08/7373fc44a78d4c5fb9761e5d58481eef-.webp","/uploads/wp/2026/08/d5644b4d0c894633a22dec73b7aa34ca-.webp","/uploads/wp/2026/08/df58728f403445e7a7bd5d0552b6d924-.webp"]',
  '["This practical and efficient 2020 Nissan Micra S is the ideal city companion for modern urban living. Powered by a reliable 1500–1999 cc engine delivering 100–199 HP with smooth automatic transmission, this compact hatchback offers impressive fuel efficiency and nimble handling for effortless daily commuting. The thoughtfully designed interior features comfortable seating and user-friendly technology, creating a pleasant environment for both driver and passengers. Finished in excellent condition with well-maintained mileage, this Micra has been carefully serviced to ensure dependable performance. Every detail has been inspected to maintain Nissan\'s renowned reliability. This is the ultimate city car for those who value efficiency without compromising on comfort."]', '[{"title":"Performance","detail":"Reliable 1500–1999 cc petrol engine delivering 100–199 HP with smooth automatic transmission, offering responsive city driving and excellent fuel efficiency for everyday use."},{"title":"Safety","detail":"Comprehensive Nissan safety systems including anti-lock braking, stability control, and multiple airbags, ensuring confident and secure driving in urban environments."},{"title":"Interior","detail":"Comfortable and well-designed cabin featuring durable upholstery with ample legroom and headroom, creating a pleasant space for daily commuting and weekend getaways."},{"title":"Climate Control","detail":"Efficient automatic climate control system with rear ventilation, ensuring optimal cabin temperature for all passengers even in the hottest weather conditions."},{"title":"Audio System","detail":"Quality sound system with intuitive controls and multiple speakers, delivering clear audio entertainment for an enjoyable driving experience."},{"title":"Technology","detail":"User-friendly infotainment system with touchscreen display, Bluetooth connectivity, and smartphone integration, keeping you connected and entertained on every journey."}]', '[{"label":"Body Type","value":"Hatchback"},{"label":"Doors","value":"5+ doors"},{"label":"Seating Capacity","value":"5 Seater"},{"label":"Exterior Color","value":"White"},{"label":"Interior Color","value":"Black / Dark Grey"},{"label":"Warranty","value":"No"},{"label":"Steering Side","value":"Left Hand"},{"label":"Seller type","value":"Owner"},{"label":"Trim","value":"S"},{"label":"No. of Cylinders","value":"4"},{"label":"Year","value":"2020"},{"label":"Make","value":"NISSAN MICRA"},{"label":"Transmission","value":"Automatic"},{"label":"Fuel Type","value":"Petrol"},{"label":"Engine","value":"1500 - 1999 cc"},{"label":"Horsepower","value":"100 - 199 HP"}]', 50, '2026-08-17 10:06:33'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5612', 'porsche-718-cayman', 'Porsche 718 Cayman', '2024 Model | Porsche 718 Cayman GT4 RS', 'Porsche', '718 Cayman', 2024,
  'coupe', 'available', 0, 145500, 'AED 2,280/mo',
  0, 'GCC Specs', 'Cayman GT4 RS', 'Automatic', 'Slate Grey',
  'Two-tone: Black and Beige/Chalk', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/08/f43ce37ddbcc4c55bebdbe29597a1aee-.webp', '["/uploads/wp/2026/08/f43ce37ddbcc4c55bebdbe29597a1aee-.webp","/uploads/wp/2026/08/3f3da0c3afe74a09b85eeb66ce7dbc4a-.webp","/uploads/wp/2026/08/41a14cef28f146ab9af5b6ea5413738e-.webp","/uploads/wp/2026/08/50a76f74ddbf4ef296aca862b3ed404d-.webp"]',
  '["Experience the pinnacle of track-focused engineering with this breathtaking 2024 Porsche 718 Cayman GT4 RS. Born from motorsport heritage, this mid-engine marvel delivers an astonishing 625 HP from its naturally aspirated flat-six, paired with a rapid-shifting automatic transmission for instantaneous throttle response. The chassis, honed with adaptive suspension and precision steering, offers a visceral, connected drive that few cars can match. Inside, the driver-centric cockpit combines race-bred materials with everyday usability, featuring premium leather appointments and fully adjustable, climate-controlled seating. Every surface, from the sculpted carbon-fiber accents to the flawless exterior finish, reflects Porsche’s uncompromising commitment to quality. With delivery mileage only and a full factory warranty, this GT4 RS is a rare opportunity to own a true modern classic—a car that rewrites the rules of what a sports coupe can be."]', '[{"title":"Performance","detail":"625 HP naturally aspirated flat-six engine with Porsche Active Suspension Management (PASM) for razor-sharp handling and relentless acceleration."},{"title":"Safety","detail":"Porsche Stability Management (PSM) with advanced traction control and performance-oriented braking systems for confident, high-speed stopping power."},{"title":"Interior","detail":"Race-inspired cabin with premium leather upholstery, heated and ventilated sport seats, and lightweight door panels for pure driving focus."},{"title":"Climate Control","detail":"Dual-zone automatic climate system with integrated seat heating and cooling for year-round comfort."},{"title":"Audio System","detail":"High-fidelity Bose® surround sound system, delivering crystal-clear audio even at full throttle."},{"title":"Technology","detail":"Porsche Communication Management (PCM) with a high-resolution touchscreen, navigation, smartphone integration, and intuitive voice control."}]', '[{"label":"Body Type","value":"Soft Top Convertible"},{"label":"Doors","value":"2 door"},{"label":"Seating Capacity","value":"5"},{"label":"Exterior Color","value":"Slate Grey"},{"label":"Interior Color","value":"Two-tone: Black and Beige/Chalk"},{"label":"Warranty","value":"Yes"},{"label":"Trim","value":"Cayman GT4 RS"},{"label":"Steering Side","value":"Left Hand"},{"label":"Seller type","value":"Dealer"},{"label":"Target Market","value":"UAE (can be exported)"},{"label":"No. of Cylinders","value":"6"},{"label":"Year","value":"2024"},{"label":"Make","value":"PORSCHE 718 CAYMAN"},{"label":"Transmission","value":"Automatic"},{"label":"Fuel Type","value":"Petrol"},{"label":"Horsepower","value":"600 - 699 HP"}]', 50, '2026-08-17 10:11:31'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5617', 'porsche-boxster-s', 'Porsche Boxster S', '2014 Model | Porsche Boxster Spyder', 'Porsche', 'Boxster S', 2014,
  'coupe', 'available', 0, 79500, 'AED 1,240/mo',
  0, 'GCC Specs', 'Spyder', 'Automatic', 'Dark Blue',
  'Bright Red', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/08/7006192f02be466ebea9ab4957c8e02e-1.webp', '["/uploads/wp/2026/08/7006192f02be466ebea9ab4957c8e02e-1.webp","/uploads/wp/2026/08/4b6bee10865d4725a58f65fa02736fc0-.webp","/uploads/wp/2026/08/8abcf844a5b1484a9c01d3a29d727aad-.webp","/uploads/wp/2026/08/f45f8adba4e744b7bad8504eaab47b82-.webp"]',
  '["This exhilarating 2014 Porsche Boxster Spyder is the ultimate expression of open-top driving pleasure. Powered by a potent 2000–2499 cc engine delivering 300–399 HP with responsive automatic transmission, this roadster delivers breathtaking performance and razor-sharp handling. The meticulously crafted interior features premium materials and driver-centric technology, creating an immersive cockpit for pure driving enthusiasts. Finished in immaculate condition with low mileage, this Boxster Spyder has been carefully maintained to Porsche\'s highest standards. Every component has been inspected to ensure uncompromising performance. This is the ultimate sports car for those who crave the thrill of the open road."]', '[{"title":"Performance","detail":"Potent 2000–2499 cc petrol engine delivering 300–399 HP with smooth automatic transmission, offering exhilarating acceleration and precise handling for an unmatched driving experience."},{"title":"Safety","detail":"Advanced Porsche safety systems including stability control, multiple airbags, and performance-oriented braking, ensuring confident and secure driving in all conditions."},{"title":"Interior","detail":"Driver-focused cabin featuring premium leather upholstery with heated and ventilated seats, combining sporty elegance with exceptional comfort for every journey."},{"title":"Climate Control","detail":"Intelligent dual-zone automatic climate control system with seat heating and cooling functions, ensuring personalized comfort whether the roof is up or down."},{"title":"Audio System","detail":"High-fidelity premium sound system with strategically positioned speakers, delivering crystal-clear audio even with the top down for an immersive listening experience."},{"title":"Technology","detail":"Advanced Porsche Communication Management with intuitive touchscreen display, seamless smartphone integration, and performance telemetry, keeping you connected and informed on every drive."}]', '[{"label":"Body Type","value":"Soft Top Convertible"},{"label":"Doors","value":"2 door"},{"label":"Seating Capacity","value":"2 Seater"},{"label":"Exterior Color","value":"Dark Blue"},{"label":"Interior Color","value":"Bright Red"},{"label":"Warranty","value":"Does not apply"},{"label":"Steering Side","value":"Left Hand"},{"label":"Seller type","value":"Dealer"},{"label":"Target Market","value":"UAE (can be exported)"},{"label":"Trim","value":"Spyder"},{"label":"No. of Cylinders","value":"4"},{"label":"Year","value":"2014"},{"label":"Make","value":"PORSCHE BOXSTER S"},{"label":"Transmission","value":"Automatic"},{"label":"Fuel Type","value":"Petrol"},{"label":"Engine","value":"2000 - 2499 cc"},{"label":"Horsepower","value":"300 - 399 HP"}]', 50, '2026-08-17 10:16:18'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5622', 'porsche-macan', 'Porsche Macan', 'PORSCHE MACAN 2017 GCC', 'Porsche', 'Macan', 2017,
  'suv', 'available', 0, 79500, 'AED 1,240/mo',
  0, 'GCC Specs', 'Standard', 'Automatic', 'Deep Red',
  'Black', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/08/WhatsApp-Image-2026-06-30-at-1.23.20-PM.jpeg', '["/uploads/wp/2026/08/WhatsApp-Image-2026-06-30-at-1.23.20-PM.jpeg","/uploads/wp/2026/08/New-Project-4.webp","/uploads/wp/2026/08/WhatsApp-Image-2026-06-30-at-1.23.21-PM-2.jpeg","/uploads/wp/2026/08/WhatsApp-Image-2026-06-30-at-1.23.19-PM.jpeg"]',
  '["This stunning 2017 Porsche Macan Standard is the perfect entry point into the world of Porsche luxury and performance. Powered by a responsive 1500–1999 cc engine delivering 300–399 HP, this compact SUV combines athletic agility with everyday practicality. The meticulously crafted interior features premium materials and driver-focused technology, creating an engaging environment for every journey. Finished in immaculate condition with low mileage, this Macan has been carefully maintained to Porsche\'s exacting standards. Every detail has been inspected to ensure peak performance and reliability. This is the ultimate sporty SUV for those who demand driving excitement without compromise."]', '[{"title":"Performance","detail":"Responsive 1500–1999 cc petrol engine delivering 300–399 HP with smooth automatic transmission, offering agile handling and exhilarating acceleration for a truly sporty SUV experience."},{"title":"Safety","detail":"Comprehensive Porsche safety systems including advanced stability control, multiple airbags, and intelligent braking assistance, ensuring confident and secure driving in all conditions."},{"title":"Interior","detail":"Luxuriously appointed cabin with premium leather upholstery, featuring heated and ventilated seats that provide exceptional comfort and support for both driver and passengers."},{"title":"Climate Control","detail":"Sophisticated dual-zone automatic climate control system with seat heating and cooling functions, delivering personalized comfort for every occupant regardless of outside temperature."},{"title":"Audio System","detail":"High-performance premium sound system with strategically placed speakers, delivering rich, immersive audio quality for an elevated in-car entertainment experience."},{"title":"Technology","detail":"Advanced Porsche Communication Management with intuitive touchscreen display, seamless smartphone integration, and intelligent navigation, keeping you connected and informed on every adventure."}]', '[{"label":"Body Type","value":"SUV"},{"label":"Doors","value":"4 door"},{"label":"Seating Capacity","value":"5 Seater"},{"label":"Exterior Color","value":"Deep Red"},{"label":"Interior Color","value":"Black"},{"label":"Warranty","value":"Does not apply"},{"label":"Seller type","value":"Dealer"},{"label":"Target Market","value":"UAE (can be exported)"},{"label":"Trim","value":"Standard"},{"label":"No. of Cylinders","value":"4"},{"label":"Year","value":"2017"},{"label":"Make","value":"PORSCHE MACAN"},{"label":"Transmission","value":"Automatic"},{"label":"Fuel Type","value":"Petrol"},{"label":"Engine","value":"1500 - 1999 cc"},{"label":"Horsepower","value":"300 - 399 HP"}]', 50, '2026-08-17 10:25:44'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5627', 'porsche-panamera', 'Porsche Panamera', 'Porsche Panamera S 2012', 'Porsche', 'Panamera', 2012,
  'sedan', 'available', 0, 35500, 'AED 560/mo',
  0, 'GCC Specs', 'Porsche Panamera S 2012', 'Automatic', 'Metallic Gold / Bronze',
  'Light Beige / Cream (often called Luxor Beige)', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/08/41ed52b041064f45b75aa5f30634471b-.webp', '["/uploads/wp/2026/08/41ed52b041064f45b75aa5f30634471b-.webp","/uploads/wp/2026/08/New-Project-5.webp","/uploads/wp/2026/08/4e6c7f027fba454a914e596e043a344d-.webp","/uploads/wp/2026/08/fdf18e3980784ab1bf5e365a4057c8f8-.webp"]',
  '["This 2012 Porsche Panamera S combines luxury, performance, and everyday driving comfort in one exceptional package. Powered by a hybrid engine with 400–499 HP and paired with an automatic transmission, it delivers a smooth and powerful driving experience. With its premium interior, advanced features, and distinctive Porsche styling, this Panamera offers both comfort and sporty performance."]', '[{"title":"Performance","detail":"Powerful 2500–2999 cc hybrid engine delivering 400–499 HP with seamless automatic transmission, offering exhilarating acceleration and exceptional fuel efficiency for a dynamic driving experience."},{"title":"Safety","detail":"Comprehensive Porsche safety suite featuring advanced stability control, multiple airbags, and intelligent braking systems, ensuring confidence and security in every driving condition."},{"title":"Interior","detail":"Luxurious cabin adorned with premium leather upholstery, featuring heated and ventilated seats with ergonomic support, creating an indulgent environment for both driver and passengers."},{"title":"Climate Control","detail":"Sophisticated dual-zone automatic climate control system with seat heating and cooling functions, ensuring personalized comfort for all occupants regardless of weather conditions."},{"title":"Audio System","detail":"High-fidelity premium sound system with strategically positioned speakers, delivering crystal-clear audio reproduction for an immersive in-car entertainment experience."},{"title":"Technology","detail":"Advanced Porsche Communication Management with intuitive touchscreen display, seamless smartphone connectivity, and intelligent navigation, keeping you connected and informed on every journey."}]', '[{"label":"Body Type","value":"Hatchback"},{"label":"Doors","value":"5+ doors"},{"label":"Seating Capacity","value":"4 Seater"},{"label":"Exterior Color","value":"Metallic Gold / Bronze"},{"label":"Interior Color","value":"Light Beige / Cream (often called Luxor Beige)"},{"label":"Warranty","value":"No"},{"label":"Target Market","value":"UAE (can be exported)"},{"label":"Seller type","value":"Dealer"},{"label":"No. of Cylinders","value":"6"},{"label":"Year","value":"2012"},{"label":"Make","value":"PORSCHE PANAMERA"},{"label":"Transmission","value":"Automatic"},{"label":"Fuel Type","value":"Hybrid"},{"label":"Engine","value":"2500 - 2999 cc"},{"label":"Horsepower","value":"400 - 499 HP"}]', 50, '2026-08-17 10:31:25'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5632', 'toyota-prado', 'Toyota Prado', '2012 TXL | GCC Specs', 'Toyota', 'Prado', 2012,
  'suv', 'available', 0, 59500, 'AED 930/mo',
  0, 'GCC Specs', 'EXR', 'Automatic', 'Beige / Tan',
  'Gray / Metallic Gray', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/08/91aa1d5a6c2d453db37855d6ba22c8f5-.webp', '["/uploads/wp/2026/08/91aa1d5a6c2d453db37855d6ba22c8f5-.webp","/uploads/wp/2026/08/New-Project-6.webp","/uploads/wp/2026/08/1ff88728cf56407cbd6f537c66a7064d-.webp","/uploads/wp/2026/08/fa72c2694a1a4cda81aedf5ad8e74665-.webp"]',
  '["This exceptional 2012 Toyota Prado TXL | GCC Specs is a perfect blend of rugged capability, premium comfort, and legendary Toyota reliability. Powered by a robust 4.0L V6 engine delivering around 271 HP, this SUV offers impressive performance and off-road capability, paired with a smooth automatic transmission.","The well-maintained TXL interior provides a comfortable and spacious cabin with premium features and advanced convenience technology, making it ideal for both daily city driving and long-distance journeys. With its GCC specifications and carefully maintained condition, this Prado TXL is well-equipped to handle both urban roads and demanding desert adventures.","Every component has been carefully inspected to ensure dependable performance and lasting reliability. For drivers looking for a capable, comfortable, and premium SUV with proven Toyota durability, this 2012 Toyota Prado TXL | GCC Specs is an excellent choice."]', '[{"title":"Performance","detail":"Powerful 4000+ cc V6 engine delivering robust torque and smooth automatic transmission, engineered for exceptional off-road capability and reliable on-road cruising."},{"title":"Safety","detail":"Equipped with Toyota\'s advanced safety suite, including pre-collision warning, lane departure alert, and multiple airbags for complete peace of mind on any terrain."},{"title":"Interior","detail":"Spacious and durable cabin featuring premium fabric or leather upholstery, designed for maximum comfort during long journeys with ample legroom and ergonomic seating."},{"title":"Climate Control","detail":"Automatic climate control system with rear ventilation, ensuring optimal cooling for all passengers even in the harshest desert heat."},{"title":"Audio System","detail":"High-quality sound system with multiple speakers and intuitive controls, delivering clear audio entertainment for every drive."},{"title":"Technology","detail":"User-friendly infotainment display with Bluetooth connectivity, navigation, and multi-information display, keeping you connected and informed throughout your adventure."}]', '[{"label":"Body Type","value":"SUV"},{"label":"Doors","value":"5+ doors"},{"label":"Seating Capacity","value":"7 Seater"},{"label":"Exterior Color","value":"Beige / Tan"},{"label":"Interior Color","value":"Gray / Metallic Gray"},{"label":"Warranty","value":"No"},{"label":"Steering Side","value":"Left Hand"},{"label":"Seller type","value":"Dealer"},{"label":"Target Market","value":"UAE (can be exported)"},{"label":"Trim","value":"EXR"},{"label":"Year","value":"2012"},{"label":"Make","value":"TOYOTA PRADO"},{"label":"Transmission","value":"Automatic"},{"label":"Fuel Type","value":"Petrol"},{"label":"Engine","value":"4000+ cc"},{"label":"Horsepower","value":"200 - 299 HP"}]', 50, '2026-08-17 10:36:13'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5669', 'jetour-x50-luxury', 'Jetour X50', 'Luxury', 'Jetour', 'X50', 2026,
  'suv', 'available', 0, 63000, 'AED 990/mo',
  18000, 'GCC Specs', 'Luxury', 'Automatic', '',
  '', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/09/02c36402d9ee445fa90c480f7ed2ceeb-.webp', '["/uploads/wp/2026/09/02c36402d9ee445fa90c480f7ed2ceeb-.webp","/uploads/wp/2026/09/9df4ee5facfe49ebbaa11c4a734c48f9-.webp","/uploads/wp/2026/09/7021f43ad1ce4094b3d412875b64ac84-.webp","/uploads/wp/2026/09/ffa97fbdd82e4d07bb313de95f43b6be-.webp"]',
  '["The Jetour X50 Luxury is a 2026 GCC-spec SUV with only 18,000 km. Finished in a striking Black Edition, this premium-trim model comes with a petrol engine, automatic transmission, and a practical 5-seater interior. The vehicle is under warranty, has had a single owner from new, and comes with PPF. With its modern features, comfortable interior, and city-friendly design, the Jetour X50 is an excellent choice for everyday driving."]', '[{"title":"360 Camera","detail":"360-degree camera for easier parking and maneuvering."},{"title":"ABS & Brake Assist","detail":"Anti-Lock Brakes and Brake Assist for improved braking control."},{"title":"Cruise Control","detail":"Helps maintain a consistent speed during longer drives."},{"title":"Electronic Stability Control","detail":"Helps maintain vehicle stability during driving."},{"title":"Hill Assist & Hill Descent Control","detail":"Provides additional control when driving on slopes."},{"title":"Parking Sensors & TPMS","detail":"Front parking sensors and tyre pressure monitoring for added convenience and safety."}]', '[{"label":"Make & Model","value":"Jetour X50 Luxury"},{"label":"Year","value":"2026"},{"label":"Mileage","value":"18,000 km"},{"label":"Engine Capacity","value":"1500 - 1999 cc"},{"label":"Fuel Type","value":"Petrol"},{"label":"Transmission","value":"Automatic Transmission"},{"label":"Horsepower","value":"100 - 199 HP"},{"label":"Body Type","value":"SUV"},{"label":"Seating Capacity","value":"5 Seater"},{"label":"Exterior / Interior Color","value":"Black / Black"},{"label":"Steering Side","value":"GCC Specs"}]', 50, '2026-09-03 11:22:20'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5680', 'jeep-wrangler-sport', 'Jeep Wrangler', 'Sport', 'Jeep', 'Wrangler', 2013,
  'suv', 'sold', 0, 0, '',
  64500, 'GCC Specs', 'Sport', 'Manual', 'White',
  'Black', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/09/37b1e45ec16b4ab3863969cb236b3259-.webp', '["/uploads/wp/2026/09/37b1e45ec16b4ab3863969cb236b3259-.webp","/uploads/wp/2026/09/58f1d7886869413b8ae59f167b96b97a-.webp","/uploads/wp/2026/09/4ac9e32b6b624ea4811fd8397e095fd1-.webp","/uploads/wp/2026/09/38d1d1cea48c4113b95db20f302138de-.webp"]',
  '["The 2013 Jeep Wrangler Sport is a well-maintained GCC-spec SUV with 64,500 km. Powered by a V6 3.6-liter petrol engine with a manual transmission, this Wrangler features a supercharged upgrade that is RTA approved. It comes equipped with a 3-inch lift kit, off-road Method rims and tyres, and 2023 tyres. The vehicle is personally driven, recently polished, and ready for its next owner. It has no paint and no accident history."]', '[{"title":"Supercharged Upgrade","detail":"RTA-approved supercharged upgrade for enhanced performance."},{"title":"V6 3.6L Engine","detail":"Powered by a V6 3.6-liter petrol engine."},{"title":"3-Inch Lift Kit","detail":"Equipped with a 3-inch lift kit for an elevated stance."},{"title":"Off-Road Rims & Tyres","detail":"Fitted with Method rims and off-road tyres."},{"title":"Manual Transmission","detail":"Manual gearbox for a more engaging driving experience."},{"title":"2023 Tyres","detail":"Comes with 2023 tyres for confident driving."}]', '[{"label":"Make & Model","value":"Jeep Wrangler Sport"},{"label":"Year","value":"2013"},{"label":"Mileage","value":"64,500 km"},{"label":"Engine Capacity","value":"3500 - 3999 cc"},{"label":"Engine","value":"V6 3.6 Liter"},{"label":"Fuel Type","value":"Petrol"},{"label":"Transmission","value":"Manual Transmission"},{"label":"Horsepower","value":"200 - 299 HP"},{"label":"Body Type","value":"SUV"},{"label":"Seating Capacity","value":"5 Seater"},{"label":"Exterior Color","value":"White"},{"label":"Interior Color","value":"Black"},{"label":"Steering Side","value":"Left Hand"},{"label":"Region","value":"GCC Specs"}]', 50, '2026-09-03 11:42:01'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5691', 'baw-212-t01', 'BAW 212 T01', 'Adventurer', 'BAW', '212 T01', 2026,
  'suv', 'sold', 0, 0, '',
  69, 'GCC Specs', 'Adventurer', 'Automatic', 'Black',
  'Black', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/09/0e8d2655b74749a490bb7d99658b0114-.webp', '["/uploads/wp/2026/09/0e8d2655b74749a490bb7d99658b0114-.webp","/uploads/wp/2026/09/381a69c58d8e4cbd829a38963fa7cd50-.webp","/uploads/wp/2026/09/1516c0237dd84fd79bbfde275ec41f6a-.webp","/uploads/wp/2026/09/7c9da754a5514966b867254bffa37201-.webp"]',
  '["The 2026 BAW 212 T01 Adventurer is a brand-new GCC-spec off-roader with only 69 km delivery mileage. Finished in Black on Black, this Adventurer trim comes with a 2.0-liter 4-cylinder petrol engine and automatic transmission. The vehicle is under warranty and includes a service pack as per the dealership. It comes with 2 keys and 2025 tyres."]', '[{"title":"Brand New Condition","detail":"Brand-new vehicle with only 69 km delivery mileage."},{"title":"GCC Specifications","detail":"GCC-spec vehicle suitable for the UAE market."},{"title":"GCC-spec vehicle suitable for the UAE market.","detail":"Equipped with a 2.0-liter 4-cylinder petrol engine."},{"title":"Automatic Transmission","detail":"Smooth and convenient automatic transmission."},{"title":"Warranty & Service Pack","detail":"Under warranty with service pack as per dealership."},{"title":"Off-Road Design","detail":"Adventurer trim designed for off-road driving and adventure."}]', '[{"label":"Make & Model","value":"BAW 212 T01 Adventurer"},{"label":"Year","value":"2026"},{"label":"Mileage","value":"69 km"},{"label":"Engine Capacity","value":"2000 - 2499 cc"},{"label":"Engine","value":"2.0 Liter 4-Cylinder"},{"label":"Fuel Type","value":"Petrol"},{"label":"Transmission","value":"Automatic"},{"label":"Horsepower","value":"200 - 299 HP"},{"label":"Body Type","value":"SUV"},{"label":"Seating Capacity","value":"5 Seater"},{"label":"Exterior Color","value":"Black"},{"label":"Interior Color","value":"Black"},{"label":"Steering Side","value":"Left Hand"},{"label":"Region","value":"GCC Specs"}]', 50, '2026-09-03 12:27:44'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5704', 'mg-hs-trophy', 'MG HS', 'Trophy', 'MG', 'HS', 2023,
  'suv', 'sold', 0, 0, '',
  63000, 'GCC Specs', 'Trophy', 'Automatic', 'Black',
  'Red', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/09/1a6ebf4ade904d8f87869fef5fbf8892-.webp', '["/uploads/wp/2026/09/1a6ebf4ade904d8f87869fef5fbf8892-.webp","/uploads/wp/2026/09/ffb9f1673d9a43b58df00607bc0e5d84-.webp","/uploads/wp/2026/09/e532fed7ca3241e9a59fa8f21af3f531-.webp","/uploads/wp/2026/09/9a68feea028c4cefa4450a852d9730b7-.webp"]',
  '["The 2023 MG HS Trophy is a GCC-spec SUV with 63,000 km and a full-options Trophy Edition specification. It is powered by a 2.0-liter turbo petrol engine with AWD and automatic transmission. The vehicle has a full service history with the MG Dubai dealership up to 40,000 km, followed by servicing outside the dealership. It has no paint and no accident history and is clean and well maintained. The car comes with 2 keys and 2025 tyres and has recently received full detailing, making it ready for the new buyer."]', '[{"title":"Air Conditioning","detail":"Provides comfortable cabin cooling for everyday driving."},{"title":"Ambient Interior Lighting","detail":"Adds ambient lighting to enhance the interior experience."},{"title":"Leather Seats","detail":"Premium leather seating for added comfort."},{"title":"Keyless Entry","detail":"Allows convenient vehicle access without manually using the key."},{"title":"Automatic Climate Control","detail":"Helps maintain a comfortable cabin temperature automatically."},{"title":"Airbags & Safety","detail":"Equipped with airbags and essential safety features for added protection."}]', '[{"label":"Make & Model","value":"MG HS Trophy"},{"label":"Year","value":"2023"},{"label":"Mileage","value":"63,000 km"},{"label":"Engine Capacity","value":"2000 - 2499 cc"},{"label":"Engine","value":"2.0 Liter Turbo"},{"label":"Fuel Type","value":"Petrol"},{"label":"Transmission","value":"Automatic"},{"label":"Horsepower","value":"100 - 199 HP"},{"label":"Body Type","value":"SUV"},{"label":"Seating Capacity","value":"5 Seater"},{"label":"Exterior Color","value":"Black"},{"label":"Interior Color","value":"Red"},{"label":"Steering Side","value":"Left Hand"},{"label":"Region","value":"GCC Specs"}]', 50, '2026-09-03 12:55:14'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5719', 'nissan-patrol-se-platinum', 'Nissan Patrol', 'SE Platinum', 'Nissan', 'Patrol', 2017,
  'suv', 'sold', 0, 0, '',
  185500, 'GCC Specs', 'SE Platinum', 'Automatic', '',
  '', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/09/fa9f52e5e3ec4f98b0e901d6f0af8605-.webp', '["/uploads/wp/2026/09/fa9f52e5e3ec4f98b0e901d6f0af8605-.webp","/uploads/wp/2026/09/dc17b525f971439ab08eed3093bbafaa-.webp","/uploads/wp/2026/09/35f3bb4425284f278340c5d6b1c57e2f-.webp","/uploads/wp/2026/09/35014fc05b544bf19968c9a38a8460c4-.webp"]',
  '["The 2017 Nissan Patrol SE Platinum is a well-maintained GCC-spec SUV with 185,500 km. Powered by a V6 4.0-liter petrol engine with automatic transmission, this full-options Platinum model features leather seats, big rims, 360-degree cameras, a sunroof, Alcantara roof lining, and rear DVD screens. The vehicle has a full service history with Nissan up to 120,000 km, followed by a contract with Dynatrade. All coils and plugs have recently been serviced, along with full detailing. The vehicle comes with 2 keys and 2023 tyres and is ready to drive."]', '[{"title":"360° Camera","detail":"Provides an all-around view for easier parking and maneuvering."},{"title":"Leather Seats","detail":"Premium leather seating for enhanced comfort."},{"title":"Sunroof","detail":"Provides an open and spacious cabin experience."},{"title":"Rear DVD Screens","detail":"Rear entertainment screens for passenger convenience."},{"title":"Memory Seats","detail":"Allows convenient adjustment and recall of preferred seating positions."},{"title":"Automatic Climate Control","detail":"Maintains a comfortable cabin temperature automatically."}]', '[{"label":"Make & Model","value":"Nissan Patrol SE Platinum"},{"label":"Year","value":"2017"},{"label":"Mileage","value":"185,500 km"},{"label":"Engine Capacity","value":"4000+ cc"},{"label":"Engine","value":"V6 4.0 Liter"},{"label":"Fuel Type","value":"Petrol"},{"label":"Transmission","value":"Automatic"},{"label":"Horsepower","value":"300 - 399 HP"},{"label":"Body Type","value":"SUV"},{"label":"Seating Capacity","value":"8 Seater"},{"label":"Steering Side","value":"Left Hand"},{"label":"Region","value":"GCC Specs"}]', 50, '2026-09-03 13:14:55'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5738', 'land-rover-range-rover-vogue', 'Land Rover Range Rover', 'VOGUE', 'Land Rover', 'Range Rover', 2018,
  'suv', 'sold', 0, 0, '',
  166500, 'GCC Specs', 'VOGUE', 'Automatic', 'White',
  'Black', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/09/b6caabfc9fa64df1a7e6f9484acdd956-.webp', '["/uploads/wp/2026/09/b6caabfc9fa64df1a7e6f9484acdd956-.webp","/uploads/wp/2026/09/2f3ec974d60c46ac8b705d8cca0123d7-.webp","/uploads/wp/2026/09/52bf6f43a73041439c91506abf70c1f4-.webp","/uploads/wp/2026/09/373fceaad3cd438185663ca421f2122e-.webp"]',
  '["2018 Land Rover Range Rover Vogue, GCC-spec SUV with 166,500 km and full service history. This V6 HSE 3.0L supercharged model comes with full options and has been driven by a single owner from new. The vehicle has no accident history and no known issues, with service records from Al Tayer Motors."]', '[{"title":"Navigation System","detail":"Built-in navigation system"},{"title":"Touchscreen Display","detail":"Touchscreen infotainment display"},{"title":"Premium Sound System","detail":"Premium audio system"},{"title":"Digital Instrument Cluster","detail":"Digital instrument display"},{"title":"Bluetooth & USB","detail":"Bluetooth connectivity and USB ports"},{"title":"Steering Wheel Controls","detail":"Audio controls integrated into steering wheel"}]', '[{"label":"Make & Model","value":"Land Rover Range Rover Vogue"},{"label":"Year","value":"2018"},{"label":"Mileage","value":"166,500 km"},{"label":"Engine Capacity","value":"3.0L"},{"label":"Engine","value":"V6 3.0L Supercharged"},{"label":"Fuel","value":"Petrol"},{"label":"Transmission","value":"Automatic"},{"label":"Horsepower","value":"300–399 HP"},{"label":"Body Type","value":"SUV"},{"label":"Seating Capacity","value":"5 Seater"},{"label":"Exterior Color","value":"White"},{"label":"Interior Color","value":"Black"},{"label":"Steering Side","value":"Left Hand"},{"label":"Region","value":"GCC Specs"},{"label":"Fuel Type","value":"Petrol"}]', 50, '2026-09-04 04:37:49'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5759', 'mitsubishi-pajero-gls', 'Mitsubishi Pajero', 'GLS', 'Mitsubishi', 'Pajero', 2005,
  'suv', 'sold', 0, 0, '',
  346000, 'GCC Specs', 'GLS', 'Automatic', 'Black',
  'Beige', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/09/d523f473d8a34918981f412c67ff0682-.webp', '["/uploads/wp/2026/09/d523f473d8a34918981f412c67ff0682-.webp","/uploads/wp/2026/09/349d9ff0411b4f9ea8684201edb693b7-.webp","/uploads/wp/2026/09/1e888f316f4d4056af3403a551c035b4-.webp","/uploads/wp/2026/09/630f2571cb9843cd8d509fbbcee6cc90-.webp"]',
  '["2005 Mitsubishi Pajero GLS, GCC-spec SUV with 346,000 km and full options. This old-school Pajero has been modified and prepared for off-road use, featuring Method rims, a lift kit, off-road lights and a working 4x4 system. The vehicle comes with 1 key and 2026 tyres. It has passed RTA inspection and has been driven by 2 owners. Some pieces have been recolored for a fresh look. The front leather seat needs repair or replacement, and the sunroof is not working.."]', '[{"title":"Alloy Wheels","detail":"Method rims for an upgraded off-road look"},{"title":"Lift Kit","detail":"Modified suspension with lift kit"},{"title":"Off-Road Lights","detail":"Additional off-road lights installed"},{"title":"4x4 System","detail":"4x4 system works fine"},{"title":"Front Fog Lights","detail":"Front fog lights"},{"title":"Side Steps","detail":"Side steps for easier access"}]', '[{"label":"Make & Model","value":"Mitsubishi Pajero GLS"},{"label":"Year","value":"2005"},{"label":"Mileage","value":"346,000 km"},{"label":"Engine Capacity","value":"Not specified"},{"label":"Engine","value":"6-Cylinder Petrol"},{"label":"Fuel","value":"Petrol"},{"label":"Transmission","value":"Automatic"},{"label":"Horsepower","value":"100–199 HP"},{"label":"Body Type","value":"SUV"},{"label":"Seating Capacity","value":"7 Seater"},{"label":"Exterior Color","value":"Black"},{"label":"Interior Color","value":"Beige"},{"label":"Steering Side","value":"Left Hand"},{"label":"Region","value":"GCC Specs"},{"label":"Fuel Type","value":"Petrol"}]', 50, '2026-09-04 05:12:22'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5770', 'mitsubishi-pajero-gls-top-line', 'Mitsubishi Pajero', 'GLS TOP LINE', 'Mitsubishi', 'Pajero', 2020,
  'suv', 'sold', 0, 0, '',
  118000, 'GCC Specs', 'GLS Top Line', 'Automatic', 'White',
  'Beige', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/09/f140721fd23b4af9bc9ae5f03011d58b-.webp', '["/uploads/wp/2026/09/f140721fd23b4af9bc9ae5f03011d58b-.webp","/uploads/wp/2026/09/6045ec653574446e88c1afe38dd92f24-.webp","/uploads/wp/2026/09/90ca5ef766444008902ee6f5219aacd0-.webp","/uploads/wp/2026/09/7d18b2a81fea4f8e84f17dddd76215a3-.webp"]',
  '["2020 Mitsubishi Pajero GLS Top Line, GCC-spec SUV with 118,000 km. This 3.8L V6 model comes with full options, 5 doors and 7 seats. The vehicle is well maintained with partial service history from Al Habtoor Motors Abu Dhabi followed by Cars24. It comes with 2 keys and 2024 tyres. The vehicle has no accident history and no paint, while the rear bumper was changed at the agency."]', '[{"title":"4 Wheel Drive","detail":"4WD capability for versatile driving"},{"title":"ABS","detail":"Anti-Lock Braking System"},{"title":"Brake Assist","detail":"Brake Assist for enhanced braking"},{"title":"Cruise Control","detail":"Convenient highway driving"},{"title":"Electronic Stability Control","detail":"Improved vehicle stability and control"},{"title":"Rear View Camera","detail":"Rear camera for easier parking"}]', '[{"label":"Make & Model","value":"Mitsubishi Pajero GLS Top Line"},{"label":"Year","value":"2020"},{"label":"Mileage","value":"118,000"},{"label":"Engine Capacity","value":"3.8L"},{"label":"Engine","value":"V6 3.8 Liter"},{"label":"Fuel","value":"Petrol"},{"label":"Transmission","value":"Automatic"},{"label":"Horsepower","value":"100–199 HP"},{"label":"Body Type","value":"SUV"},{"label":"Seating Capacity","value":"7 Seater"},{"label":"Exterior Color","value":"White"},{"label":"Interior Color","value":"Beige"},{"label":"Trim","value":"GLS Top Line"},{"label":"Seller Type","value":"Dealer"},{"label":"Warranty","value":"No"},{"label":"Steering Side","value":"Left Hand"},{"label":"Region","value":"GCC Specs"},{"label":"Fuel Type","value":"Petrol"}]', 50, '2026-09-04 05:32:29'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5779', 'honda-accord-lx-sport', 'Honda Accord', 'LX SPORT', 'Honda', 'Accord', 2016,
  'sedan', 'sold', 0, 0, '',
  146000, 'GCC Specs', 'LX SPORT', 'Automatic', 'White',
  'Beige', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/09/845e07eeee7e47088c00314f8dbcd82f-.webp', '["/uploads/wp/2026/09/845e07eeee7e47088c00314f8dbcd82f-.webp","/uploads/wp/2026/09/e056af2fd23543fba6de8ed67ea9a513-.webp","/uploads/wp/2026/09/09cde53b3af04f7f974cad1699c02015-.webp","/uploads/wp/2026/09/6213170093bb44778c0b884690a51ee0-.webp"]',
  '["2016 Honda Accord LX Sport, GCC-spec sedan with 146,000 km and full options. Powered by a 3.5L V6 petrol engine with automatic transmission, this 4-door Accord features leather seats and a sunroof. The vehicle is very well maintained with partly documented service history from Al-Futtaim and a normal garage. It has been driven by 2 owners, with the first owner in Abu Dhabi and the second in Dubai. The car has no major accident history, with 3 online accident records related to scratches and the rear bumper."]', '[{"title":"Anti-Lock Brakes (ABS)","detail":"Anti-lock braking system for improved braking control"},{"title":"Brake Assist","detail":"Brake assistance for emergency braking"},{"title":"Cruise Control","detail":"Convenient cruising on highways"},{"title":"Electronic Stability Control","detail":"Helps maintain vehicle stability"},{"title":"Rear View Camera","detail":"Rear camera for easier parking and reversing"},{"title":"Traction Control","detail":"Helps maintain traction and control"}]', '[{"label":"Make & Model","value":"Honda Accord LX Sport"},{"label":"Year","value":"2016"},{"label":"Mileage","value":"146,000 km"},{"label":"Engine Capacity","value":"3.5L"},{"label":"Engine","value":"V6 3.5 Liter"},{"label":"Fuel","value":"Petrol"},{"label":"Transmission","value":"Automatic"},{"label":"Horsepower","value":"200–299 HP"},{"label":"Body Type","value":"Sedan"},{"label":"Seating Capacity","value":"5 Seater"},{"label":"Exterior Color","value":"White"},{"label":"Interior Color","value":"Beige"},{"label":"Steering Side","value":"Left Hand"},{"label":"Region","value":"GCC Specs"},{"label":"Fuel Type","value":"Petrol"}]', 50, '2026-09-04 05:57:08'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5786', 'honda-pilot-ex', 'Honda Pilot', 'EX', 'Honda', 'Pilot', 2019,
  'suv', 'sold', 0, 0, '',
  141021, 'GCC Specs', 'EX', 'Automatic', 'White',
  'Beige', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/09/7f6b98f7538d43b2849c2fd0d1589ee9-.webp', '["/uploads/wp/2026/09/7f6b98f7538d43b2849c2fd0d1589ee9-.webp","/uploads/wp/2026/09/4bbb07549eba4a099f776ddecb7b421d-.webp","/uploads/wp/2026/09/46a9a3c0b4474fb9a8c76c4d2e5056d6-.webp","/uploads/wp/2026/09/bd6e4453990e4829b6ae27795fa6402e-.webp"]',
  '["The 2019 Honda Pilot EX is a GCC-spec SUV with 141,021 km, powered by a V6 3.5-liter petrol engine with automatic transmission. This spacious 8-seater is very well maintained and currently has no known issues. Recent maintenance includes engine and gear mounts. The vehicle has minor touching on the bumpers and has been polished for the new owner. It comes with 1 key, 2025 tyres, and a 2WD configuration."]', '[{"title":"Anti-Lock Brakes (ABS)","detail":"Enhanced braking control"},{"title":"All Wheel Drive","detail":"Listed feature"},{"title":"Brake Assist (BA)","detail":"Assists during emergency braking"},{"title":"Blind Spot Monitor","detail":"Helps monitor blind spots"},{"title":"Cruise Control","detail":"Maintains a set cruising speed"},{"title":"Electronic Stability Control","detail":"Improves vehicle stability"}]', '[{"label":"Make & Model","value":"Honda Pilot EX"},{"label":"Year","value":"2019"},{"label":"Mileage","value":"141,021 km"},{"label":"Engine Capacity","value":"3.5 Liter"},{"label":"Engine","value":"V6 3.5 Liter"},{"label":"Fuel Type","value":"Petrol"},{"label":"Transmission","value":"Automatic"},{"label":"Horsepower","value":"200–299 HP"},{"label":"Body Type","value":"SUV"},{"label":"Seating Capacity","value":"8 Seater"},{"label":"Exterior Color","value":"White"},{"label":"Interior Color","value":"Beige"},{"label":"Steering Side","value":"Left Hand"},{"label":"Region","value":"GCC Specs"}]', 50, '2026-09-04 06:09:45'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5793', 'jeep-wrangler-unlimited-sport', 'Jeep Wrangler', 'UNLIMITED SPORT', 'Jeep', 'Wrangler', 2015,
  'suv', 'sold', 0, 0, '',
  128935, 'GCC Specs', 'UNLIMITED SPORT', 'Automatic', 'Yellow',
  'Black', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/09/25a23fbdecc34c8fb21129ac045b095d-.webp', '["/uploads/wp/2026/09/25a23fbdecc34c8fb21129ac045b095d-.webp","/uploads/wp/2026/09/d60b511a7d624583965308d65aaca6dd-.webp","/uploads/wp/2026/09/7759890d12264356a1e4106661b1a193-.webp","/uploads/wp/2026/09/69202f3d6fc347c880ce0af6702a844b-.webp"]',
  '["The 2015 Jeep Wrangler Unlimited Sport is a GCC-spec SUV with 128,935 km, powered by a V6 3.6-liter petrol engine with automatic transmission. This 4-door, 5-seater Wrangler is very well maintained and comes with off-road Method rims and tyres, plus a roof rail with stairs. It has a full service history with Jeepers, with the last service completed at 122,335 km and the upcoming service due at 132,335 km."]', '[{"title":"4 Wheel Drive","detail":"Provides enhanced off-road capability"},{"title":"Alarm / Anti-Theft System","detail":"Added vehicle security"},{"title":"Anti-Lock Brakes (ABS)","detail":"Improves braking control"},{"title":"Brake Assist (BA)","detail":"Assists during emergency braking"},{"title":"Cruise Control","detail":"Maintains a set cruising speed"},{"title":"Electronic Stability Control","detail":"Helps maintain vehicle stability"},{"title":"Hill Assist","detail":"Supports controlled hill starts"},{"title":"Hill Descent Control","detail":"Assists with controlled downhill driving"}]', '[{"label":"Make & Model","value":"Jeep Wrangler Unlimited Sport"},{"label":"Year","value":"2015"},{"label":"Mileage","value":"128,935"},{"label":"Engine Capacity","value":"3.6 Liter"},{"label":"Engine","value":"V6 3.6 Liter"},{"label":"Fuel Type","value":"Petrol"},{"label":"Transmission","value":"Automatic"},{"label":"Horsepower","value":"200–299 HP"},{"label":"Body Type","value":"SUV"},{"label":"Seating Capacity","value":"5 Seater"},{"label":"Exterior Color","value":"Yellow"},{"label":"Interior Color","value":"Black"},{"label":"Steering Side","value":"Left Hand"},{"label":"Region","value":"GCC Specs"}]', 50, '2026-09-04 06:25:33'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5803', 'honda-civic-sport', 'Honda Civic', 'SPORT', 'Honda', 'Civic', 2020,
  'sedan', 'sold', 0, 0, '',
  75000, 'Canadian Specs', 'SPORT', 'Automatic', 'Blue',
  'Black', 'Al Quoz, Dubai', 'Canadian Specs', '/uploads/wp/2026/09/449af2798d7342b0b6d116f1b3a613b1-.webp', '["/uploads/wp/2026/09/449af2798d7342b0b6d116f1b3a613b1-.webp","/uploads/wp/2026/09/72cecb409d4941eeb3309366cadc6a50-.webp","/uploads/wp/2026/09/4392142514f140b594ed1568a3d955b2-.webp","/uploads/wp/2026/09/08aadb7ffb614f9c8da4e077859c794d-.webp"]',
  '["2020 Honda Civic Sport with Canadian Specs, 75,000 km, and the original Sport trim. Powered by a 2.0-liter 4-cylinder petrol engine with automatic transmission, this sedan is well maintained and comes with paddle shifters on the steering, original rims, rear camera, touch start, 1 key, and 2023 tyres. It has 4 doors and a 5-seater interior with black upholstery."]', '[{"title":"AM/FM Radio","detail":"Audio entertainment system"},{"title":"Touchscreen Display","detail":"Touchscreen infotainment system"},{"title":"Navigation System","detail":"Built-in navigation"},{"title":"Steering Wheel Audio Controls","detail":"Convenient audio controls"},{"title":"Bluetooth","detail":"Wireless connectivity"},{"title":"Premium Sound System","detail":"Enhanced audio experience"}]', '[{"label":"Make & Model","value":"Honda Civic Sport"},{"label":"Year","value":"2020"},{"label":"Mileage","value":"75,000 km"},{"label":"Engine Capacity","value":"2.0 Liter"},{"label":"Engine","value":"4-Cylinder 2.0 Liter"},{"label":"Fuel","value":"Petrol"},{"label":"Transmission","value":"Automatic"},{"label":"Horsepower","value":"100–199 HP"},{"label":"Body Type","value":"Sedan"},{"label":"Seating Capacity","value":"5 Seater"},{"label":"Exterior Color","value":"Blue"},{"label":"Interior Color","value":"Black"},{"label":"Steering Side","value":"Left Hand"},{"label":"Region","value":"Canadian Specs"},{"label":"Fuel Type","value":"Petrol"}]', 50, '2026-09-04 06:59:27'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5812', 'bmw-5-series-535i-gran-turismo', 'BMW 5-SERIES', '535i GRAN TURISMO', 'BMW', '5-SERIES', 2011,
  'sedan', 'sold', 0, 0, '',
  73500, 'GCC Specs', '535i GRAN TURISMO', 'Automatic', 'Silver',
  'Brown', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/09/be54c86c3ab74d01af232bd8fb3daa05-.webp', '["/uploads/wp/2026/09/be54c86c3ab74d01af232bd8fb3daa05-.webp","/uploads/wp/2026/09/3d6ecac4343e4e1d964ade5a4b7fe0ff-.webp","/uploads/wp/2026/09/7d15a3a60bb844ca99547bfdf8867ddd-.webp","/uploads/wp/2026/09/b2b9023a0ab645f28b0ab3e33cadcb29-.webp"]',
  '["2011 BMW 5-Series 535i Gran Turismo (F07), GCC-spec, with only 73,500 km. This well-maintained GT is powered by a 3.0-liter twin-turbo petrol engine producing 306 HP and comes with automatic transmission. It features the original 535i GT trim, 2 keys, 2024 tyres, and has been recently serviced with an oil filter change for the next 10,000 km. The car has no paint and no accident history, with minor scratches here and there. It is polished and ready to drive."]', '[{"title":"AM/FM Radio","detail":"Audio entertainment system"},{"title":"Navigation System","detail":"Built-in navigation system"},{"title":"Steering Wheel Audio Controls","detail":"Convenient audio controls"},{"title":"Bluetooth","detail":"Wireless connectivity"},{"title":"Premium Sound System","detail":"Enhanced audio experience"},{"title":"CD/DVD Player","detail":"CD/DVD media playback"}]', '[{"label":"Make & Model","value":"BMW 5-Series 535i Gran Turismo"},{"label":"Year","value":"2011"},{"label":"Mileage","value":"73,500 km"},{"label":"Engine Capacity","value":"3.0 Liter"},{"label":"Engine","value":"6-Cylinder 3.0 Liter Twin-Turbo"},{"label":"Fuel","value":"Petrol"},{"label":"Transmission","value":"Automatic"},{"label":"Horsepower","value":"306 HP"},{"label":"Body Type","value":"Sedan"},{"label":"Seating Capacity","value":"5 Seater"},{"label":"Exterior Color","value":"Silver"},{"label":"Interior Color","value":"Brown"},{"label":"Steering Side","value":"Left Hand"},{"label":"Region","value":"GCC Specs"},{"label":"Fuel Type","value":"Petrol"}]', 50, '2026-09-04 07:09:55'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5814', 'toyota-prius-iconic', 'Toyota Prius', 'ICONIC', 'Toyota', 'Prius', 2017,
  'sedan', 'sold', 0, 0, '',
  195600, 'GCC Specs', 'ICONIC', 'Automatic', 'White',
  'Black', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/09/e300e3111fad4952a27b4a5909e6dbbb-.webp', '["/uploads/wp/2026/09/e300e3111fad4952a27b4a5909e6dbbb-.webp","/uploads/wp/2026/09/6103351e395e4d16928ee81ccff9421b-.webp","/uploads/wp/2026/09/6fdec516c9c046ae92167dd14646c2ae-.webp","/uploads/wp/2026/09/ae2b8b0ec9714b93a1bbe5cebf24a959-.webp"]',
  '["2017 Toyota Prius Iconic, GCC-spec sedan with 195,600 km. Hybrid powertrain with automatic transmission, 4-cylinder engine and 5-seater configuration. Personal driven and well maintained, with full options, leather seats and recent full detailing for the new buyer. Full service history was completed at Dynatrade (Toyota) up to 110,000 km, followed by servicing at an outside petrol station. The car has some paint pieces on both sides due to scratches and dents. It is a personally driven car and not a taxi or company vehicle, with the second owner from new."]', '[{"title":"AM/FM Radio","detail":"Built-in AM/FM radio system"},{"title":"Touchscreen Display","detail":"Touchscreen infotainment display"},{"title":"Navigation System","detail":"Integrated navigation system"},{"title":"Bluetooth","detail":"Bluetooth connectivity"},{"title":"Head-Up Display (HUD)","detail":"Head-up display system"},{"title":"Premium Sound System","detail":"Premium audio system"}]', '[{"label":"Make & Model","value":"Toyota Prius Iconic"},{"label":"Year","value":"2017"},{"label":"Mileage","value":"195,600 km"},{"label":"Engine Capacity","value":"2.0 Liter"},{"label":"Engine","value":"4-Cylinder Hybrid"},{"label":"Fuel","value":"Hybrid"},{"label":"Transmission","value":"Automatic"},{"label":"Horsepower","value":"100–199 HP"},{"label":"Body Type","value":"Sedan"},{"label":"Seating","value":"5 Seater"},{"label":"Exterior Color","value":"White"},{"label":"Interior Color","value":"Black"},{"label":"Steering Side","value":"Left Hand"},{"label":"Region","value":"GCC Specs"},{"label":"Fuel Type","value":"Hybrid"}]', 50, '2026-09-04 07:19:12'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-5816', 'nissan-patrol-nismo', 'Nissan Patrol', 'NISMO', 'Nissan', 'Patrol', 2019,
  'suv', 'sold', 0, 0, '',
  160000, 'GCC Specs', 'NISMO', 'Automatic', 'Black',
  'White', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/09/6ef01275771849319cc850ecba6c290a-.webp', '["/uploads/wp/2026/09/6ef01275771849319cc850ecba6c290a-.webp","/uploads/wp/2026/09/9639c9da4eea4104af451579c624943a-.webp","/uploads/wp/2026/09/e3582be6a2e04f9c84be60ad3e95fc7e-.webp"]',
  '["2019 Nissan Patrol Nismo, GCC-spec SUV with 160,000 km. Original Nismo trim with a V8 5.6-liter petrol engine and automatic transmission. The vehicle is well maintained and comes with lots of extra lights and additional equipment. Service history is available up to 120,000 km at Rostamani, followed by servicing outside. Some pieces have been painted due to colour fading. No accident and no known issues. The vehicle has 2 owners from new, with 1 key available as the second key is lost."]', '[{"title":"360 Camera","detail":"360-degree camera system"},{"title":"Anti-Lock Brakes (ABS)","detail":"Anti-lock braking system"},{"title":"All Wheel Drive","detail":"All-wheel drive system"},{"title":"Brake Assist (BA)","detail":"Brake assist for improved braking"},{"title":"Blind Spot Monitor","detail":"Blind spot monitoring system"},{"title":"Cruise Control","detail":"Cruise control system"}]', '[{"label":"Make & Model","value":"Nissan Patrol Nismo"},{"label":"Year","value":"2019"},{"label":"Mileage","value":"160,000 km"},{"label":"Engine Capacity","value":"5.6 Liter"},{"label":"Engine","value":"V8 5.6 Liter"},{"label":"Fuel","value":"Petrol"},{"label":"Transmission","value":"Automatic"},{"label":"Horsepower","value":"400–499 HP"},{"label":"Body Type","value":"SUV"},{"label":"Seating","value":"7 Seater"},{"label":"Exterior Color","value":"Black"},{"label":"Interior Color","value":"White"},{"label":"Steering Side","value":"Left Hand"},{"label":"Region","value":"GCC Specs"},{"label":"Fuel Type","value":"Petrol"}]', 50, '2026-09-04 07:28:15'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-6020', '2015-jeep-grand-cherokee', 'Jeep Grand Cherokee Limited', 'GCC Specs | 3.6L V6 | Full Option | Black Edition', 'Jeep', 'Grand Cherokee Limited', 2015,
  'suv', 'sold', 0, 0, '',
  173550, 'GCC Specs', 'GCC Specs', 'Automatic', 'Black',
  'Black', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-2.36.55-PM.webp', '["/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-2.36.55-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-2.36.54-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-2.36.57-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-2.37.00-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-2.37.01-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-2.37.03-PM.webp"]',
  '["2015 Jeep Grand Cherokee Limited, GCC-spec SUV with 173,550 km. Black Edition with a 3.6L V6 petrol engine and automatic transmission. Full option Limited trim with panoramic sunroof, premium leather seats, heated and ventilated front seats, and rear view camera. Partial service history available with agency service recorded up to 155,000 KM, followed by servicing at Batmobile. 2024 tyres. 4 body panels repainted (Right Fender, Right Front Door, Right Quarter Panel, Right Rear Door). No accident recorded in online history. Minor scratches and dings consistent with age."]', '[{"title":"Rear View Camera","detail":"Rear parking view camera"},{"title":"Panoramic Sunroof","detail":"Panoramic glass sunroof"},{"title":"All Wheel Drive","detail":"4x4 capability for improved traction"},{"title":"Premium Leather Seats","detail":"Premium leather seating"},{"title":"Heated & Ventilated Front Seats","detail":"Front seats with heating and ventilation"},{"title":"Automatic Transmission","detail":"Automatic gearbox for comfortable driving"}]', '[{"label":"Make & Model","value":"Jeep Grand Cherokee Limited"},{"label":"Year","value":"2015"},{"label":"Mileage","value":"173,550 km"},{"label":"Engine Capacity","value":"3.6 Liter"},{"label":"Engine","value":"V6 3.6 Liter"},{"label":"Fuel","value":"Petrol"},{"label":"Transmission","value":"Automatic"},{"label":"Horsepower","value":"Verify exact specification"},{"label":"Seating","value":"5 Seater"},{"label":"Exterior Color","value":"Black"},{"label":"Interior Color","value":"Black"},{"label":"Steering Side","value":"Left Hand"},{"label":"Region","value":"GCC Specs"},{"label":"Fuel Type","value":"Petrol"}]', 50, '2026-10-14 13:09:29'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-6036', '2014-ford-f-150-raptor-roush-supercharged', 'Ford F-150 Raptor', 'GCC Specs | 6.2L V8 Supercharged | Original ROUSH | Liquidation Sale', 'Ford', 'F-150 Raptor', 2014,
  'pickup', 'sold', 0, 0, '',
  268504, 'GCC Specs', 'GCC Specs', 'Verify', 'Confirm actual color',
  'Confirm actual color', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-2.38.00-PM.webp', '["/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-2.38.00-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-2.3.00-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-2.37.59-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-2.38.00-P.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-2.38.00-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.37.59-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-202610-14-at-2.38.00-PM.webp","/uploads/wp/2026/10/WhatsApps-Image-2026-10-14-at-2.38.00-PM.webp"]',
  '["2014 Ford F-150 Raptor with Original ROUSH Performance Supercharger, available at WE THE CAR BUYERS in Al Quoz 3, Dubai.","This powerful pickup features a 6.2L V8 supercharged engine and GCC specifications. The vehicle has 268,504 km mileage and comes with two keys, 2025 tyres and original ROUSH identification plates."]', '[{"title":"ROUSH Supercharger","detail":"Original ROUSH performance supercharger, as advertised"},{"title":"6.2L V8 Engine","detail":"6.2-litre V8 supercharged engine"},{"title":"GCC Specifications","detail":"GCC-spec vehicle"},{"title":"Extended Cab","detail":"1½-door / extended-cab configuration"},{"title":"Original ROUSH Plates","detail":"Original ROUSH identification plates"},{"title":"2025 Tyres","detail":"Tyres dated 2025"}]', '[{"label":"Make & Model","value":"Ford F-150 Raptor"},{"label":"Year","value":"2014"},{"label":"Mileage","value":"268,504 km"},{"label":"Engine Capacity","value":"6.2 Liter"},{"label":"Engine","value":"V8 Supercharged"},{"label":"Fuel","value":"Petrol"},{"label":"Transmission","value":"Verify"},{"label":"Horsepower","value":"Verify exact output"},{"label":"Exterior Color","value":"Confirm actual color"},{"label":"Interior Color","value":"Confirm actual color"},{"label":"VIN / Chassis Number","value":"1FTFX1R63EFA00711"},{"label":"Cab Type","value":"1½ Door / Extended Cab"},{"label":"Steering Side","value":"Left Hand Drive"},{"label":"Region","value":"GCC Specs"},{"label":"Fuel Type","value":"Petrol"},{"label":"Drive Type","value":"4x4"}]', 50, '2026-10-15 05:08:41'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-6037', '2023-maserati-grecale-gt', 'Maserati Grecale GT', 'GCC Specs | 2.0L Turbo Mild-Hybrid | 20-Inch Wheels | Liquidation Sale', 'Maserati', 'Grecale GT', 2023,
  'suv', 'sold', 0, 0, '',
  43793, 'GCC Specs', 'GCC Specs', 'Automatic', 'Blue',
  '', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.17.01-PM.webp', '["/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.17.01-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.17.02-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.17.04-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.17.06-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.17.07-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.17.08-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.17.10-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.17.11-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.17.12-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.17.14-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.17.15-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.17.16-PM.webp"]',
  '["2023 Maserati Grecale GT available at Wethecarbuyers, Al Quoz 3, Dubai.","GCC Specifications with 43,793 km mileage and a 2.0L Turbo Mild-Hybrid engine.","Full Service History Available. Next Service Due at 50,000 KM. Factory Warranty Has Finished. Extended Warranty Can Be Arranged Through Al Tayer Motors, Subject to Their Inspection, Terms & Approval."]', '[{"title":"20-Inch Alloy Wheels","detail":"Desirable 20-inch alloy wheels"},{"title":"Red Brake Calipers","detail":"Red brake calipers"},{"title":"Premium Leather Interior","detail":"Premium leather interior"},{"title":"Large Touchscreen Display","detail":"Large touchscreen display"},{"title":"Apple CarPlay","detail":"Apple CarPlay"},{"title":"Rear Camera","detail":"Rear camera"}]', '[{"label":"Make & Model","value":"Maserati Grecale GT"},{"label":"Year","value":"2023"},{"label":"Mileage","value":"43,793 km"},{"label":"Engine Capacity","value":"2.0 Liter"},{"label":"Engine","value":"2.0L Turbo Mild-Hybrid"},{"label":"Exterior Color","value":"Blue"},{"label":"Regional Specs","value":"GCC Specs"},{"label":"Wheels","value":"20-Inch Alloy Wheels"},{"label":"Tyres","value":"2025 Bridgestone"},{"label":"Region","value":"GCC Specs"}]', 50, '2026-10-15 05:36:00'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-6038', '2024-mg-whale-luxury-100th-anniversary-edition', 'MG Whale Luxury', 'GCC Specs | 100th Anniversary Edition | Blue | 13,939 km | Liquidation Sale', 'MG', 'Whale Luxury', 2024,
  'suv', 'sold', 0, 0, '',
  13939, 'GCC Specs', '100th Anniversary Edition', 'Automatic', 'Blue',
  'Green & Black', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.22.36-PM.webp', '["/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.22.36-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.22.37-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.22.42-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.22.43-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.22.44-P.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.22.44-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.22.45-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.22.46-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.22.47-PM.webp"]',
  '["Experience the 2024 MG Whale Luxury 100th Anniversary Edition, finished in a beautiful Blue exterior with a premium Green & Black interior. This GCC-specification vehicle has covered just 13,939 km and comes with 2 keys.","The vehicle features the exclusive 100th Anniversary Edition styling, 2024 tyres, and the original purchase invoice is available for verification. The VIN is LSJA24W94RS055983.","The vehicle comes with an MG warranty of 6 years or 200,000 km, subject to the manufacturer\'s warranty terms and conditions.","Inspection is welcome at our premises only. No test pilots, no tyre kickers, and no outside garage inspections. Serious buyers are welcome."]', '[{"title":"100th Anniversary Edition","detail":"Special 100th Anniversary Edition"},{"title":"Premium Interior","detail":"Green & Black interior"},{"title":"Digital Display","detail":"Digital instrument display"},{"title":"Touchscreen Display","detail":"Central touchscreen display"},{"title":"Original Purchase Invoice","detail":"Original purchase invoice available"}]', '[{"label":"Make & Model","value":"MG Whale Luxury"},{"label":"Year","value":"2024"},{"label":"Mileage","value":"13,939 km"},{"label":"Exterior Color","value":"Blue"},{"label":"Interior Color","value":"Green & Black"},{"label":"Regional Specs","value":"GCC Specs"},{"label":"Edition","value":"100th Anniversary Edition"},{"label":"Tyres","value":"2024"},{"label":"Region","value":"GCC Specs"}]', 50, '2026-10-15 05:47:22'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-6039', '2022-infiniti-qx80-luxe-black-edition', 'Infiniti QX80 Luxe', 'GCC Specs | Black Edition | 8 Seater | Warranty Until 2028 | AED 147,500', 'Infiniti', 'QX80 Luxe', 2022,
  'suv', 'available', 0, 147500, 'AED 2,310/mo',
  76500, 'GCC Specs', 'LUXE', 'Automatic', 'Black',
  'Black', 'Al Quoz, Dubai', 'Warranty Included', '/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.41.09-PM.jpeg', '["/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.41.09-PM.jpeg","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.41.01-PM-1.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.41.04-PM-1.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.41.02-PM-1.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.41.03-PM-1.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14-at-3.41.07-PM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-14.webp"]',
  '["2022 Infiniti QX80 LUXE Black Edition Specification, available at WETHECARBUYERS, Al Quoz 3, Dubai.","GCC Specifications with 76,500 km mileage and an 8-seater configuration.","LUXE Trim, Black Exterior, Black Interior, Black Diamond-Stitched Leather Seats, Rear Entertainment Screens, Headphones, 2 Original Keys, 2024 Tyres, and Well Maintained.","Warranty valid until 100,000 km or 10 February 2028, whichever comes first."]', '[{"title":"4 Wheel Drive","detail":"Four-wheel drive system"},{"title":"360 Camera","detail":"360-degree camera system"},{"title":"Alarm / Anti-Theft System","detail":"Vehicle security and anti-theft system"},{"title":"Anti-Lock Brakes (ABS)","detail":"Anti-lock braking system"},{"title":"Brake Assist (BA)","detail":"Brake assist system"},{"title":"Blind Spot Monitor","detail":"Blind spot monitoring system"},{"title":"Electronic Stability Control","detail":"Electronic stability control"},{"title":"Lane Departure Warning","detail":"Lane departure warning system"},{"title":"Drive Mode Selector","detail":"Selectable driving modes"}]', '[{"label":"Make & Model","value":"Infiniti QX80 LUXE"},{"label":"Year","value":"2022"},{"label":"Mileage","value":"76,500 km"},{"label":"Engine Capacity","value":"4000+ cc"},{"label":"Engine","value":"V8"},{"label":"Fuel","value":"Petrol"},{"label":"Transmission","value":"Automatic Transmission"},{"label":"Horsepower","value":"400–499 HP"},{"label":"Seating","value":"8 Seater"},{"label":"Exterior Color","value":"Black"},{"label":"Interior Color","value":"Black"},{"label":"Regional Specs","value":"GCC Specs"},{"label":"Steering Side","value":"Left Hand"},{"label":"Body Type","value":"SUV"},{"label":"Doors","value":"5+ doors"},{"label":"Trim","value":"LUXE"},{"label":"Region","value":"GCC Specs"},{"label":"Fuel Type","value":"Petrol"},{"label":"Drive Type","value":"4 Wheel Drive"}]', 50, '2026-10-15 05:57:29'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-6113', '2017-porsche-macan-standard-gcc-specs-86000-km', 'Porsche Macan Standard', 'GCC Specs | 86,000 km | Full Service History', 'Porsche', 'Macan Standard', 2017,
  'suv', 'sold', 0, 0, '',
  86000, 'GCC Specs', 'GCC Specs', 'Automatic', '',
  '', 'Al Quoz, Dubai', 'Full Service History', '/uploads/wp/2026/10/WhatsApp-Image-2026-10-16-at-10.16.50-AM.webp', '["/uploads/wp/2026/10/WhatsApp-Image-2026-10-16-at-10.16.50-AM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-16-at-10.16.48-AM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-16-at-10.16.49-AM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-16-at-10.16.51-AM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-16-at-10.16.53-AM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-16-at-10.16.54-AM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-16-at-10.16.55-AM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-16-at-10.16.55.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-16-at-10.16.56-AM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-16-at-10.16.57-AM.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-16-at-10.16.57.webp","/uploads/wp/2026/10/WhatsApp-Image-2026-10-16.webp"]',
  '["2017 Porsche Macan Standard with GCC Specifications and 86,000 km mileage, available at WETHECARBUYERS, Al Quoz 3, Dubai.","Features full service history, with the last service completed at Max Garage.","Well-maintained luxury SUV with a premium interior and elegant exterior design.","Minor smart painting done to remove scratches and refresh the exterior appearance."]', '[{"title":"GCC Specifications","detail":"GCC-specification vehicle"},{"title":"Full Service History","detail":"Full service history available"},{"title":"Low Mileage","detail":"86,000 km mileage"},{"title":"Recent Service","detail":"Last service at Max Garage"},{"title":"Smart Paint Touch-Ups","detail":"Minor paintwork to remove scratches and refresh the exterior"},{"title":"Luxury SUV","detail":"Premium Porsche Macan driving experience"}]', '[{"label":"Make & Model","value":"Porsche Macan Standard"},{"label":"Year","value":"2017"},{"label":"Mileage","value":"86,000 km"},{"label":"Regional Specs","value":"GCC Specs"},{"label":"Service History","value":"Full Service History"},{"label":"Last Service","value":"Max Garage"},{"label":"Exterior Paintwork","value":"Minor Smart Painting"},{"label":"Region","value":"GCC Specs"}]', 50, '2026-10-16 05:14:19'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-6134', '2015-ford-mustang-50th-anniversary-convertible-gcc-specs', 'Ford Mustang', 'GCC Specs | 120,500 KM | 2.3L EcoBoost Turbo | Automatic', 'Ford', 'Mustang', 2015,
  'coupe', 'sold', 0, 0, '',
  120500, 'GCC Specs', '50th Anniversary Edition', 'Automatic', 'Black (confirm actual color)',
  'Black', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/10/WhatsApp-Image-2026-10-16-at-10.16.48-AM-1.webp', '["/uploads/wp/2026/10/WhatsApp-Image-2026-10-16-at-10.16.48-AM-1.webp"]',
  '["The 2015 Ford Mustang 50th Anniversary Convertible is available at WETHECARBUYERS, Al Quoz 3, Dubai.","GCC Specifications with 120,500 km mileage, a 2.3L EcoBoost Turbo engine and automatic transmission.","This Mustang features a convertible soft top, black leather interior, reverse camera, premium infotainment system and black alloy wheels.","The vehicle comes with 2 keys and 2024 tyres. Al Tayer Motors service history is available up to 50,000 km, with remaining services maintained outside.","The car is clean, well maintained, has a clean interior, runs smoothly and is ready for a test drive."]', '[{"title":"50th Anniversary Edition","detail":"Special anniversary edition featuring distinctive styling and interior badging."},{"title":"Convertible Soft Top","detail":"Convertible roof for an enjoyable open-top driving experience."},{"title":"Black Leather Interior","detail":"Black leather interior offering a sporty and comfortable cabin."},{"title":"Reverse Camera","detail":"Provides rear-view assistance when reversing and parking."},{"title":"Multifunction Steering Wheel","detail":"Convenient steering-wheel controls for selected vehicle functions."},{"title":"Black Alloy Wheels","detail":"Black alloy wheels complement the Mustang\'s sporty exterior styling."}]', '[{"label":"Make & Model","value":"Ford Mustang 50th Anniversary Convertible"},{"label":"Year","value":"2015"},{"label":"Mileage","value":"120,500 km"},{"label":"Engine Capacity","value":"2.3L"},{"label":"Engine Type","value":"4-Cylinder EcoBoost Turbo"},{"label":"Transmission","value":"Automatic"},{"label":"Fuel Type","value":"Petrol"},{"label":"Regional Specification","value":"GCC Specs"},{"label":"Body Type","value":"Convertible"},{"label":"Exterior Color","value":"Black (confirm actual color)"},{"label":"Interior Color","value":"Black"},{"label":"Seating Capacity","value":"4 Seater"},{"label":"Number of Keys","value":"2"},{"label":"Tyres","value":"2024"},{"label":"Region","value":"GCC Specs"},{"label":"Engine","value":"2.3L EcoBoost Turbo"},{"label":"Edition","value":"50th Anniversary Edition"}]', 50, '2026-10-16 07:29:28'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-6135', '2015-audi-rs4-avant-v8-wagon-gcc-specs-145900-km', 'Audi RS4 Avant V8', 'GCC Specs | 145,900 KM | 4.2L V8 | Quattro AWD', 'Audi', 'RS4 Avant V8', 2015,
  'sedan', 'sold', 0, 0, '',
  145900, 'GCC Specs', 'GCC Specs', 'Automatic', 'White',
  'Black Leather', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/10/WhatsApp-Image-2026-10-16-at-10.16.48-AM-1.webp', '["/uploads/wp/2026/10/WhatsApp-Image-2026-10-16-at-10.16.48-AM-1.webp"]',
  '["The 2015 Audi RS4 Avant V8 Wagon is available at WETHECARBUYERS, Al Quoz 3, Dubai.","GCC Specifications with 145,900 km mileage, a 4.2L naturally aspirated V8 engine and automatic transmission.","This high-performance RS wagon features Audi Quattro all-wheel drive, white exterior paint and a black leather interior.","The vehicle is well maintained, with the engine and gearbox running smoothly. It delivers powerful V8 performance and offers a clean interior.","Some body panels have smart or cosmetic paint. Buyers are welcome to inspect the vehicle and verify its condition."]', '[{"title":"Naturally Aspirated V8","detail":"4.2L V8 engine delivering a distinctive high-performance driving experience."},{"title":"Quattro All-Wheel Drive","detail":"Audi Quattro drivetrain designed to provide traction across all four wheels."},{"title":"RS Performance Wagon","detail":"Sporty Avant wagon combining performance and everyday practicality."},{"title":"Automatic Transmission","detail":"Automatic transmission for convenient driving."},{"title":"Black Leather Interior","detail":"Black leather cabin with a premium, sporty appearance."},{"title":"GCC Specifications","detail":"GCC-specification vehicle for the UAE market."}]', '[{"label":"Make & Model","value":"Audi RS4 Avant V8"},{"label":"Year","value":"2015"},{"label":"Mileage","value":"145,900 km"},{"label":"Engine Capacity","value":"4.2L"},{"label":"Engine Type","value":"Naturally Aspirated V8"},{"label":"Transmission","value":"Automatic"},{"label":"Fuel Type","value":"Petrol"},{"label":"Regional Specification","value":"GCC Specs"},{"label":"Body Type","value":"Wagon / Avant"},{"label":"Drivetrain","value":"Quattro All-Wheel Drive"},{"label":"Exterior Color","value":"White"},{"label":"Interior Color","value":"Black Leather"},{"label":"Region","value":"GCC Specs"},{"label":"Engine","value":"4.2L Naturally Aspirated V8"}]', 50, '2026-10-16 07:35:30'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-6136', '2025-jetour-t2-full-options-elite-warranty-13500-km', 'Jetour T2 Travel Plus', 'Full Options | 13,500 KM | Elite Warranty | Service Pack', 'Jetour', 'T2 Travel Plus', 2025,
  'suv', 'sold', 0, 0, '',
  13500, 'GCC Specs', 'Full Options', 'Automatic', '',
  '', 'Al Quoz, Dubai', 'Warranty Included', '/uploads/wp/2026/10/WhatsApp-Image-2026-10-16-at-10.16.48-AM-1.webp', '["/uploads/wp/2026/10/WhatsApp-Image-2026-10-16-at-10.16.48-AM-1.webp"]',
  '["The 2025 Jetour T2 Travel Plus Full Options is available at WETHECARBUYERS, Al Quoz 3, Dubai.","With only 13,500 km mileage, this vehicle has been hardly driven and is presented in an attractive colour combination.","The vehicle comes with an Elite warranty and service package, with 6 years of warranty remaining, subject to confirmation with the dealer.","The car is in excellent condition, with no scratches or visible wear and tear reported. The original purchase invoice is available for verification."]', '[{"title":"Full Options","detail":"Full-option configuration as specified by the seller."},{"title":"Elite Warranty","detail":"Elite warranty coverage with 6 years remaining, subject to dealer confirmation."},{"title":"Service Package","detail":"Service package included with the vehicle, subject to verification."},{"title":"Low Mileage","detail":"Only 13,500 km driven."},{"title":"Excellent Condition","detail":"No scratches or visible wear and tear reported by the seller."},{"title":"Original Invoice","detail":"Original purchase invoice available for verification."}]', '[{"label":"Make & Model","value":"Jetour T2 Travel Plus"},{"label":"Year","value":"2025"},{"label":"Mileage","value":"13,500 km"},{"label":"Trim","value":"Full Options"},{"label":"Warranty Provider","value":"Elite"},{"label":"Warranty Remaining","value":"6 years, subject to confirmation"},{"label":"Service Package","value":"Included"},{"label":"Number of Keys","value":"2"},{"label":"Vehicle Condition","value":"Excellent, as reported by seller"},{"label":"Exterior Colour","value":"Best colour combination actual colour"},{"label":"Model","value":"Jetour T2 Travel Plus"},{"label":"Warranty","value":"Elite Warranty"},{"label":"Keys","value":"2 Keys"}]', 50, '2026-10-16 07:41:29'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-6137', '2020-mitsubishi-pajero-gls-high-line-v6-118000-km', 'Mitsubishi Pajero GLS High Line', '3.8L V6 | 118,000 KM | 7-Seater | Full Options', 'Mitsubishi', 'Pajero GLS High Line', 2020,
  'suv', 'sold', 0, 0, '',
  118000, 'GCC Specs', 'GLS High Line', 'Automatic', '',
  '', 'Al Quoz, Dubai', 'GCC Specs', '/uploads/wp/2026/10/WhatsApp-Image-2026-10-16-at-10.16.48-AM-1.webp', '["/uploads/wp/2026/10/WhatsApp-Image-2026-10-16-at-10.16.48-AM-1.webp"]',
  '["The 2020 Mitsubishi Pajero GLS High Line is available at WETHECARBUYERS, Al Quoz 3, Dubai.","Powered by a 3.8L V6 engine, this well-maintained SUV has 118,000 km mileage, a 5-door body style and 7-seat capacity.","The vehicle comes with a full-options configuration, 2 keys and 2024 tyres.","It has partial service history from Al Habtoor Motors Abu Dhabi, followed by maintenance through Cars24."]', '[{"title":"3.8L V6 Engine","detail":"Powerful 3.8-litre V6 engine."},{"title":"GLS High Line","detail":"High-line GLS trim with full-options configuration as specified by the seller."},{"title":"7-Seater SUV","detail":"Spacious seating for up to seven occupants."},{"title":"Partial Service History","detail":"Service records from Al Habtoor Motors Abu Dhabi and subsequent maintenance through Cars24."},{"title":"Two Original Keys","detail":"Supplied with 2 keys."},{"title":"2024 Tyres","detail":"Fitted with 2024 tyres, as stated by the seller."}]', '[{"label":"Make & Model","value":"Mitsubishi Pajero GLS High Line"},{"label":"Year","value":"2020"},{"label":"Mileage","value":"118,000 km"},{"label":"Engine Capacity","value":"3.8L"},{"label":"Engine Type","value":"V6"},{"label":"Body Type","value":"SUV"},{"label":"Trim","value":"GLS High Line"},{"label":"Service History","value":"Partial"},{"label":"Fuel Type","value":"Petrol"},{"label":"Engine","value":"3.8L V6"},{"label":"Doors","value":"5 Doors"},{"label":"Seating Capacity","value":"7 Seats"}]', 50, '2026-10-16 08:45:41'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);

INSERT INTO `wtcb_cars` (
  `legacy_key`, `slug`, `title`, `subtitle`, `make`, `model`, `year`,
  `category`, `status`, `featured_on_home`, `price_aed`, `monthly_emi`,
  `mileage_km`, `spec`, `trim`, `transmission`, `exterior_color`,
  `interior_color`, `location`, `badge`, `cover_image`, `gallery_json`,
  `about_json`, `premium_features_json`, `detailed_specs_json`, `sort_order`, `created_at`
) VALUES (
  'wp-motor-6164', '2018-range-rover-sport-se-supercharged-gcc-specs-140500-km', 'Range Rover Sport SE Supercharged', 'GCC Specs | 140,500 KM | 3.0L V6 Supercharged | Service History', 'Land Rover', 'Range Rover Sport SE Supercharged', 2018,
  'suv', 'sold', 0, 0, '',
  140500, 'GCC Specs', 'SE Supercharged', 'Automatic', 'Santorini Black',
  'Almond Leather', 'Al Quoz, Dubai', 'Full Service History', '/uploads/wp/2026/10/WhatsApp-Image-2026-10-16-at-10.16.48-AM-1.webp', '["/uploads/wp/2026/10/WhatsApp-Image-2026-10-16-at-10.16.48-AM-1.webp"]',
  '["The 2018 Range Rover Sport SE Supercharged is available at WETHECARBUYERS, Al Quoz 3, Dubai.","Featuring GCC specifications, a 3.0L V6 supercharged engine and 140,500 km mileage, this luxury SUV comes in Santorini Black with an Almond leather interior.","The vehicle has been well maintained and comes with 2 original keys and Land Rover-approved documentation.","Al Tayer Motors service history is available up to 128,368 km, followed by 2 additional services at a specialist garage in Al Quoz. The next service is due at 145,500 km."]', '[{"title":"3.0L V6 Supercharged","detail":"Supercharged V6 engine delivering strong performance."},{"title":"GCC Specifications","detail":"GCC-specification vehicle for the UAE market."},{"title":"Santorini Black Exterior","detail":"Elegant black exterior finish."},{"title":"Almond Leather Interior","detail":"Premium Almond leather cabin."},{"title":"Service History","detail":"Al Tayer Motors service history up to 128,368 km, plus 2 specialist garage services."},{"title":"Land Rover Documentation","detail":"Land Rover-approved documentation available, as stated by the seller."}]', '[{"label":"Make & Model","value":"Range Rover Sport SE Supercharged"},{"label":"Year","value":"2018"},{"label":"Mileage","value":"140,500 km"},{"label":"Engine Capacity","value":"3.0L"},{"label":"Engine Type","value":"V6 Supercharged"},{"label":"Transmission","value":"Automatic"},{"label":"Fuel Type","value":"Petrol"},{"label":"Regional Specification","value":"GCC Specs"},{"label":"Body Type","value":"SUV"},{"label":"Exterior Color","value":"Santorini Black"},{"label":"Interior Color","value":"Almond Leather"},{"label":"Region","value":"GCC Specs"},{"label":"Engine","value":"3.0L V6 Supercharged"},{"label":"Trim","value":"SE Supercharged"}]', 50, '2026-10-16 13:08:19'
) ON DUPLICATE KEY UPDATE
  `price_aed` = IF(`price_aed` > 0, `price_aed`, VALUES(`price_aed`)),
  `monthly_emi` = IF(`monthly_emi` != '', `monthly_emi`, VALUES(`monthly_emi`)),
  `mileage_km` = IF(`mileage_km` > 0, `mileage_km`, VALUES(`mileage_km`)),
  `about_json` = VALUES(`about_json`),
  `premium_features_json` = VALUES(`premium_features_json`),
  `detailed_specs_json` = VALUES(`detailed_specs_json`);
