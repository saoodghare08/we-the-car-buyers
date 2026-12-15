-- ============================================================================
-- WE THE CAR BUYERS — CUSTOMER & GOOGLE MAPS REVIEWS IMPORT (`02_reviews.sql`)
-- Target table: `wtcb_reviews`
-- Contains 44 verified reviews (32 Google Maps reviews + 12 genuine website reviews).
-- All bot-spam gibberish and disputed non-5-star entries have been stripped.
-- ============================================================================

SET NAMES utf8mb4;
SET time_zone = '+04:00';

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-site-3850', 'Mr Abdullah', 5, 'Effortless Excellence: We The Car Buyers Exceeds Expectations', 'Verified Customer — UAE',
  'My decision to choose We The Car Buyers for selling my car turned out to be a game-changer. The team’s commitment to efficiency and customer satisfaction was evident from the start. The entire process was remarkably quick, and the professionalism in handling paperwork eliminated any unnecessary hassles. I highly recommend We The Car Buyers for a seamless and trustworthy solution, and the prompt cash payment on the spot solidified my confidence in their reliable and transparent approach', 1, 'approved', 'February 8, 2024', '2024-02-08 13:42:22'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-site-3851', 'Abu Usman', 5, 'Great Service', 'Verified Customer — UAE',
  'The experience with We The Car Buyers was nothing short of exceptional. From the moment I initiated the process, the team’s commitment to efficiency and customer satisfaction was evident. The transaction was remarkably quick, and the paperwork was handled with the utmost professionalism, eliminating any unnecessary hassles. I wholeheartedly recommend We The Car Buyers to anyone seeking a seamless and trustworthy solution for selling their vehicle. The promptness of receiving the cash on the spot further solidified my confidence in their reliable and transparent approach', 1, 'approved', 'February 8, 2024', '2024-02-08 13:43:34'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-site-3852', 'Saeed Ibn Ali', 5, 'Top-Notch Service: We The Car Buyers Exceeds All Expectations', 'Verified Customer — UAE',
  'Choosing We The Car Buyers for my car-selling journey was a decision I won’t regret. The team’s commitment to efficiency and customer satisfaction was apparent from the get-go. The transaction was quick, and the paperwork was handled with utmost professionalism, eliminating any unnecessary hassles. I confidently recommend Sell Cars in Dubai to anyone seeking a top-notch, seamless, and trustworthy solution for selling their vehicle. The immediate cash payment on the spot further solidifies their reputation for reliability and transparency.', 1, 'approved', 'February 8, 2024', '2024-02-08 13:44:55'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-site-4596', 'Leah', 5, 'Quick, easy, hassle-free and the best price offered!', 'Verified Customer — UAE',
  'In and out in ten minutes, explained the pricing, let us keep the car for an additional two days - all round convenience!', 1, 'approved', 'July 3, 2025', '2025-07-03 14:07:19'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-site-4609', 'Guy Williams', 5, 'Great deal, very good service for my hyundai sonata', 'Hyundai Sonata — Verified Seller',
  'I recommend Jameel to lokk after your resale of motor vehicles', 1, 'approved', 'July 8, 2025', '2025-07-08 14:28:54'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-site-4612', 'Shoaib Mehraj', 5, 'Good experience', 'Verified Car Seller — Dubai',
  'Amazing customer service \nSold a car to jamil helped me in all services', 1, 'approved', 'July 9, 2025', '2025-07-09 06:18:07'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-site-4652', 'Majid Mohammad', 5, 'Car Sale Experience', 'Verified Car Seller — Dubai',
  'I recently sold my car through Saad Jameel, and I couldn\'t be more satisfied with the experience. From the very beginning, Saad was professional, transparent, and easy to communicate with. He guided me through the entire process, answered all my questions, and made sure everything was handled efficiently and fairly.\n\nWhat stood out the most was his honesty and straightforward approach. There were no hidden surprises or last-minute changes – everything was exactly as discussed. The transaction was smooth, and I felt confident every step of the way.\n\nIf you\'re looking to buy or sell a car and want someone you can trust, I highly recommend working with Saad Jameel. He made the process stress-free and pleasant. Thanks again, Saad!', 1, 'approved', 'July 16, 2025', '2025-07-16 07:57:46'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-site-5115', 'RAJESH SUDEVAN', 5, 'GAC EMKOO', 'GAC Emkoo — Verified Buyer',
  'I recently purchased my car from We The Car Buyers and had a very smooth and positive experience.\n\nA special thanks to Ms. Kashifa and Sujawal for their excellent support throughout the process. They were very professional, transparent, and helpful at every step — from explaining the details to final delivery.\n\nThe entire process was quick, hassle-free, and well-managed. I truly appreciate their customer service and honesty.\n\nHighly recommended for anyone looking to buy a car in Dubai 👍', 1, 'approved', 'April 15, 2026', '2026-04-15 06:06:43'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-site-5117', 'George', 5, 'Roshan very helpful', 'Verified Customer — UAE',
  'Roshan went above and beyond to help and make the transaction as smooth as possible, I would highly recommend', 1, 'approved', 'April 25, 2026', '2026-04-25 13:12:30'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-site-5488', 'Nikhil', 5, 'Excellent service', 'Verified Customer — UAE',
  'Excellent service! The entire process was fast, easy, and completely hassle-free. They offered the best value for my car compared to other buyers, and the deal was completed smoothly without any inconvenience. The staff was professional, honest, and efficient from start to finish. I’m very satisfied with the overall experience and would highly recommend We The Car Buyer to anyone looking to sell their car quickly and at a fair price.', 1, 'approved', 'July 31, 2026', '2026-07-31 18:50:19'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-site-5508', 'Rizal', 5, 'Fast and efficient', 'Verified Customer — UAE',
  'The process of selling my car went very smoothly without any issue. Money was transferred into my account on the same day. Special thanks to Mr Asyiq for swift actions from A to Z.', 1, 'approved', 'August 10, 2026', '2026-08-10 18:09:12'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-site-5641', 'Robert', 5, 'Happy', 'Verified Customer — UAE',
  'The service and process was super easy payment instant and very polite and easy personal support.', 1, 'approved', 'August 18, 2026', '2026-08-18 06:35:19'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-10', 'jirayr habibian', 5, 'Straightforward & honest deal maker', 'Verified Seller — Google Review',
  'The best buying service for used car Jamil very straight forward and honest deal maker. It took him less than 2 minutes to finalise the deal\n\nVery satisfied.', 1, 'approved', 'September 1, 2026', '2026-09-01 14:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-9', 'Vladislav Gunderin', 5, 'Clean car as advertised with zero hidden fees', 'Verified Customer — Google Review',
  'Excellent service. The car was clean as advertised, without any problems or hidden fees. The sales team was very supportive throughout the whole process. And the owner is a friendly guy who is open to chat about any car you might be interested in. Highly recommend. Also, they can find a specific car you are looking for at a good price.', 1, 'approved', 'September 17, 2026', '2026-09-17 14:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-8', 'Muhammed Hayan K.E', 5, 'Very happy choosing We The Car Buyers', 'Verified Customer — Google Review',
  'Thank you so much to “WE THE CAR BUYERS” and especially Ms.Kashifa, I am happy of the car I got and they helped with all the process. I\'m very happy to choose this showroom to buy my car!\n\nI highly recommend to everyone who wants to find good cars…', 1, 'approved', 'September 18, 2026', '2026-09-18 14:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-5', 'drum Drumy', 5, 'Fast deal — car sold in less than 20 minutes', 'Verified Seller — Google Review',
  'we fast deal car sold in less than 20 min ! Kashifa was amazing for the service', 1, 'approved', 'September 19, 2026', '2026-09-19 14:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-6', 'Kaung khant Aung (Oliver)', 5, 'Bought a Honda Civic — very supportive team', 'Honda Civic — Google Review',
  'Excellent experiences bought honda civic from them specially ms kashifa is very supportive do come For buying and selling', 1, 'approved', 'September 19, 2026', '2026-09-19 14:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-7', 'Wilson Philipose', 5, 'Great experience buying my MG HS', 'MG HS — Google Review',
  'Bought Mg hs had a great experience From We The Car Buyers special thanks to Ms kashifa she helped us alot', 1, 'approved', 'September 19, 2026', '2026-09-19 14:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-4', 'Jimmy Vilaysack', 5, 'Transparent dealership & helpful buying process', 'Verified Customer — Google Review',
  'Kashifa was super helpful with the buying process. Dealership is very transparent with the vehicle.\n\nHighly recommended purchasing your next car from them.', 1, 'approved', 'September 22, 2026', '2026-09-22 14:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-3', 'Franck Lusungu', 5, 'Smooth BAIC purchase & export support', 'BAIC Buyer — Google Review',
  'Excellent service we bought BAIC SPÉCIAL THANKS TO KASHIFA SUPER SUPPORTIVE EXPORTING THIS CAR TO CONGO', 1, 'approved', 'September 28, 2026', '2026-09-28 14:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-2', 'Ahmad Savaiz Nazir', 4, 'Good experience at We The Car Buyers', 'Verified Customer — Google Review',
  'Good experience. Thank you to Kashifa.', 1, 'approved', 'September 30, 2026', '2026-09-30 14:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-1', 'Steven Aitken', 5, 'Two cars sold in under 20 minutes — cash on the spot', 'Verified Seller — Google Review',
  'Two cars sold. Very easy process, great help from Mr Jamil. Cash on spot. Buying process time less than 20 mins. Much better than other car buyers in the area.', 1, 'approved', 'October 2, 2026', '2026-10-02 14:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-nov-01', 'Fahad Alanzi', 5, 'Awesome service — special thanks to Kashifa', 'Verified Customer — Google Review',
  'Good service they are awesome specially kashifa', 1, 'approved', 'October 28, 2026', '2026-10-28 14:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-nov-02', 'Z B Ahmed', 5, 'Smooth, professional and transparent from start to finish', 'Verified Seller — Google Review',
  'Excellent experience with We The Car Buyers. The process was smooth, professional and transparent from start to finish, and the team was quick to respond and clear about every step. Highly recommended for anyone looking to sell their car in Dubai.', 1, 'approved', 'October 29, 2026', '2026-10-29 14:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-nov-03', 'Catherine Rutaquio', 5, 'Excellent dealer — got a great deal', 'Verified Buyer — Google Review',
  'Excellent Dealer\nI went to many other dealers but i got great deal from we the car buyers\nSpecially Ms.Kashifa helped us alot throughout the process.', 1, 'approved', 'October 30, 2026', '2026-10-30 14:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-nov-04', 'Michael Di Giorgio', 5, 'Amazing Camaro SS purchase at a great price', 'Chevrolet Camaro SS — Google Review',
  'Amazing experience with the help of Kashifa i closed an Amazing purchase with great price and Amazing condition of this Camaro SS', 1, 'approved', 'November 2, 2026', '2026-11-02 14:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-nov-05', 'Fábio Marques', 5, 'Proper customer service & genuine showroom professionalism', 'Verified Buyer — Google Review',
  'Loved the professionalism, the actual (and proper) customer service and I have enjoyed every single minute I have spent there.\n\nI asked to see the car, car was moved to the middle of the show room so I could walk around and inspect everything, then I was offered a test drive and from that moment on…. I knew I was going to get the car!\n\nThere’s plenty of cars in the market! I have for several instances walked away from a car I really enjoyed due to the dealership behaviour!\n\nA thank you to Jamil, Idrees and specially to Kashifa!\n\nReally appreciate how professional you are.\nWhen the time comes I will be back!\n\nPs: coffee was really hot!', 1, 'approved', 'November 8, 2026', '2026-11-08 14:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-nov-06', 'Apurva Jahagirdar', 5, 'Amazing trade-in experience in Dubai', 'Car Trade-In — Google Review',
  'Amazing Trade-In Experience!\n\nWe got the best trade-in deal at We The Car Buyers! 🚗🎉\n\nA big thank you to Kashifa for her excellent service, professionalism, and support throughout the entire process.\n\nThis Diwali has become even more special for us thanks to this amazing deal! 🪔✨\n\nWe are extremely happy and satisfied. Highly recommended to anyone looking for the best car trade-in deal in Dubai!\n\nThank you, Kashifa and We The Car Buyers! ❤️🙏', 1, 'approved', 'November 9, 2026', '2026-11-09 12:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-nov-07', 'Abhinav Srivastava', 5, 'Sold my car and received money instantly', 'Verified Seller — Google Review',
  'Sold my car.. received money instantly.. exceptional service.. thank you mr. Jameel for prompt service', 1, 'approved', 'November 9, 2026', '2026-11-09 16:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-nov-08', 'Az Alblushi', 5, 'Fantastic deal on my Peugeot 2008 Active', 'Peugeot 2008 Active — Google Review',
  'Amazing experience with We The Car Buyers just bought my Peugeot 2008 active at a fantastic deal. Special thanks to Kashifa for her excellent service, professionalism and smooth process highly recommended!', 1, 'approved', 'November 10, 2026', '2026-11-10 12:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-nov-09', 'Champ mohammed Tayseer', 5, 'Honest team and approved cars in great condition', 'Verified Buyer — Google Review',
  'Very good place people you can trust you can buy from them their cars even if they are used they are approved and in very good conditions ideal there with a lady. She’s name is kashfa She’s from India she’s honest and also the owner there his name is Jameel and his honest also thank you very much because you keep trust between the customer and your place', 1, 'approved', 'November 10, 2026', '2026-11-10 16:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-nov-10', 'Ummer StarnImpex', 5, 'Car matched description — best service', 'Verified Buyer — Google Review',
  'Bought the car best service car was prescribed the same place ask for kashifa', 1, 'approved', 'November 11, 2026', '2026-11-11 14:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-nov-11', 'Roopesh DXB', 5, 'Very smooth transfer buying my Honda Accord', 'Honda Accord — Google Review',
  'Very smooth transfer bought Honda Accord best car sellers in town sold as advertised and they have best cars trust worth people the team owner Jamil and sales lady kashifa', 1, 'approved', 'November 15, 2026', '2026-11-15 14:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-nov-12', 'Aboobacker Anes', 5, 'Checked my car and completed home transfer within one day', 'Home Inspection Seller — Google Review',
  'Jamil bhai did the whole process very conveniently. I advertised the car within one day he came and checked, was happy with the price he offered and we got the transfer done at home. Thank you soo much.', 1, 'approved', 'November 16, 2026', '2026-11-16 11:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-nov-13', 'Philip Bell', 5, 'Efficient, straightforward and fast buying process', 'Verified Buyer — Google Review',
  'Excellent experience with “We The Car Buyers”. Efficient and fast buying process which was very straightforward and made easy by Jameel and his team. Thank you guys. 🙏🏻', 1, 'approved', 'November 16, 2026', '2026-11-16 15:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-nov-14', 'Osama Elsayed', 5, 'Excellent — instant cash payment', 'Verified Seller — Google Review',
  'Excellent, instant cash payment', 1, 'approved', 'November 17, 2026', '2026-11-17 12:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-nov-15', 'Mr. Khalid', 5, 'Sold my BYD pickup at 10 PM — cash on the spot via UAE Pass', 'BYD Pickup — Google Review',
  'Sold my byd truck at 10pm the gentle man jamil came paid on spot and transfer through UAE pass cash on spot best company to sell cars thanks', 1, 'approved', 'November 17, 2026', '2026-11-17 22:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-nov-16', 'S Aldhaheri', 5, 'Excellent process for my 2025 Jetour T2', '2025 Jetour T2 — Google Review',
  'Process was excellent and they are legit jetour t2 2025', 1, 'approved', 'November 22, 2026', '2026-11-22 14:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-nov-17', 'Raed Al Lail Technical Services LLC', 5, 'Straightforward team — cars sold exactly as advertised', 'Verified Buyer — Google Review',
  'Bought the car from this comoany very straight people dont lie and sell cars as per advertisment best dealer around to buy cars', 1, 'approved', 'November 23, 2026', '2026-11-23 11:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-nov-18', 'INSPIRATION T!INGS', 5, 'Quick, responsive and friendly selling my Geely Preface', 'Geely Preface — Google Review',
  'It was very responsive and quick and clear they were soo good and friendly I sold them my Geely preface 2027 they were very professional I recommend 👍👍', 1, 'approved', 'November 23, 2026', '2026-11-23 16:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-nov-19', 'chimdi onuzurike', 5, 'Sold my Ford Mustang in 20 minutes', 'Ford Mustang — Google Review',
  'Sold my mustang in 20 minutes they are professional buyers around tried many places they are best wethecarbuyers.com ask for Jamil', 1, 'approved', 'November 24, 2026', '2026-11-24 12:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-nov-20', 'Yoann Plourde', 5, 'Honest evaluation and service', 'Verified Customer — Google Review',
  'Honest review and service.\nThank you.', 1, 'approved', 'November 24, 2026', '2026-11-24 16:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-nov-21', 'Farhaan Tariq', 5, 'Honest and professional car purchase from start to finish', 'Verified Buyer — Google Review',
  'Great experience with WeTheCarBuyers after purchasing a car from them. Honest and very professional throughout the whole process. Highly recommend', 1, 'approved', 'November 28, 2026', '2026-11-28 12:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);

INSERT INTO `wtcb_reviews` (
  `legacy_key`, `name`, `rating`, `title`, `vehicle`,
  `review_text`, `verified`, `status`, `display_date`, `created_at`
) VALUES (
  'wp-google-nov-22', 'Ebrahim Dabaan', 5, 'Very honest — bought my ROX 01 from We The Car Buyers', 'ROX 01 — Google Review',
  'Very good experience. Very honest i bought Rox01 from them. I recommend them.', 1, 'approved', 'November 28, 2026', '2026-11-28 16:00:00'
) ON DUPLICATE KEY UPDATE
  `name` = VALUES(`name`),
  `rating` = VALUES(`rating`),
  `title` = VALUES(`title`),
  `vehicle` = VALUES(`vehicle`),
  `review_text` = VALUES(`review_text`),
  `verified` = 1,
  `display_date` = VALUES(`display_date`);
