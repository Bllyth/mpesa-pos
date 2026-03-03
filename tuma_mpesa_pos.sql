-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Mar 04, 2026 at 12:02 AM
-- Server version: 10.11.14-MariaDB-cll-lve
-- PHP Version: 8.4.18

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `richvioa_pos`
--

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_app_config`
--

CREATE TABLE `tuma_pos_app_config` (
  `key` varchar(50) NOT NULL,
  `value` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `tuma_pos_app_config`
--

INSERT INTO `tuma_pos_app_config` (`key`, `value`) VALUES
('account_number', ''),
('address', '00100, Westlands'),
('allow_duplicate_barcodes', '0'),
('barcode_content', 'id'),
('barcode_first_row', 'category'),
('barcode_font', 'Arial'),
('barcode_font_size', '10'),
('barcode_formats', '[]'),
('barcode_generate_if_empty', '0'),
('barcode_height', '50'),
('barcode_num_in_row', '2'),
('barcode_page_cellspacing', '20'),
('barcode_page_width', '100'),
('barcode_second_row', 'item_code'),
('barcode_third_row', 'unit_price'),
('barcode_type', 'C39'),
('barcode_width', '250'),
('cash_decimals', '2'),
('cash_rounding_code', '1'),
('category_dropdown', ''),
('company', 'Tuma POS'),
('company_logo', 'tuma.png'),
('country_codes', 'us'),
('currency_code', 'KES'),
('currency_decimals', '2'),
('currency_symbol', 'KES '),
('customer_reward_enable', '0'),
('dateformat', 'm/d/Y'),
('date_or_time_format', '0'),
('default_receivings_discount', '0'),
('default_receivings_discount_type', '0'),
('default_register_mode', 'sale'),
('default_sales_discount', '0'),
('default_sales_discount_type', '0'),
('default_tax_1_name', ''),
('default_tax_1_rate', ''),
('default_tax_2_name', ''),
('default_tax_2_rate', ''),
('default_tax_category', 'Standard'),
('default_tax_code', ''),
('default_tax_jurisdiction', ''),
('default_tax_rate', '8'),
('derive_sale_quantity', '0'),
('dinner_table_enable', '0'),
('email', 'info@tuma.co.ke'),
('email_receipt_check_behaviour', 'last'),
('enforce_privacy', '0'),
('fax', ''),
('financial_year', '1'),
('gcaptcha_enable', '0'),
('gcaptcha_secret_key', ''),
('gcaptcha_site_key', ''),
('giftcard_number', 'series'),
('image_allowed_types', 'gif,jpg,png'),
('image_max_height', '480'),
('image_max_size', '128'),
('image_max_width', '640'),
('include_hsn', '0'),
('invoice_default_comments', 'This is a default comment'),
('invoice_email_message', 'Dear {CU}, In attachment the receipt for sale {ISEQ}'),
('invoice_enable', '1'),
('invoice_type', 'invoice'),
('language', 'english'),
('language_code', 'en-GB'),
('last_used_invoice_number', '0'),
('last_used_quote_number', '0'),
('last_used_work_order_number', '0'),
('lines_per_page', '25'),
('line_sequence', '0'),
('login_form', ''),
('mailpath', '/usr/sbin/sendmail'),
('msg_msg', ''),
('msg_pwd', ''),
('msg_src', ''),
('msg_uid', ''),
('multi_pack_enabled', '0'),
('notify_horizontal_position', 'center'),
('notify_vertical_position', 'bottom'),
('number_locale', 'en_US'),
('payment_message', ''),
('payment_options_order', 'cashdebitcredit'),
('phone', '+254782411538'),
('print_bottom_margin', '0'),
('print_delay_autoreturn', '0'),
('print_footer', '0'),
('print_header', '0'),
('print_left_margin', '0'),
('print_receipt_check_behaviour', 'last'),
('print_right_margin', '0'),
('print_silently', '1'),
('print_top_margin', '0'),
('protocol', 'mail'),
('quantity_decimals', '0'),
('quote_default_comments', 'This is a default quote comment'),
('receipt_font_size', '12'),
('receipt_show_company_name', '1'),
('receipt_show_description', '1'),
('receipt_show_serialnumber', '1'),
('receipt_show_taxes', '0'),
('receipt_show_tax_ind', '0'),
('receipt_show_total_discount', '1'),
('receipt_template', 'receipt_default'),
('receiving_calculate_average_price', ''),
('recv_invoice_format', '{CO}'),
('return_policy', 'Test'),
('sales_invoice_format', '{CO}'),
('sales_quote_format', 'Q%y{QSEQ:6}'),
('smtp_crypto', 'ssl'),
('smtp_host', ''),
('smtp_pass', ''),
('smtp_port', '465'),
('smtp_timeout', '5'),
('smtp_user', ''),
('statistics', '1'),
('suggestions_first_column', 'name'),
('suggestions_second_column', ''),
('suggestions_third_column', ''),
('tax_decimals', '2'),
('tax_id', ''),
('tax_included', '0'),
('theme', 'flatly'),
('thousands_separator', '1'),
('timeformat', 'H:i:s'),
('timezone', 'Africa/Nairobi'),
('tuma_api_key', ''),
('tuma_callback_url', ''),
('tuma_email', ''),
('tuma_enabled', '1'),
('use_destination_based_tax', '0'),
('website', 'https://tuma.co.ke'),
('work_order_enable', '0'),
('work_order_format', 'W%y{WSEQ:6}');

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_attribute_definitions`
--

CREATE TABLE `tuma_pos_attribute_definitions` (
  `definition_id` int(10) NOT NULL,
  `definition_name` varchar(255) NOT NULL,
  `definition_type` varchar(45) NOT NULL,
  `definition_unit` varchar(16) DEFAULT NULL,
  `definition_flags` tinyint(1) NOT NULL,
  `definition_fk` int(10) DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_attribute_links`
--

CREATE TABLE `tuma_pos_attribute_links` (
  `attribute_id` int(11) DEFAULT NULL,
  `definition_id` int(11) NOT NULL,
  `item_id` int(11) DEFAULT NULL,
  `sale_id` int(11) DEFAULT NULL,
  `receiving_id` int(11) DEFAULT NULL,
  `generated_unique_column` varchar(255) GENERATED ALWAYS AS (case when `sale_id` is null and `receiving_id` is null and `item_id` is not null then concat(`definition_id`,'-',`item_id`) else NULL end) STORED
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_attribute_values`
--

CREATE TABLE `tuma_pos_attribute_values` (
  `attribute_id` int(11) NOT NULL,
  `attribute_value` varchar(255) DEFAULT NULL,
  `attribute_date` date DEFAULT NULL,
  `attribute_decimal` decimal(7,3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_cash_up`
--

CREATE TABLE `tuma_pos_cash_up` (
  `cashup_id` int(10) NOT NULL,
  `open_date` timestamp NULL DEFAULT current_timestamp(),
  `close_date` timestamp NULL DEFAULT NULL,
  `open_amount_cash` decimal(15,2) NOT NULL,
  `transfer_amount_cash` decimal(15,2) NOT NULL,
  `note` tinyint(4) NOT NULL DEFAULT 0,
  `closed_amount_cash` decimal(15,2) NOT NULL,
  `closed_amount_card` decimal(15,2) NOT NULL,
  `closed_amount_check` decimal(15,2) NOT NULL,
  `closed_amount_total` decimal(15,2) NOT NULL,
  `description` varchar(255) NOT NULL,
  `open_employee_id` int(10) NOT NULL,
  `close_employee_id` int(10) NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `closed_amount_due` decimal(15,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_customers`
--

CREATE TABLE `tuma_pos_customers` (
  `person_id` int(10) NOT NULL,
  `company_name` varchar(255) DEFAULT NULL,
  `account_number` varchar(255) DEFAULT NULL,
  `taxable` tinyint(1) NOT NULL DEFAULT 1,
  `tax_id` varchar(32) NOT NULL DEFAULT '',
  `sales_tax_code_id` int(11) DEFAULT NULL,
  `package_id` int(11) DEFAULT NULL,
  `points` int(11) DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `discount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `discount_type` tinyint(1) NOT NULL DEFAULT 0,
  `date` timestamp NOT NULL DEFAULT current_timestamp(),
  `employee_id` int(10) NOT NULL,
  `consent` tinyint(4) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_customers_packages`
--

CREATE TABLE `tuma_pos_customers_packages` (
  `package_id` int(11) NOT NULL,
  `package_name` varchar(255) DEFAULT NULL,
  `points_percent` float NOT NULL DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `tuma_pos_customers_packages`
--

INSERT INTO `tuma_pos_customers_packages` (`package_id`, `package_name`, `points_percent`, `deleted`) VALUES
(1, 'Default', 0, 0),
(2, 'Bronze', 10, 0),
(3, 'Silver', 20, 0),
(4, 'Gold', 30, 0),
(5, 'Premium', 50, 0);

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_customers_points`
--

CREATE TABLE `tuma_pos_customers_points` (
  `id` int(11) NOT NULL,
  `person_id` int(11) NOT NULL,
  `package_id` int(11) NOT NULL,
  `sale_id` int(11) NOT NULL,
  `points_earned` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_dinner_tables`
--

CREATE TABLE `tuma_pos_dinner_tables` (
  `dinner_table_id` int(11) NOT NULL,
  `name` varchar(30) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `tuma_pos_dinner_tables`
--

INSERT INTO `tuma_pos_dinner_tables` (`dinner_table_id`, `name`, `status`, `deleted`) VALUES
(1, 'Delivery', 0, 0),
(2, 'Take Away', 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_employees`
--

CREATE TABLE `tuma_pos_employees` (
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `person_id` int(10) NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `hash_version` tinyint(1) NOT NULL DEFAULT 2,
  `language` varchar(48) DEFAULT NULL,
  `language_code` varchar(8) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `tuma_pos_employees`
--

INSERT INTO `tuma_pos_employees` (`username`, `password`, `person_id`, `deleted`, `hash_version`, `language`, `language_code`) VALUES
('admin', '$2y$10$K7O39CpXiC1Jf5DtuUKr7Oc8YODMEm5WewDj9gRcuKdsrg8MbIhyu', 1, 0, 2, '', ''),
('guest', '$2y$10$K7O39CpXiC1Jf5DtuUKr7Oc8YODMEm5WewDj9gRcuKdsrg8MbIhyu', 2, 0, 2, '', '');

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_expenses`
--

CREATE TABLE `tuma_pos_expenses` (
  `expense_id` int(10) NOT NULL,
  `date` timestamp NULL DEFAULT current_timestamp(),
  `amount` decimal(15,2) NOT NULL,
  `payment_type` varchar(40) NOT NULL,
  `expense_category_id` int(11) NOT NULL,
  `description` varchar(255) NOT NULL,
  `employee_id` int(10) NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `supplier_tax_code` varchar(255) DEFAULT NULL,
  `tax_amount` decimal(15,2) DEFAULT NULL,
  `supplier_id` int(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_expense_categories`
--

CREATE TABLE `tuma_pos_expense_categories` (
  `expense_category_id` int(10) NOT NULL,
  `category_name` varchar(255) DEFAULT NULL,
  `category_description` varchar(255) NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_giftcards`
--

CREATE TABLE `tuma_pos_giftcards` (
  `record_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `giftcard_id` int(11) NOT NULL,
  `giftcard_number` varchar(255) DEFAULT NULL,
  `value` decimal(15,2) NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `person_id` int(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_grants`
--

CREATE TABLE `tuma_pos_grants` (
  `permission_id` varchar(255) NOT NULL,
  `person_id` int(10) NOT NULL,
  `menu_group` varchar(32) DEFAULT 'home'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `tuma_pos_grants`
--

INSERT INTO `tuma_pos_grants` (`permission_id`, `person_id`, `menu_group`) VALUES
('attributes', 1, 'office'),
('cashups', 1, 'home'),
('config', 1, 'office'),
('customers', 1, 'home'),
('employees', 1, 'office'),
('expenses', 1, 'home'),
('expenses_categories', 1, 'office'),
('giftcards', 1, 'home'),
('giftcards', 2, 'home'),
('home', 1, 'office'),
('home', 2, 'home'),
('items', 1, 'home'),
('items', 2, 'home'),
('items_stock', 1, '--'),
('items_stock', 2, '--'),
('item_kits', 1, 'home'),
('messages', 1, 'home'),
('office', 1, 'home'),
('office', 2, 'home'),
('receivings', 1, 'home'),
('receivings', 2, 'home'),
('receivings_stock', 1, '--'),
('receivings_stock', 2, '--'),
('reports', 1, 'home'),
('reports', 2, 'home'),
('reports_categories', 1, '--'),
('reports_customers', 1, '--'),
('reports_discounts', 1, '--'),
('reports_employees', 1, '--'),
('reports_expenses_categories', 1, '--'),
('reports_inventory', 1, '--'),
('reports_inventory', 2, '--'),
('reports_items', 1, '--'),
('reports_payments', 1, '--'),
('reports_payments', 2, '--'),
('reports_receivings', 1, '--'),
('reports_sales', 1, '--'),
('reports_sales', 2, '--'),
('reports_sales_taxes', 1, '--'),
('reports_suppliers', 1, '--'),
('reports_taxes', 1, '--'),
('sales', 1, 'home'),
('sales', 2, 'home'),
('sales_change_price', 1, '--'),
('sales_delete', 1, '--'),
('sales_stock', 1, '--'),
('sales_stock', 2, '--'),
('suppliers', 1, 'home'),
('suppliers', 2, 'home');

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_inventory`
--

CREATE TABLE `tuma_pos_inventory` (
  `trans_id` int(11) NOT NULL,
  `trans_items` int(11) NOT NULL DEFAULT 0,
  `trans_user` int(11) NOT NULL DEFAULT 0,
  `trans_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `trans_comment` text NOT NULL,
  `trans_location` int(11) NOT NULL,
  `trans_inventory` decimal(15,3) NOT NULL DEFAULT 0.000
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `tuma_pos_inventory`
--

INSERT INTO `tuma_pos_inventory` (`trans_id`, `trans_items`, `trans_user`, `trans_date`, `trans_comment`, `trans_location`, `trans_inventory`) VALUES
(1, 1, 1, '2026-03-03 05:37:43', 'Manual Edit of Quantity', 1, 10.000),
(2, 1, 1, '2026-03-03 05:52:41', 'POS 1', 1, -1.000),
(3, 1, 1, '2026-03-03 06:19:35', 'POS 2', 1, -2.000),
(4, 1, 1, '2026-03-03 14:38:51', 'POS 3', 1, -1.000),
(5, 1, 1, '2026-03-03 14:41:11', 'POS 4', 1, -1.000),
(6, 1, 1, '2026-03-03 14:49:02', 'POS 5', 1, -1.000),
(7, 1, 1, '2026-03-03 15:02:10', 'POS 6', 1, -1.000),
(8, 1, 1, '2026-03-03 20:46:44', 'POS 7', 1, -1.000);

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_items`
--

CREATE TABLE `tuma_pos_items` (
  `name` varchar(255) NOT NULL,
  `category` varchar(255) NOT NULL,
  `supplier_id` int(11) DEFAULT NULL,
  `item_number` varchar(255) DEFAULT NULL,
  `description` varchar(255) NOT NULL,
  `cost_price` decimal(15,2) NOT NULL,
  `unit_price` decimal(15,2) NOT NULL,
  `reorder_level` decimal(15,3) NOT NULL DEFAULT 0.000,
  `receiving_quantity` decimal(15,3) NOT NULL DEFAULT 1.000,
  `item_id` int(10) NOT NULL,
  `pic_filename` varchar(255) DEFAULT NULL,
  `allow_alt_description` tinyint(1) NOT NULL,
  `is_serialized` tinyint(1) NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `stock_type` tinyint(1) NOT NULL DEFAULT 0,
  `item_type` tinyint(1) NOT NULL DEFAULT 0,
  `tax_category_id` int(10) DEFAULT NULL,
  `qty_per_pack` decimal(15,3) NOT NULL DEFAULT 1.000,
  `pack_name` varchar(8) DEFAULT 'Each',
  `low_sell_item_id` int(10) DEFAULT 0,
  `hsn_code` varchar(32) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `tuma_pos_items`
--

INSERT INTO `tuma_pos_items` (`name`, `category`, `supplier_id`, `item_number`, `description`, `cost_price`, `unit_price`, `reorder_level`, `receiving_quantity`, `item_id`, `pic_filename`, `allow_alt_description`, `is_serialized`, `deleted`, `stock_type`, `item_type`, `tax_category_id`, `qty_per_pack`, `pack_name`, `low_sell_item_id`, `hsn_code`) VALUES
('test', 'test', NULL, '1234', '', 10.00, 5.00, 1.000, 10.000, 1, NULL, 0, 0, 0, 0, 0, NULL, 1.000, 'Each', 1, '');

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_items_taxes`
--

CREATE TABLE `tuma_pos_items_taxes` (
  `item_id` int(10) NOT NULL,
  `name` varchar(255) NOT NULL,
  `percent` decimal(15,3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_item_kits`
--

CREATE TABLE `tuma_pos_item_kits` (
  `item_kit_id` int(11) NOT NULL,
  `item_kit_number` varchar(255) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `description` varchar(255) NOT NULL,
  `item_id` int(10) NOT NULL DEFAULT 0,
  `kit_discount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `kit_discount_type` tinyint(1) NOT NULL DEFAULT 0,
  `price_option` tinyint(1) NOT NULL DEFAULT 0,
  `print_option` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `tuma_pos_item_kits`
--

INSERT INTO `tuma_pos_item_kits` (`item_kit_id`, `item_kit_number`, `name`, `description`, `item_id`, `kit_discount`, `kit_discount_type`, `price_option`, `print_option`) VALUES
(1, '1234', 'test', '', 0, 0.00, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_item_kit_items`
--

CREATE TABLE `tuma_pos_item_kit_items` (
  `item_kit_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL,
  `quantity` decimal(15,3) NOT NULL,
  `kit_sequence` int(3) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_item_quantities`
--

CREATE TABLE `tuma_pos_item_quantities` (
  `item_id` int(11) NOT NULL,
  `location_id` int(11) NOT NULL,
  `quantity` decimal(15,3) NOT NULL DEFAULT 0.000
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `tuma_pos_item_quantities`
--

INSERT INTO `tuma_pos_item_quantities` (`item_id`, `location_id`, `quantity`) VALUES
(1, 1, 2.000);

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_migrations`
--

CREATE TABLE `tuma_pos_migrations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `version` varchar(255) NOT NULL,
  `class` varchar(255) NOT NULL,
  `group` varchar(255) NOT NULL,
  `namespace` varchar(255) NOT NULL,
  `time` int(11) NOT NULL,
  `batch` int(11) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tuma_pos_migrations`
--

INSERT INTO `tuma_pos_migrations` (`id`, `version`, `class`, `group`, `namespace`, `time`, `batch`) VALUES
(1, '20170501150000', 'App\\Database\\Migrations\\Migration_Upgrade_To_3_1_1', 'default', 'App', 1772544832, 1),
(2, '20170502221506', 'App\\Database\\Migrations\\Migration_Sales_Tax_Data', 'default', 'App', 1772544832, 1),
(3, '20180225100000', 'App\\Database\\Migrations\\Migration_Upgrade_To_3_2_0', 'default', 'App', 1772544832, 1),
(4, '20180501100000', 'App\\Database\\Migrations\\Migration_Upgrade_To_3_2_1', 'default', 'App', 1772544832, 1),
(5, '20181015100000', 'App\\Database\\Migrations\\Migration_Attributes', 'default', 'App', 1772544833, 1),
(6, '20190111270000', 'App\\Database\\Migrations\\Migration_Upgrade_To_3_3_0', 'default', 'App', 1772544833, 1),
(7, '20190129212600', 'App\\Database\\Migrations\\Migration_IndiaGST', 'default', 'App', 1772544833, 1),
(8, '20190213210000', 'App\\Database\\Migrations\\Migration_IndiaGST1', 'default', 'App', 1772544833, 1),
(9, '20190220210000', 'App\\Database\\Migrations\\Migration_IndiaGST2', 'default', 'App', 1772544833, 1),
(10, '20190301124900', 'App\\Database\\Migrations\\Migration_decimal_attribute_type', 'default', 'App', 1772544833, 1),
(11, '20190317102600', 'App\\Database\\Migrations\\Migration_add_iso_4217', 'default', 'App', 1772544833, 1),
(12, '20190427100000', 'App\\Database\\Migrations\\Migration_PaymentTracking', 'default', 'App', 1772544833, 1),
(13, '20190502100000', 'App\\Database\\Migrations\\Migration_RefundTracking', 'default', 'App', 1772544833, 1),
(14, '20190612100000', 'App\\Database\\Migrations\\Migration_DBFix', 'default', 'App', 1772544833, 1),
(15, '20190615100000', 'App\\Database\\Migrations\\Migration_fix_attribute_datetime', 'default', 'App', 1772544833, 1),
(16, '20190712150200', 'App\\Database\\Migrations\\Migration_fix_empty_reports', 'default', 'App', 1772544833, 1),
(17, '20191008100000', 'App\\Database\\Migrations\\Migration_receipttaxindicator', 'default', 'App', 1772544833, 1),
(18, '20191231100000', 'App\\Database\\Migrations\\Migration_PaymentDateFix', 'default', 'App', 1772544833, 1),
(19, '20200125100000', 'App\\Database\\Migrations\\Migration_SalesChangePrice', 'default', 'App', 1772544833, 1),
(20, '20200202000000', 'App\\Database\\Migrations\\Migration_TaxAmount', 'default', 'App', 1772544833, 1),
(21, '20200215100000', 'App\\Database\\Migrations\\Migration_taxgroupconstraint', 'default', 'App', 1772544833, 1),
(22, '20200508000000', 'App\\Database\\Migrations\\Migration_image_upload_defaults', 'default', 'App', 1772544833, 1),
(23, '20200819000000', 'App\\Database\\Migrations\\Migration_modify_attr_links_constraint', 'default', 'App', 1772544833, 1),
(24, '20201108100000', 'App\\Database\\Migrations\\Migration_cashrounding', 'default', 'App', 1772544833, 1),
(25, '20201110000000', 'App\\Database\\Migrations\\Migration_add_item_kit_number', 'default', 'App', 1772544833, 1),
(26, '20210103000000', 'App\\Database\\Migrations\\Migration_modify_session_datatype', 'default', 'App', 1772544833, 1),
(27, '20210422000000', 'App\\Database\\Migrations\\Migration_database_optimizations', 'default', 'App', 1772544834, 1),
(28, '20210422000001', 'App\\Database\\Migrations\\Migration_remove_duplicate_links', 'default', 'App', 1772544834, 1),
(29, '20210714140000', 'App\\Database\\Migrations\\Migration_move_expenses_categories', 'default', 'App', 1772544834, 1),
(30, '20220127000000', 'App\\Database\\Migrations\\Convert_to_ci4', 'default', 'App', 1772544834, 1),
(31, '20230307000000', 'App\\Database\\Migrations\\IntToTinyint', 'default', 'App', 1772544834, 1),
(32, '20230412000000', 'App\\Database\\Migrations\\Migration_add_missing_config', 'default', 'App', 1772544834, 1),
(33, '20230412000001', 'App\\Database\\Migrations\\Migration_drop_account_number_index', 'default', 'App', 1772544834, 1),
(34, '20240319000000', 'App\\Database\\Migrations\\Migration_Convert_Barcode_Types', 'default', 'App', 1772544834, 1),
(35, '20240630000001', 'App\\Database\\Migrations\\Migration_fix_keys_for_db_upgrade', 'default', 'App', 1772544834, 1),
(36, '20240826000000', 'App\\Database\\Migrations\\fix_duplicate_attributes', 'default', 'App', 1772544835, 1),
(37, '20250213000000', 'App\\Database\\Migrations\\Migration_Attributes_fix_cascading_delete', 'default', 'App', 1772544835, 1),
(38, '20250425000000', 'App\\Database\\Migrations\\Migration_sessions_migration', 'default', 'App', 1772544835, 1),
(39, '20250519000000', 'App\\Database\\Migrations\\MigrationOptimizationIndices', 'default', 'App', 1772544835, 1),
(40, '20250522000000', 'App\\Database\\Migrations\\AttributeLinksUniqueConstraint', 'default', 'App', 1772544835, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_modules`
--

CREATE TABLE `tuma_pos_modules` (
  `name_lang_key` varchar(255) NOT NULL,
  `desc_lang_key` varchar(255) NOT NULL,
  `sort` int(10) NOT NULL,
  `module_id` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `tuma_pos_modules`
--

INSERT INTO `tuma_pos_modules` (`name_lang_key`, `desc_lang_key`, `sort`, `module_id`) VALUES
('module_attributes', 'module_attributes_desc', 107, 'attributes'),
('module_cashups', 'module_cashups_desc', 110, 'cashups'),
('module_config', 'module_config_desc', 900, 'config'),
('module_customers', 'module_customers_desc', 10, 'customers'),
('module_employees', 'module_employees_desc', 80, 'employees'),
('module_expenses', 'module_expenses_desc', 108, 'expenses'),
('module_expenses_categories', 'module_expenses_categories_desc', 109, 'expenses_categories'),
('module_giftcards', 'module_giftcards_desc', 90, 'giftcards'),
('module_home', 'module_home_desc', 1, 'home'),
('module_items', 'module_items_desc', 20, 'items'),
('module_item_kits', 'module_item_kits_desc', 30, 'item_kits'),
('module_messages', 'module_messages_desc', 98, 'messages'),
('module_office', 'module_office_desc', 999, 'office'),
('module_receivings', 'module_receivings_desc', 60, 'receivings'),
('module_reports', 'module_reports_desc', 50, 'reports'),
('module_sales', 'module_sales_desc', 70, 'sales'),
('module_suppliers', 'module_suppliers_desc', 40, 'suppliers'),
('module_taxes', 'module_taxes_desc', 105, 'taxes');

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_people`
--

CREATE TABLE `tuma_pos_people` (
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `gender` int(1) DEFAULT NULL,
  `phone_number` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `address_1` varchar(255) NOT NULL,
  `address_2` varchar(255) NOT NULL,
  `city` varchar(255) NOT NULL,
  `state` varchar(255) NOT NULL,
  `zip` varchar(255) NOT NULL,
  `country` varchar(255) NOT NULL,
  `comments` text NOT NULL,
  `person_id` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `tuma_pos_people`
--

INSERT INTO `tuma_pos_people` (`first_name`, `last_name`, `gender`, `phone_number`, `email`, `address_1`, `address_2`, `city`, `state`, `zip`, `country`, `comments`, `person_id`) VALUES
('John', 'Doe', NULL, '555-555-5555', 'support@tuma.co.ke', 'Address 1', '', '', '', '', '', '', 1),
('Test', 'Account', NULL, '', 'test@tuma.co.ke', '', '', '', '', '', '', '', 2);

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_permissions`
--

CREATE TABLE `tuma_pos_permissions` (
  `permission_id` varchar(255) NOT NULL,
  `module_id` varchar(255) NOT NULL,
  `location_id` int(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `tuma_pos_permissions`
--

INSERT INTO `tuma_pos_permissions` (`permission_id`, `module_id`, `location_id`) VALUES
('attributes', 'attributes', NULL),
('cashups', 'cashups', NULL),
('config', 'config', NULL),
('customers', 'customers', NULL),
('employees', 'employees', NULL),
('expenses', 'expenses', NULL),
('expenses_categories', 'expenses_categories', NULL),
('giftcards', 'giftcards', NULL),
('home', 'home', NULL),
('items', 'items', NULL),
('items_stock', 'items', 1),
('item_kits', 'item_kits', NULL),
('messages', 'messages', NULL),
('office', 'office', NULL),
('receivings', 'receivings', NULL),
('receivings_stock', 'receivings', 1),
('reports', 'reports', NULL),
('reports_categories', 'reports', NULL),
('reports_customers', 'reports', NULL),
('reports_discounts', 'reports', NULL),
('reports_employees', 'reports', NULL),
('reports_expenses_categories', 'reports', NULL),
('reports_inventory', 'reports', NULL),
('reports_items', 'reports', NULL),
('reports_payments', 'reports', NULL),
('reports_receivings', 'reports', NULL),
('reports_sales', 'reports', NULL),
('reports_sales_taxes', 'reports', NULL),
('reports_suppliers', 'reports', NULL),
('reports_taxes', 'reports', NULL),
('sales', 'sales', NULL),
('sales_change_price', 'sales', NULL),
('sales_delete', 'sales', NULL),
('sales_stock', 'sales', 1),
('suppliers', 'suppliers', NULL),
('taxes', 'taxes', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_receivings`
--

CREATE TABLE `tuma_pos_receivings` (
  `receiving_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `supplier_id` int(10) DEFAULT NULL,
  `employee_id` int(10) NOT NULL DEFAULT 0,
  `comment` text NOT NULL,
  `receiving_id` int(10) NOT NULL,
  `payment_type` varchar(20) DEFAULT NULL,
  `reference` varchar(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_receivings_items`
--

CREATE TABLE `tuma_pos_receivings_items` (
  `receiving_id` int(10) NOT NULL DEFAULT 0,
  `item_id` int(10) NOT NULL DEFAULT 0,
  `description` varchar(30) DEFAULT NULL,
  `serialnumber` varchar(30) DEFAULT NULL,
  `line` int(3) NOT NULL,
  `quantity_purchased` decimal(15,3) NOT NULL DEFAULT 0.000,
  `item_cost_price` decimal(15,2) NOT NULL,
  `item_unit_price` decimal(15,2) NOT NULL,
  `discount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `discount_type` tinyint(1) NOT NULL DEFAULT 0,
  `item_location` int(11) NOT NULL,
  `receiving_quantity` decimal(15,3) NOT NULL DEFAULT 1.000
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_sales`
--

CREATE TABLE `tuma_pos_sales` (
  `sale_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `customer_id` int(10) DEFAULT NULL,
  `employee_id` int(10) NOT NULL DEFAULT 0,
  `comment` text NOT NULL,
  `invoice_number` varchar(32) DEFAULT NULL,
  `dinner_table_id` int(11) DEFAULT NULL,
  `sale_id` int(10) NOT NULL,
  `quote_number` varchar(32) DEFAULT NULL,
  `sale_status` tinyint(1) NOT NULL DEFAULT 0,
  `work_order_number` varchar(32) DEFAULT NULL,
  `sale_type` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `tuma_pos_sales`
--

INSERT INTO `tuma_pos_sales` (`sale_time`, `customer_id`, `employee_id`, `comment`, `invoice_number`, `dinner_table_id`, `sale_id`, `quote_number`, `sale_status`, `work_order_number`, `sale_type`) VALUES
('2026-03-03 05:52:41', NULL, 1, '', NULL, NULL, 1, NULL, 0, NULL, 0),
('2026-03-03 06:19:35', NULL, 1, '', NULL, NULL, 2, NULL, 0, NULL, 0),
('2026-03-03 14:38:51', NULL, 1, '', NULL, NULL, 3, NULL, 0, NULL, 0),
('2026-03-03 14:41:11', NULL, 1, '', NULL, NULL, 4, NULL, 0, NULL, 0),
('2026-03-03 14:49:02', NULL, 1, '', NULL, NULL, 5, NULL, 0, NULL, 0),
('2026-03-03 15:02:10', NULL, 1, '', NULL, NULL, 6, NULL, 0, NULL, 0),
('2026-03-03 20:46:44', NULL, 1, '', NULL, NULL, 7, NULL, 0, NULL, 0);

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_sales_items`
--

CREATE TABLE `tuma_pos_sales_items` (
  `sale_id` int(10) NOT NULL DEFAULT 0,
  `item_id` int(10) NOT NULL DEFAULT 0,
  `description` varchar(255) DEFAULT NULL,
  `serialnumber` varchar(30) DEFAULT NULL,
  `line` int(3) NOT NULL DEFAULT 0,
  `quantity_purchased` decimal(15,3) NOT NULL DEFAULT 0.000,
  `item_cost_price` decimal(15,2) NOT NULL,
  `item_unit_price` decimal(15,2) NOT NULL,
  `discount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `discount_type` tinyint(1) NOT NULL DEFAULT 0,
  `item_location` int(11) NOT NULL,
  `print_option` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `tuma_pos_sales_items`
--

INSERT INTO `tuma_pos_sales_items` (`sale_id`, `item_id`, `description`, `serialnumber`, `line`, `quantity_purchased`, `item_cost_price`, `item_unit_price`, `discount`, `discount_type`, `item_location`, `print_option`) VALUES
(1, 1, '', '', 1, 1.000, 10.00, 5.00, 0.00, 0, 1, 0),
(2, 1, '', '', 1, 2.000, 10.00, 5.00, 0.00, 0, 1, 0),
(3, 1, '', '', 1, 1.000, 10.00, 5.00, 0.00, 0, 1, 0),
(4, 1, '', '', 1, 1.000, 10.00, 5.00, 0.00, 0, 1, 0),
(5, 1, '', '', 1, 1.000, 10.00, 5.00, 0.00, 0, 1, 0),
(6, 1, '', '', 1, 1.000, 10.00, 5.00, 0.00, 0, 1, 0),
(7, 1, '', '', 1, 1.000, 10.00, 5.00, 0.00, 0, 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_sales_items_taxes`
--

CREATE TABLE `tuma_pos_sales_items_taxes` (
  `sale_id` int(10) NOT NULL,
  `item_id` int(10) NOT NULL,
  `line` int(3) NOT NULL DEFAULT 0,
  `name` varchar(255) NOT NULL,
  `percent` decimal(15,4) NOT NULL DEFAULT 0.0000,
  `tax_type` tinyint(1) NOT NULL DEFAULT 0,
  `rounding_code` tinyint(1) NOT NULL DEFAULT 0,
  `cascade_sequence` tinyint(1) NOT NULL DEFAULT 0,
  `item_tax_amount` decimal(15,4) NOT NULL DEFAULT 0.0000,
  `sales_tax_code_id` int(11) DEFAULT NULL,
  `jurisdiction_id` int(11) DEFAULT NULL,
  `tax_category_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_sales_payments`
--

CREATE TABLE `tuma_pos_sales_payments` (
  `payment_id` int(11) NOT NULL,
  `sale_id` int(10) NOT NULL,
  `payment_type` varchar(40) NOT NULL,
  `payment_amount` decimal(15,2) NOT NULL,
  `cash_refund` decimal(15,2) NOT NULL DEFAULT 0.00,
  `cash_adjustment` tinyint(4) NOT NULL DEFAULT 0,
  `employee_id` int(11) DEFAULT NULL,
  `payment_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `reference_code` varchar(40) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `tuma_pos_sales_payments`
--

INSERT INTO `tuma_pos_sales_payments` (`payment_id`, `sale_id`, `payment_type`, `payment_amount`, `cash_refund`, `cash_adjustment`, `employee_id`, `payment_time`, `reference_code`) VALUES
(1, 1, 'Cash', 5.00, 0.00, 0, 1, '2026-03-03 13:52:41', ''),
(2, 2, 'M-Pesa', 10.00, 0.00, 0, 1, '2026-03-03 14:19:35', ''),
(3, 3, 'M-Pesa', 5.00, 0.00, 0, 1, '2026-03-03 14:38:51', ''),
(4, 4, 'M-Pesa', 5.00, 0.00, 0, 1, '2026-03-03 14:41:11', ''),
(5, 5, 'M-Pesa', 5.00, 0.00, 0, 1, '2026-03-03 14:49:02', ''),
(6, 6, 'M-Pesa', 5.00, 0.00, 0, 1, '2026-03-03 15:02:10', ''),
(7, 7, 'M-Pesa', 5.00, 0.00, 0, 1, '2026-03-03 20:46:44', '');

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_sales_reward_points`
--

CREATE TABLE `tuma_pos_sales_reward_points` (
  `id` int(11) NOT NULL,
  `sale_id` int(11) NOT NULL,
  `earned` float NOT NULL,
  `used` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_sales_taxes`
--

CREATE TABLE `tuma_pos_sales_taxes` (
  `sales_taxes_id` int(11) NOT NULL,
  `sale_id` int(10) NOT NULL,
  `jurisdiction_id` int(11) DEFAULT NULL,
  `tax_category_id` int(11) DEFAULT NULL,
  `tax_type` smallint(2) NOT NULL,
  `tax_group` varchar(32) NOT NULL,
  `sale_tax_basis` decimal(15,4) NOT NULL,
  `sale_tax_amount` decimal(15,4) NOT NULL,
  `print_sequence` tinyint(1) NOT NULL DEFAULT 0,
  `name` varchar(255) NOT NULL,
  `tax_rate` decimal(15,4) NOT NULL,
  `sales_tax_code_id` int(11) DEFAULT NULL,
  `rounding_code` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_sessions`
--

CREATE TABLE `tuma_pos_sessions` (
  `id` varchar(128) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  `data` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tuma_pos_sessions`
--

INSERT INTO `tuma_pos_sessions` (`id`, `ip_address`, `timestamp`, `data`) VALUES
('tuma_pos_session:066a19e04116e602470b5d9c587a9ff2', '157.143.20.242', '2026-03-03 14:34:46', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323534383438363b5f63695f70726576696f75735f75726c7c733a34353a2268747470733a2f2f7777772e706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f223b),
('tuma_pos_session:0f4a6ee13f57bf7569cac026089f4dd5', '157.143.20.242', '2026-03-03 14:34:45', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323534383438353b5f63695f70726576696f75735f75726c7c733a34353a2268747470733a2f2f7777772e706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f223b),
('tuma_pos_session:1ab028e09f202d039a4cb67740653f6e', '84.21.171.200', '2026-03-03 13:53:48', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323534363032383b5f63695f70726576696f75735f75726c7c733a35343a2268747470733a2f2f706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f74756d612f63616c6c6261636b223b),
('tuma_pos_session:1ad2ab3df9a2bf856d0000ce73e59dd7', '157.143.20.242', '2026-03-03 14:34:48', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323534383438383b5f63695f70726576696f75735f75726c7c733a34353a2268747470733a2f2f7777772e706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f223b),
('tuma_pos_session:209852c92df01d532d50a80e86b5c2db', '23.27.145.75', '2026-03-03 19:20:54', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323536353635333b5f63695f70726576696f75735f75726c7c733a34353a2268747470733a2f2f7777772e706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f223b),
('tuma_pos_session:24cb6abad1238a6c4041a1fcd97c60f0', '23.27.145.10', '2026-03-03 15:22:09', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323535313332393b5f63695f70726576696f75735f75726c7c733a34353a2268747470733a2f2f7777772e706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f223b),
('tuma_pos_session:2644adc63cce0e774f5034797f079f3a', '84.21.171.200', '2026-03-03 14:41:04', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323534383836343b5f63695f70726576696f75735f75726c7c733a35343a2268747470733a2f2f706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f74756d612f63616c6c6261636b223b),
('tuma_pos_session:2ac05afef6edb033b97cb35279e52c8d', '41.72.199.153', '2026-03-03 14:48:06', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323534393238363b5f63695f70726576696f75735f75726c7c733a34313a2268747470733a2f2f706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f223b),
('tuma_pos_session:34fea7d55df93a9e398bc9e158083c07', '84.21.171.200', '2026-03-03 14:19:28', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323534373536383b5f63695f70726576696f75735f75726c7c733a35343a2268747470733a2f2f706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f74756d612f63616c6c6261636b223b),
('tuma_pos_session:3f12a2f0369579d2ec7c8f4c15b161da', '102.204.4.14', '2026-03-03 21:01:04', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323537313635383b5f63695f70726576696f75735f75726c7c733a34353a2268747470733a2f2f706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f686f6d65223b706572736f6e5f69647c733a313a2231223b6d656e755f67726f75707c733a343a22686f6d65223b),
('tuma_pos_session:43d43c8a9e780da75f237b59b60586d2', '84.21.171.200', '2026-03-03 14:08:01', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323534363838313b5f63695f70726576696f75735f75726c7c733a35343a2268747470733a2f2f706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f74756d612f63616c6c6261636b223b),
('tuma_pos_session:44652d2d5a7f5de1091fda129bf8a8f6', '84.21.171.200', '2026-03-03 20:46:37', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323537303739373b5f63695f70726576696f75735f75726c7c733a35343a2268747470733a2f2f706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f74756d612f63616c6c6261636b223b),
('tuma_pos_session:543077e8982e7b061863e23f60c940a4', '41.72.199.153', '2026-03-03 15:03:09', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323534393937393b5f63695f70726576696f75735f75726c7c733a34353a2268747470733a2f2f706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f686f6d65223b706572736f6e5f69647c733a313a2231223b6d656e755f67726f75707c733a343a22686f6d65223b616c6c6f775f74656d705f6974656d737c693a313b73616c655f69647c693a2d313b73616c65735f6c6f636174696f6e7c693a313b73616c65735f656d706c6f7965657c693a313b636173685f61646a7573746d656e745f616d6f756e747c643a303b6974656d5f6c6f636174696f6e7c733a313a2231223b726563765f636172747c613a303a7b7d726563765f6d6f64657c733a373a2272656365697665223b726563765f737570706c6965727c693a2d313b73616c65735f637573746f6d65727c693a2d313b636173685f726f756e64696e677c693a303b636173685f6d6f64657c693a303b73616c65735f6d6f64657c733a343a2273616c65223b),
('tuma_pos_session:644493bda292b6b1757f56f35a565855', '66.249.93.99', '2026-03-03 20:46:55', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323537303831343b5f63695f70726576696f75735f75726c7c733a34363a2268747470733a2f2f706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f6c6f67696e223b),
('tuma_pos_session:7596eb279db64fc5a6cba343acc9199c', '66.249.93.99', '2026-03-03 20:46:54', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323537303831343b),
('tuma_pos_session:7b915106f5f07e3e8ebe5ec3579a8fb8', '167.94.138.164', '2026-03-03 15:38:56', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323535323333363b5f63695f70726576696f75735f75726c7c733a34303a22687474703a2f2f706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f223b),
('tuma_pos_session:7b9d1a0ba1d7a3ca0651a5c2daed90f5', '34.45.231.102', '2026-03-03 16:08:04', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323535343038343b5f63695f70726576696f75735f75726c7c733a34303a22687474703a2f2f706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f223b),
('tuma_pos_session:88075019e709ebd6ea439d9e4b6ff545', '66.249.93.97', '2026-03-03 20:45:59', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323537303735393b5f63695f70726576696f75735f75726c7c733a34363a2268747470733a2f2f706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f6c6f67696e223b),
('tuma_pos_session:8b36a6b74deae019b5738423607f9ec8', '167.94.138.164', '2026-03-03 15:38:52', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323535323333323b5f63695f70726576696f75735f75726c7c733a34303a22687474703a2f2f706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f223b),
('tuma_pos_session:926404a604fb99a0922bf67eac86d3cb', '34.45.231.102', '2026-03-03 15:39:45', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323535323338353b5f63695f70726576696f75735f75726c7c733a34303a22687474703a2f2f706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f223b),
('tuma_pos_session:92708b8fbc76d8742772522385cca1f6', '84.21.171.200', '2026-03-03 14:19:20', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323534373536303b5f63695f70726576696f75735f75726c7c733a35343a2268747470733a2f2f706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f74756d612f63616c6c6261636b223b),
('tuma_pos_session:92f817a99f24337323e587ba80592f8a', '157.143.20.242', '2026-03-03 14:34:51', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323534383439313b5f63695f70726576696f75735f75726c7c733a34353a2268747470733a2f2f7777772e706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f223b),
('tuma_pos_session:93710971edccde7aa116f4628ec0b2d8', '84.21.171.200', '2026-03-03 14:48:56', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323534393333363b5f63695f70726576696f75735f75726c7c733a35343a2268747470733a2f2f706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f74756d612f63616c6c6261636b223b),
('tuma_pos_session:976d5b6880e1cd305ec38c2eaa8e8c8b', '34.91.212.219', '2026-03-03 14:19:58', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323534373539383b5f63695f70726576696f75735f75726c7c733a34353a2268747470733a2f2f7777772e706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f223b),
('tuma_pos_session:9c0ea388f0d1ceffd15712053cc853ae', '34.123.2.86', '2026-03-03 14:18:10', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323534373439303b5f63695f70726576696f75735f75726c7c733a34303a22687474703a2f2f706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f223b),
('tuma_pos_session:9f06d3c9591e7957346f9bdbdb527975', '102.204.4.14', '2026-03-03 20:46:53', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323537303735313b5f63695f70726576696f75735f75726c7c733a35333a2268747470733a2f2f706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f73616c65732f6d616e616765223b706572736f6e5f69647c733a313a2231223b6d656e755f67726f75707c733a343a22686f6d65223b616c6c6f775f74656d705f6974656d737c693a313b73616c655f69647c693a2d313b73616c65735f6c6f636174696f6e7c693a313b73616c65735f637573746f6d65727c693a2d313b),
('tuma_pos_session:a95d9c2a897246d980f673bb93e6f0f3', '157.143.20.242', '2026-03-03 14:34:51', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323534383439313b5f63695f70726576696f75735f75726c7c733a34353a2268747470733a2f2f7777772e706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f223b),
('tuma_pos_session:b86ad30a30824d75217fed1750216e89', '136.119.73.173', '2026-03-03 14:20:59', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323534373635393b5f63695f70726576696f75735f75726c7c733a34303a22687474703a2f2f706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f223b),
('tuma_pos_session:bcba5ae3f915621083f52bc7c4db428b', '84.21.171.200', '2026-03-03 15:02:04', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323535303132343b5f63695f70726576696f75735f75726c7c733a35343a2268747470733a2f2f706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f74756d612f63616c6c6261636b223b),
('tuma_pos_session:c242d1fde423a3d3bc06b42b72f4f7c4', '84.21.171.200', '2026-03-03 14:38:41', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323534383732313b5f63695f70726576696f75735f75726c7c733a35343a2268747470733a2f2f706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f74756d612f63616c6c6261636b223b),
('tuma_pos_session:d270e7ed9925f509fab45ff2ad9bbe7c', '41.72.199.153', '2026-03-03 14:18:54', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323534373533343b5f63695f70726576696f75735f75726c7c733a34313a2268747470733a2f2f706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f223b),
('tuma_pos_session:d7aea70bf5761894516985000a20fcbc', '102.5.137.60', '2026-03-03 20:41:06', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323537303433313b5f63695f70726576696f75735f75726c7c733a34353a2268747470733a2f2f706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f686f6d65223b706572736f6e5f69647c733a313a2231223b6d656e755f67726f75707c733a343a22686f6d65223b616c6c6f775f74656d705f6974656d737c693a313b73616c655f69647c693a2d313b636173685f726f756e64696e677c693a303b636173685f6d6f64657c693a303b73616c65735f636172747c613a313a7b693a313b613a32353a7b733a373a226974656d5f6964223b733a313a2231223b733a31333a226974656d5f6c6f636174696f6e223b693a313b733a31303a2273746f636b5f6e616d65223b733a353a2273746f636b223b733a343a226c696e65223b693a313b733a343a226e616d65223b733a343a2274657374223b733a31313a226974656d5f6e756d626572223b733a343a2231323334223b733a31363a226174747269627574655f76616c756573223b4e3b733a31383a226174747269627574655f647476616c756573223b4e3b733a31313a226465736372697074696f6e223b733a303a22223b733a31323a2273657269616c6e756d626572223b733a303a22223b733a32313a22616c6c6f775f616c745f6465736372697074696f6e223b733a313a2230223b733a31333a2269735f73657269616c697a6564223b733a313a2230223b733a383a227175616e74697479223b733a313a2231223b733a383a22646973636f756e74223b733a313a2230223b733a31333a22646973636f756e745f74797065223b693a303b733a383a22696e5f73746f636b223b733a353a22332e303030223b733a353a227072696365223b733a343a22352e3030223b733a31303a22636f73745f7072696365223b733a353a2231302e3030223b733a353a22746f74616c223b733a363a22352e30303030223b733a31363a22646973636f756e7465645f746f74616c223b733a363a22352e30303030223b733a31323a227072696e745f6f7074696f6e223b693a303b733a31303a2273746f636b5f74797065223b733a313a2230223b733a393a226974656d5f74797065223b733a313a2230223b733a383a2268736e5f636f6465223b733a303a22223b733a31353a227461785f63617465676f72795f6964223b4e3b7d7d73616c65735f637573746f6d65727c693a2d313b73616c65735f6d6f64657c733a343a2273616c65223b73616c65735f6c6f636174696f6e7c693a313b73616c65735f7061796d656e74737c613a303a7b7d),
('tuma_pos_session:dc017778c6464c8c8a8cce8ed5f490cf', '66.249.93.97', '2026-03-03 20:45:58', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323537303735383b),
('tuma_pos_session:dd7511248cd4b9002e9af65a9038ee27', '84.21.171.200', '2026-03-03 13:57:13', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323534363233333b5f63695f70726576696f75735f75726c7c733a35343a2268747470733a2f2f706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f74756d612f63616c6c6261636b223b),
('tuma_pos_session:dea1268984d3020abee25d4d95c45a15', '157.143.20.242', '2026-03-03 14:34:51', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323534383439313b5f63695f70726576696f75735f75726c7c733a34353a2268747470733a2f2f7777772e706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f223b),
('tuma_pos_session:e9ccf17194d6591cbd5758e4937ea19a', '167.94.138.164', '2026-03-03 15:38:54', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323535323333343b5f63695f70726576696f75735f75726c7c733a34303a22687474703a2f2f706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f223b),
('tuma_pos_session:ef87b672e2ee74b73a0ff939582ff55e', '91.196.152.144', '2026-03-03 14:42:52', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323534383937323b5f63695f70726576696f75735f75726c7c733a34353a2268747470733a2f2f7777772e706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f223b),
('tuma_pos_session:f3e40fe1564649be2fd11c285214d5e1', '157.143.20.242', '2026-03-03 14:34:44', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323534383438333b5f63695f70726576696f75735f75726c7c733a34353a2268747470733a2f2f7777772e706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f223b),
('tuma_pos_session:ffe4a1984d3b831a732deebac265c8d7', '157.143.20.242', '2026-03-03 14:34:48', 0x5f5f63695f6c6173745f726567656e65726174657c693a313737323534383438383b5f63695f70726576696f75735f75726c7c733a34353a2268747470733a2f2f7777772e706f732e7269636876696f6167656e636965732e636f2e6b652f7075626c69632f223b);

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_stock_locations`
--

CREATE TABLE `tuma_pos_stock_locations` (
  `location_id` int(11) NOT NULL,
  `location_name` varchar(255) DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `tuma_pos_stock_locations`
--

INSERT INTO `tuma_pos_stock_locations` (`location_id`, `location_name`, `deleted`) VALUES
(1, 'stock', 0);

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_suppliers`
--

CREATE TABLE `tuma_pos_suppliers` (
  `person_id` int(10) NOT NULL,
  `company_name` varchar(255) NOT NULL,
  `agency_name` varchar(255) NOT NULL,
  `account_number` varchar(255) DEFAULT NULL,
  `tax_id` varchar(32) NOT NULL DEFAULT '',
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `category` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_tax_categories`
--

CREATE TABLE `tuma_pos_tax_categories` (
  `tax_category_id` int(10) NOT NULL,
  `tax_category` varchar(32) NOT NULL,
  `tax_group_sequence` tinyint(1) NOT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_tax_codes`
--

CREATE TABLE `tuma_pos_tax_codes` (
  `tax_code_id` int(11) NOT NULL,
  `tax_code` varchar(32) NOT NULL,
  `tax_code_name` varchar(255) NOT NULL DEFAULT '',
  `city` varchar(255) NOT NULL DEFAULT '',
  `state` varchar(255) NOT NULL DEFAULT '',
  `deleted` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_tax_jurisdictions`
--

CREATE TABLE `tuma_pos_tax_jurisdictions` (
  `jurisdiction_id` int(11) NOT NULL,
  `jurisdiction_name` varchar(255) DEFAULT NULL,
  `tax_group` varchar(32) NOT NULL,
  `tax_type` smallint(2) NOT NULL,
  `reporting_authority` varchar(255) DEFAULT NULL,
  `tax_group_sequence` tinyint(1) NOT NULL DEFAULT 0,
  `cascade_sequence` tinyint(1) NOT NULL DEFAULT 0,
  `deleted` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_tax_rates`
--

CREATE TABLE `tuma_pos_tax_rates` (
  `tax_rate_id` int(11) NOT NULL,
  `rate_tax_code_id` int(11) NOT NULL,
  `rate_tax_category_id` int(10) NOT NULL,
  `rate_jurisdiction_id` int(11) NOT NULL,
  `tax_rate` decimal(15,4) NOT NULL DEFAULT 0.0000,
  `tax_rounding_code` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tuma_pos_tuma_payments`
--

CREATE TABLE `tuma_pos_tuma_payments` (
  `tuma_payment_id` int(11) UNSIGNED NOT NULL,
  `sale_id` int(11) DEFAULT NULL,
  `phone` varchar(20) NOT NULL,
  `amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `merchant_request_id` varchar(100) DEFAULT NULL,
  `checkout_request_id` varchar(100) DEFAULT NULL,
  `mpesa_receipt_number` varchar(50) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'pending',
  `result_code` int(11) DEFAULT NULL,
  `result_description` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

--
-- Dumping data for table `tuma_pos_tuma_payments`
--

INSERT INTO `tuma_pos_tuma_payments` (`tuma_payment_id`, `sale_id`, `phone`, `amount`, `merchant_request_id`, `checkout_request_id`, `mpesa_receipt_number`, `status`, `result_code`, `result_description`, `description`, `created_at`, `updated_at`) VALUES
(1, -1, '254729590095', 10.00, '9aab-487b-9fad-3907c7418c7b5692', 'ws_CO_03032026171910192729590095', 'UC3GT8JAEO', 'completed', 0, 'The service request is processed successfully.', 'Payment for Sale #-1', '2026-03-03 09:19:10', '2026-03-03 09:19:28'),
(2, -1, '254729590095', 5.00, '23da-4572-8b81-54220b7d22b8145426', 'ws_CO_03032026173830562729590095', 'UC3GT8J6DQ', 'completed', 0, 'The service request is processed successfully.', 'Payment for Sale #-1', '2026-03-03 17:38:30', '2026-03-03 17:38:41'),
(3, -1, '254729590095', 5.00, '7d9e-4631-8a7b-46d18069fea870075', 'ws_CO_03032026174054721729590095', 'UC3GT8JDMW', 'completed', 0, 'The service request is processed successfully.', 'Payment for Sale #-1', '2026-03-03 17:40:54', '2026-03-03 17:41:04'),
(4, -1, '254729590095', 5.00, 'eb0e-4249-bb9b-818dc2cdf7ff8191', 'ws_CO_03032026174847965729590095', 'UC3GT8J9OX', 'completed', 0, 'The service request is processed successfully.', 'Payment for Sale #-1', '2026-03-03 17:48:47', '2026-03-03 17:48:56'),
(5, 6, '254722854082', 5.00, 'bcdc-4eba-8d75-ac023b2b96268625', 'ws_CO_03032026180152927722854082', 'UC3HW8HDN2', 'completed', 0, 'The service request is processed successfully.', 'Payment for Sale #-1', '2026-03-03 18:01:52', '2026-03-03 18:02:10'),
(6, 7, '254729590095', 5.00, '32d1-4913-a847-0b7c36c66e70756', 'ws_CO_03032026234626365729590095', 'UC3GT8KTPA', 'completed', 0, 'The service request is processed successfully.', 'Payment for Sale #-1', '2026-03-03 23:46:27', '2026-03-03 23:46:44');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tuma_pos_app_config`
--
ALTER TABLE `tuma_pos_app_config`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `tuma_pos_attribute_definitions`
--
ALTER TABLE `tuma_pos_attribute_definitions`
  ADD PRIMARY KEY (`definition_id`),
  ADD KEY `definition_fk` (`definition_fk`),
  ADD KEY `definition_name` (`definition_name`),
  ADD KEY `definition_type` (`definition_type`);

--
-- Indexes for table `tuma_pos_attribute_links`
--
ALTER TABLE `tuma_pos_attribute_links`
  ADD UNIQUE KEY `attribute_links_uq1` (`attribute_id`,`definition_id`,`item_id`,`sale_id`,`receiving_id`),
  ADD UNIQUE KEY `attribute_links_uq2` (`item_id`,`receiving_id`,`sale_id`,`definition_id`,`attribute_id`),
  ADD UNIQUE KEY `attribute_links_uq3` (`generated_unique_column`),
  ADD KEY `attribute_id` (`attribute_id`),
  ADD KEY `definition_id` (`definition_id`),
  ADD KEY `item_id` (`item_id`),
  ADD KEY `sale_id` (`sale_id`),
  ADD KEY `receiving_id` (`receiving_id`);

--
-- Indexes for table `tuma_pos_attribute_values`
--
ALTER TABLE `tuma_pos_attribute_values`
  ADD PRIMARY KEY (`attribute_id`),
  ADD UNIQUE KEY `attribute_value` (`attribute_value`),
  ADD UNIQUE KEY `attribute_date` (`attribute_date`),
  ADD UNIQUE KEY `attribute_decimal` (`attribute_decimal`);

--
-- Indexes for table `tuma_pos_cash_up`
--
ALTER TABLE `tuma_pos_cash_up`
  ADD PRIMARY KEY (`cashup_id`),
  ADD KEY `open_employee_id` (`open_employee_id`),
  ADD KEY `close_employee_id` (`close_employee_id`);

--
-- Indexes for table `tuma_pos_customers`
--
ALTER TABLE `tuma_pos_customers`
  ADD PRIMARY KEY (`person_id`),
  ADD KEY `package_id` (`package_id`),
  ADD KEY `sales_tax_code_id` (`sales_tax_code_id`),
  ADD KEY `account_number` (`account_number`),
  ADD KEY `company_name` (`company_name`);

--
-- Indexes for table `tuma_pos_customers_packages`
--
ALTER TABLE `tuma_pos_customers_packages`
  ADD PRIMARY KEY (`package_id`);

--
-- Indexes for table `tuma_pos_customers_points`
--
ALTER TABLE `tuma_pos_customers_points`
  ADD PRIMARY KEY (`id`),
  ADD KEY `person_id` (`person_id`),
  ADD KEY `package_id` (`package_id`),
  ADD KEY `sale_id` (`sale_id`);

--
-- Indexes for table `tuma_pos_dinner_tables`
--
ALTER TABLE `tuma_pos_dinner_tables`
  ADD PRIMARY KEY (`dinner_table_id`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `tuma_pos_employees`
--
ALTER TABLE `tuma_pos_employees`
  ADD PRIMARY KEY (`person_id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `tuma_pos_expenses`
--
ALTER TABLE `tuma_pos_expenses`
  ADD PRIMARY KEY (`expense_id`),
  ADD KEY `expense_category_id` (`expense_category_id`),
  ADD KEY `employee_id` (`employee_id`),
  ADD KEY `date` (`date`),
  ADD KEY `payment_type` (`payment_type`),
  ADD KEY `amount` (`amount`),
  ADD KEY `tuma_pos_expenses_ibfk_3` (`supplier_id`);

--
-- Indexes for table `tuma_pos_expense_categories`
--
ALTER TABLE `tuma_pos_expense_categories`
  ADD PRIMARY KEY (`expense_category_id`),
  ADD UNIQUE KEY `category_name` (`category_name`),
  ADD KEY `category_description` (`category_description`);

--
-- Indexes for table `tuma_pos_giftcards`
--
ALTER TABLE `tuma_pos_giftcards`
  ADD PRIMARY KEY (`giftcard_id`),
  ADD UNIQUE KEY `giftcard_number` (`giftcard_number`),
  ADD KEY `person_id` (`person_id`);

--
-- Indexes for table `tuma_pos_grants`
--
ALTER TABLE `tuma_pos_grants`
  ADD PRIMARY KEY (`permission_id`,`person_id`),
  ADD KEY `tuma_pos_grants_ibfk_2` (`person_id`);

--
-- Indexes for table `tuma_pos_inventory`
--
ALTER TABLE `tuma_pos_inventory`
  ADD PRIMARY KEY (`trans_id`),
  ADD KEY `trans_items` (`trans_items`),
  ADD KEY `trans_user` (`trans_user`),
  ADD KEY `trans_location` (`trans_location`),
  ADD KEY `trans_date` (`trans_date`),
  ADD KEY `trans_items_trans_date` (`trans_items`,`trans_date`);

--
-- Indexes for table `tuma_pos_items`
--
ALTER TABLE `tuma_pos_items`
  ADD PRIMARY KEY (`item_id`),
  ADD UNIQUE KEY `items_uq1` (`supplier_id`,`item_id`,`deleted`,`item_type`),
  ADD KEY `supplier_id` (`supplier_id`),
  ADD KEY `item_number` (`item_number`),
  ADD KEY `deleted` (`deleted`,`item_type`),
  ADD KEY `item_id` (`item_id`,`deleted`);

--
-- Indexes for table `tuma_pos_items_taxes`
--
ALTER TABLE `tuma_pos_items_taxes`
  ADD PRIMARY KEY (`item_id`,`name`,`percent`);

--
-- Indexes for table `tuma_pos_item_kits`
--
ALTER TABLE `tuma_pos_item_kits`
  ADD PRIMARY KEY (`item_kit_id`),
  ADD KEY `item_kit_number` (`item_kit_number`),
  ADD KEY `name` (`name`,`description`);

--
-- Indexes for table `tuma_pos_item_kit_items`
--
ALTER TABLE `tuma_pos_item_kit_items`
  ADD PRIMARY KEY (`item_kit_id`,`item_id`,`quantity`),
  ADD KEY `tuma_pos_item_kit_items_ibfk_2` (`item_id`);

--
-- Indexes for table `tuma_pos_item_quantities`
--
ALTER TABLE `tuma_pos_item_quantities`
  ADD PRIMARY KEY (`item_id`,`location_id`),
  ADD KEY `item_id` (`item_id`),
  ADD KEY `location_id` (`location_id`);

--
-- Indexes for table `tuma_pos_migrations`
--
ALTER TABLE `tuma_pos_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tuma_pos_modules`
--
ALTER TABLE `tuma_pos_modules`
  ADD PRIMARY KEY (`module_id`),
  ADD UNIQUE KEY `desc_lang_key` (`desc_lang_key`),
  ADD UNIQUE KEY `name_lang_key` (`name_lang_key`);

--
-- Indexes for table `tuma_pos_people`
--
ALTER TABLE `tuma_pos_people`
  ADD PRIMARY KEY (`person_id`),
  ADD KEY `email` (`email`),
  ADD KEY `first_name` (`first_name`,`last_name`,`email`,`phone_number`);

--
-- Indexes for table `tuma_pos_permissions`
--
ALTER TABLE `tuma_pos_permissions`
  ADD PRIMARY KEY (`permission_id`),
  ADD KEY `module_id` (`module_id`);

--
-- Indexes for table `tuma_pos_receivings`
--
ALTER TABLE `tuma_pos_receivings`
  ADD PRIMARY KEY (`receiving_id`),
  ADD KEY `supplier_id` (`supplier_id`),
  ADD KEY `employee_id` (`employee_id`),
  ADD KEY `reference` (`reference`),
  ADD KEY `receiving_time` (`receiving_time`);

--
-- Indexes for table `tuma_pos_receivings_items`
--
ALTER TABLE `tuma_pos_receivings_items`
  ADD PRIMARY KEY (`receiving_id`,`item_id`,`line`),
  ADD KEY `item_id` (`item_id`);

--
-- Indexes for table `tuma_pos_sales`
--
ALTER TABLE `tuma_pos_sales`
  ADD PRIMARY KEY (`sale_id`),
  ADD UNIQUE KEY `invoice_number` (`invoice_number`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `employee_id` (`employee_id`),
  ADD KEY `sale_time` (`sale_time`),
  ADD KEY `dinner_table_id` (`dinner_table_id`);

--
-- Indexes for table `tuma_pos_sales_items`
--
ALTER TABLE `tuma_pos_sales_items`
  ADD PRIMARY KEY (`sale_id`,`item_id`,`line`),
  ADD KEY `sale_id` (`sale_id`),
  ADD KEY `item_id` (`item_id`),
  ADD KEY `item_location` (`item_location`);

--
-- Indexes for table `tuma_pos_sales_items_taxes`
--
ALTER TABLE `tuma_pos_sales_items_taxes`
  ADD PRIMARY KEY (`sale_id`,`item_id`,`line`,`name`,`percent`),
  ADD KEY `sale_id` (`sale_id`),
  ADD KEY `item_id` (`item_id`);

--
-- Indexes for table `tuma_pos_sales_payments`
--
ALTER TABLE `tuma_pos_sales_payments`
  ADD PRIMARY KEY (`payment_id`),
  ADD KEY `payment_sale` (`sale_id`,`payment_type`),
  ADD KEY `employee_id` (`employee_id`),
  ADD KEY `payment_time` (`payment_time`);

--
-- Indexes for table `tuma_pos_sales_reward_points`
--
ALTER TABLE `tuma_pos_sales_reward_points`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sale_id` (`sale_id`);

--
-- Indexes for table `tuma_pos_sales_taxes`
--
ALTER TABLE `tuma_pos_sales_taxes`
  ADD PRIMARY KEY (`sales_taxes_id`),
  ADD KEY `print_sequence` (`sale_id`,`print_sequence`,`tax_group`);

--
-- Indexes for table `tuma_pos_sessions`
--
ALTER TABLE `tuma_pos_sessions`
  ADD PRIMARY KEY (`id`,`ip_address`),
  ADD KEY `tuma_pos_sessions_timestamp` (`timestamp`);

--
-- Indexes for table `tuma_pos_stock_locations`
--
ALTER TABLE `tuma_pos_stock_locations`
  ADD PRIMARY KEY (`location_id`);

--
-- Indexes for table `tuma_pos_suppliers`
--
ALTER TABLE `tuma_pos_suppliers`
  ADD PRIMARY KEY (`person_id`),
  ADD UNIQUE KEY `account_number` (`account_number`),
  ADD KEY `category` (`category`),
  ADD KEY `company_name` (`company_name`,`deleted`);

--
-- Indexes for table `tuma_pos_tax_categories`
--
ALTER TABLE `tuma_pos_tax_categories`
  ADD PRIMARY KEY (`tax_category_id`);

--
-- Indexes for table `tuma_pos_tax_codes`
--
ALTER TABLE `tuma_pos_tax_codes`
  ADD PRIMARY KEY (`tax_code_id`);

--
-- Indexes for table `tuma_pos_tax_jurisdictions`
--
ALTER TABLE `tuma_pos_tax_jurisdictions`
  ADD PRIMARY KEY (`jurisdiction_id`),
  ADD UNIQUE KEY `tax_jurisdictions_uq1` (`tax_group`);

--
-- Indexes for table `tuma_pos_tax_rates`
--
ALTER TABLE `tuma_pos_tax_rates`
  ADD PRIMARY KEY (`tax_rate_id`),
  ADD KEY `rate_tax_category_id` (`rate_tax_category_id`),
  ADD KEY `rate_tax_code_id` (`rate_tax_code_id`),
  ADD KEY `rate_jurisdiction_id` (`rate_jurisdiction_id`);

--
-- Indexes for table `tuma_pos_tuma_payments`
--
ALTER TABLE `tuma_pos_tuma_payments`
  ADD PRIMARY KEY (`tuma_payment_id`),
  ADD KEY `sale_id` (`sale_id`),
  ADD KEY `merchant_request_id` (`merchant_request_id`),
  ADD KEY `checkout_request_id` (`checkout_request_id`),
  ADD KEY `mpesa_receipt_number` (`mpesa_receipt_number`),
  ADD KEY `status` (`status`),
  ADD KEY `created_at` (`created_at`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tuma_pos_attribute_definitions`
--
ALTER TABLE `tuma_pos_attribute_definitions`
  MODIFY `definition_id` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tuma_pos_attribute_values`
--
ALTER TABLE `tuma_pos_attribute_values`
  MODIFY `attribute_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tuma_pos_cash_up`
--
ALTER TABLE `tuma_pos_cash_up`
  MODIFY `cashup_id` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tuma_pos_customers_packages`
--
ALTER TABLE `tuma_pos_customers_packages`
  MODIFY `package_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tuma_pos_customers_points`
--
ALTER TABLE `tuma_pos_customers_points`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tuma_pos_dinner_tables`
--
ALTER TABLE `tuma_pos_dinner_tables`
  MODIFY `dinner_table_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tuma_pos_expenses`
--
ALTER TABLE `tuma_pos_expenses`
  MODIFY `expense_id` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tuma_pos_expense_categories`
--
ALTER TABLE `tuma_pos_expense_categories`
  MODIFY `expense_category_id` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tuma_pos_giftcards`
--
ALTER TABLE `tuma_pos_giftcards`
  MODIFY `giftcard_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tuma_pos_inventory`
--
ALTER TABLE `tuma_pos_inventory`
  MODIFY `trans_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `tuma_pos_items`
--
ALTER TABLE `tuma_pos_items`
  MODIFY `item_id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tuma_pos_item_kits`
--
ALTER TABLE `tuma_pos_item_kits`
  MODIFY `item_kit_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tuma_pos_migrations`
--
ALTER TABLE `tuma_pos_migrations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `tuma_pos_people`
--
ALTER TABLE `tuma_pos_people`
  MODIFY `person_id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tuma_pos_receivings`
--
ALTER TABLE `tuma_pos_receivings`
  MODIFY `receiving_id` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tuma_pos_sales`
--
ALTER TABLE `tuma_pos_sales`
  MODIFY `sale_id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tuma_pos_sales_payments`
--
ALTER TABLE `tuma_pos_sales_payments`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tuma_pos_sales_reward_points`
--
ALTER TABLE `tuma_pos_sales_reward_points`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tuma_pos_sales_taxes`
--
ALTER TABLE `tuma_pos_sales_taxes`
  MODIFY `sales_taxes_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tuma_pos_stock_locations`
--
ALTER TABLE `tuma_pos_stock_locations`
  MODIFY `location_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tuma_pos_tax_categories`
--
ALTER TABLE `tuma_pos_tax_categories`
  MODIFY `tax_category_id` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tuma_pos_tax_codes`
--
ALTER TABLE `tuma_pos_tax_codes`
  MODIFY `tax_code_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tuma_pos_tax_jurisdictions`
--
ALTER TABLE `tuma_pos_tax_jurisdictions`
  MODIFY `jurisdiction_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tuma_pos_tax_rates`
--
ALTER TABLE `tuma_pos_tax_rates`
  MODIFY `tax_rate_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tuma_pos_tuma_payments`
--
ALTER TABLE `tuma_pos_tuma_payments`
  MODIFY `tuma_payment_id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tuma_pos_attribute_definitions`
--
ALTER TABLE `tuma_pos_attribute_definitions`
  ADD CONSTRAINT `fk_tuma_pos_attribute_definitions_ibfk_1` FOREIGN KEY (`definition_fk`) REFERENCES `tuma_pos_attribute_definitions` (`definition_id`);

--
-- Constraints for table `tuma_pos_attribute_links`
--
ALTER TABLE `tuma_pos_attribute_links`
  ADD CONSTRAINT `tuma_pos_attribute_links_ibfk_1` FOREIGN KEY (`definition_id`) REFERENCES `tuma_pos_attribute_definitions` (`definition_id`),
  ADD CONSTRAINT `tuma_pos_attribute_links_ibfk_2` FOREIGN KEY (`attribute_id`) REFERENCES `tuma_pos_attribute_values` (`attribute_id`),
  ADD CONSTRAINT `tuma_pos_attribute_links_ibfk_3` FOREIGN KEY (`item_id`) REFERENCES `tuma_pos_items` (`item_id`),
  ADD CONSTRAINT `tuma_pos_attribute_links_ibfk_4` FOREIGN KEY (`receiving_id`) REFERENCES `tuma_pos_receivings` (`receiving_id`),
  ADD CONSTRAINT `tuma_pos_attribute_links_ibfk_5` FOREIGN KEY (`sale_id`) REFERENCES `tuma_pos_sales` (`sale_id`);

--
-- Constraints for table `tuma_pos_cash_up`
--
ALTER TABLE `tuma_pos_cash_up`
  ADD CONSTRAINT `tuma_pos_cash_up_ibfk_1` FOREIGN KEY (`open_employee_id`) REFERENCES `tuma_pos_employees` (`person_id`),
  ADD CONSTRAINT `tuma_pos_cash_up_ibfk_2` FOREIGN KEY (`close_employee_id`) REFERENCES `tuma_pos_employees` (`person_id`);

--
-- Constraints for table `tuma_pos_customers`
--
ALTER TABLE `tuma_pos_customers`
  ADD CONSTRAINT `tuma_pos_customers_ibfk_1` FOREIGN KEY (`person_id`) REFERENCES `tuma_pos_people` (`person_id`),
  ADD CONSTRAINT `tuma_pos_customers_ibfk_2` FOREIGN KEY (`package_id`) REFERENCES `tuma_pos_customers_packages` (`package_id`),
  ADD CONSTRAINT `tuma_pos_customers_ibfk_3` FOREIGN KEY (`sales_tax_code_id`) REFERENCES `tuma_pos_tax_codes` (`tax_code_id`);

--
-- Constraints for table `tuma_pos_customers_points`
--
ALTER TABLE `tuma_pos_customers_points`
  ADD CONSTRAINT `tuma_pos_customers_points_ibfk_1` FOREIGN KEY (`person_id`) REFERENCES `tuma_pos_customers` (`person_id`),
  ADD CONSTRAINT `tuma_pos_customers_points_ibfk_2` FOREIGN KEY (`package_id`) REFERENCES `tuma_pos_customers_packages` (`package_id`),
  ADD CONSTRAINT `tuma_pos_customers_points_ibfk_3` FOREIGN KEY (`sale_id`) REFERENCES `tuma_pos_sales` (`sale_id`);

--
-- Constraints for table `tuma_pos_employees`
--
ALTER TABLE `tuma_pos_employees`
  ADD CONSTRAINT `tuma_pos_employees_ibfk_1` FOREIGN KEY (`person_id`) REFERENCES `tuma_pos_people` (`person_id`);

--
-- Constraints for table `tuma_pos_expenses`
--
ALTER TABLE `tuma_pos_expenses`
  ADD CONSTRAINT `tuma_pos_expenses_ibfk_1` FOREIGN KEY (`expense_category_id`) REFERENCES `tuma_pos_expense_categories` (`expense_category_id`),
  ADD CONSTRAINT `tuma_pos_expenses_ibfk_2` FOREIGN KEY (`employee_id`) REFERENCES `tuma_pos_employees` (`person_id`),
  ADD CONSTRAINT `tuma_pos_expenses_ibfk_3` FOREIGN KEY (`supplier_id`) REFERENCES `tuma_pos_suppliers` (`person_id`);

--
-- Constraints for table `tuma_pos_grants`
--
ALTER TABLE `tuma_pos_grants`
  ADD CONSTRAINT `tuma_pos_grants_ibfk_2` FOREIGN KEY (`person_id`) REFERENCES `tuma_pos_employees` (`person_id`) ON DELETE CASCADE;

--
-- Constraints for table `tuma_pos_inventory`
--
ALTER TABLE `tuma_pos_inventory`
  ADD CONSTRAINT `tuma_pos_inventory_ibfk_2` FOREIGN KEY (`trans_user`) REFERENCES `tuma_pos_employees` (`person_id`);

--
-- Constraints for table `tuma_pos_items`
--
ALTER TABLE `tuma_pos_items`
  ADD CONSTRAINT `tuma_pos_items_ibfk_1` FOREIGN KEY (`supplier_id`) REFERENCES `tuma_pos_suppliers` (`person_id`);

--
-- Constraints for table `tuma_pos_receivings`
--
ALTER TABLE `tuma_pos_receivings`
  ADD CONSTRAINT `tuma_pos_receivings_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `tuma_pos_employees` (`person_id`),
  ADD CONSTRAINT `tuma_pos_receivings_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `tuma_pos_suppliers` (`person_id`);

--
-- Constraints for table `tuma_pos_sales`
--
ALTER TABLE `tuma_pos_sales`
  ADD CONSTRAINT `tuma_pos_sales_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `tuma_pos_employees` (`person_id`),
  ADD CONSTRAINT `tuma_pos_sales_ibfk_2` FOREIGN KEY (`customer_id`) REFERENCES `tuma_pos_customers` (`person_id`),
  ADD CONSTRAINT `tuma_pos_sales_ibfk_3` FOREIGN KEY (`dinner_table_id`) REFERENCES `tuma_pos_dinner_tables` (`dinner_table_id`);

--
-- Constraints for table `tuma_pos_sales_items_taxes`
--
ALTER TABLE `tuma_pos_sales_items_taxes`
  ADD CONSTRAINT `tuma_pos_sales_items_taxes_ibfk_1` FOREIGN KEY (`sale_id`,`item_id`,`line`) REFERENCES `tuma_pos_sales_items` (`sale_id`, `item_id`, `line`);

--
-- Constraints for table `tuma_pos_sales_payments`
--
ALTER TABLE `tuma_pos_sales_payments`
  ADD CONSTRAINT `tuma_pos_sales_payments_ibfk_1` FOREIGN KEY (`sale_id`) REFERENCES `tuma_pos_sales` (`sale_id`),
  ADD CONSTRAINT `tuma_pos_sales_payments_ibfk_2` FOREIGN KEY (`employee_id`) REFERENCES `tuma_pos_employees` (`person_id`);

--
-- Constraints for table `tuma_pos_sales_reward_points`
--
ALTER TABLE `tuma_pos_sales_reward_points`
  ADD CONSTRAINT `tuma_pos_sales_reward_points_ibfk_1` FOREIGN KEY (`sale_id`) REFERENCES `tuma_pos_sales` (`sale_id`);

--
-- Constraints for table `tuma_pos_suppliers`
--
ALTER TABLE `tuma_pos_suppliers`
  ADD CONSTRAINT `tuma_pos_suppliers_ibfk_1` FOREIGN KEY (`person_id`) REFERENCES `tuma_pos_people` (`person_id`);

--
-- Constraints for table `tuma_pos_tax_rates`
--
ALTER TABLE `tuma_pos_tax_rates`
  ADD CONSTRAINT `tuma_pos_tax_rates_ibfk_1` FOREIGN KEY (`rate_tax_category_id`) REFERENCES `tuma_pos_tax_categories` (`tax_category_id`),
  ADD CONSTRAINT `tuma_pos_tax_rates_ibfk_2` FOREIGN KEY (`rate_tax_code_id`) REFERENCES `tuma_pos_tax_codes` (`tax_code_id`),
  ADD CONSTRAINT `tuma_pos_tax_rates_ibfk_3` FOREIGN KEY (`rate_jurisdiction_id`) REFERENCES `tuma_pos_tax_jurisdictions` (`jurisdiction_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
