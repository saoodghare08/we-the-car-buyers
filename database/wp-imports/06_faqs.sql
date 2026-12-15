-- ============================================================================
-- WE THE CAR BUYERS — WORDPRESS ADDITIONAL FAQS (`06_faqs.sql`)
-- Target table: `wtcb_faqs`
-- Imports unique customer FAQs from WordPress Page #3741.
-- ============================================================================

SET NAMES utf8mb4;
SET time_zone = '+04:00';

INSERT INTO `wtcb_faqs` (
  `legacy_key`, `category`, `question`, `answer`,
  `show_on_home`, `show_on_sell_page`, `is_active`, `sort_order`
) VALUES (
  'wp-faq-behalf', 'Documents & Ownership', 'Can I sell a car on behalf of a family member or friend?', 'Yes, you can. You will need a signed authorization letter (or official UAE Power of Attorney) from the registered vehicle owner along with valid UAE government-issued Emirates IDs for both the vehicle owner and the person completing the sale on their behalf.',
  0, 1, 1, 40
) ON DUPLICATE KEY UPDATE
  `category` = VALUES(`category`),
  `question` = VALUES(`question`),
  `answer` = VALUES(`answer`);

INSERT INTO `wtcb_faqs` (
  `legacy_key`, `category`, `question`, `answer`,
  `show_on_home`, `show_on_sell_page`, `is_active`, `sort_order`
) VALUES (
  'wp-faq-non-runner', 'Vehicle Eligibility', 'My car is a non-runner or damaged. Will you still buy it?', 'Yes, we purchase non-running, accident-affected, or mechanically faulty vehicles following a physical inspection. For non-functional cars that cannot be driven to our Al Quoz Car Buying Centre, simply contact us to schedule a home/recovery inspection appointment.',
  0, 1, 1, 41
) ON DUPLICATE KEY UPDATE
  `category` = VALUES(`category`),
  `question` = VALUES(`question`),
  `answer` = VALUES(`answer`);

INSERT INTO `wtcb_faqs` (
  `legacy_key`, `category`, `question`, `answer`,
  `show_on_home`, `show_on_sell_page`, `is_active`, `sort_order`
) VALUES (
  'wp-faq-import-cars', 'Vehicle Eligibility', 'Do you buy non-GCC or imported specification cars?', 'Yes. In addition to GCC-spec vehicles, we evaluate and buy American, European, Canadian, Japanese, and Chinese import specification cars registered in the UAE after factoring specification and history into our physical inspection.',
  0, 1, 1, 42
) ON DUPLICATE KEY UPDATE
  `category` = VALUES(`category`),
  `question` = VALUES(`question`),
  `answer` = VALUES(`answer`);

INSERT INTO `wtcb_faqs` (
  `legacy_key`, `category`, `question`, `answer`,
  `show_on_home`, `show_on_sell_page`, `is_active`, `sort_order`
) VALUES (
  'wp-faq-payment-guarantee', 'Payment & Security', 'How can I be sure that my payment is secure?', 'Every purchase is backed by an official, legally binding We The Car Buyers purchase agreement outlining all transaction terms before ownership transfer. You receive instant cash in hand or verify cleared bank transfer funds prior to handing over your vehicle.',
  0, 0, 1, 43
) ON DUPLICATE KEY UPDATE
  `category` = VALUES(`category`),
  `question` = VALUES(`question`),
  `answer` = VALUES(`answer`);
