/*
 Navicat Premium Data Transfer

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 260700
 Source Host           : localhost:3306
 Source Schema         : sportmaster

 Target Server Type    : MySQL
 Target Server Version : 260700
 File Encoding         : 65001

 Date: 18/12/2026 20:51:31
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for app_settings
-- ----------------------------
DROP TABLE IF EXISTS `app_settings`;
CREATE TABLE `app_settings`  (
  `SettingKey` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `SettingValue` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `Description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`SettingKey`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of app_settings
-- ----------------------------
INSERT INTO `app_settings` VALUES ('bonus.earn_percent.1', '5', 'Процент кэшбэка для стандартного уровня');
INSERT INTO `app_settings` VALUES ('bonus.earn_percent.2', '10', 'Процент кэшбэка для золотого уровня');
INSERT INTO `app_settings` VALUES ('bonus.earn_percent.3', '15', 'Процент кэшбэка для VIP-уровня');
INSERT INTO `app_settings` VALUES ('order.pay_window_minutes', '60', 'Время на оплату заказа (в минутах)');

-- ----------------------------
-- Table structure for banners
-- ----------------------------
DROP TABLE IF EXISTS `banners`;
CREATE TABLE `banners`  (
  `BannerID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `ImageUrl` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `LinkUrl` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `IsActive` tinyint(1) NULL DEFAULT 1,
  `DisplayOrder` int NULL DEFAULT NULL,
  `Type` tinyint NULL DEFAULT NULL COMMENT '1. main 2. discount',
  PRIMARY KEY (`BannerID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of banners
-- ----------------------------
INSERT INTO `banners` VALUES ('bn111111-1111-1111-1111-111111111111', 'Скидки месяца', 'https://images.unsplash.com/photo-1607083206869-4c7672e72a8a?w=800', 'CatalogTab', 1, 1, 1);
INSERT INTO `banners` VALUES ('bn222222-2222-2222-2222-222222222222', 'СПОРТ МИЛЛИОН БОНУСОВ', 'https://images.unsplash.com/photo-1517649763962-0c623066013b?w=800', 'HomeTab', 1, 2, 1);

-- ----------------------------
-- Table structure for bonus_point
-- ----------------------------
DROP TABLE IF EXISTS `bonus_point`;
CREATE TABLE `bonus_point`  (
  `BonusID` int NOT NULL,
  `UserID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `BonusPoint` int NULL DEFAULT NULL,
  `BonusExpired` datetime NULL DEFAULT NULL,
  `IsActive` tinyint NULL DEFAULT 1,
  PRIMARY KEY (`UserID`, `BonusID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bonus_point
-- ----------------------------
INSERT INTO `bonus_point` VALUES (1, 'u1111111-1111-1111-1111-111111111111', 200, '2027-03-20 23:59:59', 1);

-- ----------------------------
-- Table structure for brands
-- ----------------------------
DROP TABLE IF EXISTS `brands`;
CREATE TABLE `brands`  (
  `BrandID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `logo_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`BrandID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of brands
-- ----------------------------
INSERT INTO `brands` VALUES ('b1111111-1111-1111-1111-111111111111', 'PUMA', '../constants/brands/puma.png');
INSERT INTO `brands` VALUES ('b2222222-2222-2222-2222-222222222222', 'FILA', '../constants/brands/fila.png');
INSERT INTO `brands` VALUES ('b3333333-3333-3333-3333-333333333333', 'Kappa', '../constants/brands/kappa.png');
INSERT INTO `brands` VALUES ('b4444444-4444-4444-4444-444444444444', 'Outventure', '../constants/brands/outventure.png');
INSERT INTO `brands` VALUES ('b5555555-5555-5555-5555-555555555555', 'Demix', '../constants/brands/demix.png');
INSERT INTO `brands` VALUES ('b6666666-6666-6666-6666-666666666666', 'Reloa', '');
INSERT INTO `brands` VALUES ('b7777777-7777-7777-7777-777777777777', 'Nike', '');
INSERT INTO `brands` VALUES ('b8888888-8888-8888-8888-888888888888', 'adidas', '');
INSERT INTO `brands` VALUES ('b9999999-9999-9999-9999-999999999999', 'The North Face', '');
INSERT INTO `brands` VALUES ('baaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'Reebok', '');

-- ----------------------------
-- Table structure for cart_items
-- ----------------------------
DROP TABLE IF EXISTS `cart_items`;
CREATE TABLE `cart_items`  (
  `ID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `UserID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `ProductID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `Quantity` int NULL DEFAULT NULL,
  `SizeID` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `ColorID` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `IsDelete` tinyint(1) NULL DEFAULT 0,
  `CreateDate` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `UpdatedDate` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cart_items
-- ----------------------------
INSERT INTO `cart_items` VALUES ('1d42ac78-e170-11f1-904e-002b67aa92f3', '1a696152-e03d-11f1-a297-002b67aa92f3', 'p01', 1, 'fa52ab79-e0ac-11f1-a297-002b67aa92f3', 'col11111-1111-1111-1111-111111111111', 1, '2026-11-16 10:45:06', '2026-11-16 16:35:11');
INSERT INTO `cart_items` VALUES ('1ea41a51-e334-11f1-904e-002b67aa92f3', '1a696152-e03d-11f1-a297-002b67aa92f3', 'p01', 1, 'fa53ee5c-e0ac-11f1-a297-002b67aa92f3', 'col11111-1111-1111-1111-111111111111', 1, '2026-11-18 16:40:41', '2026-11-18 16:40:42');
INSERT INTO `cart_items` VALUES ('56fd73ae-e0b7-11f1-a297-002b67aa92f3', '1a696152-e03d-11f1-a297-002b67aa92f3', 'p31', 1, 'fa508af3-e0ac-11f1-a297-002b67aa92f3', 'col11111-1111-1111-1111-111111111111', 1, '2026-11-15 12:42:26', '2026-11-15 12:42:58');
INSERT INTO `cart_items` VALUES ('5dab0140-e333-11f1-904e-002b67aa92f3', '1a696152-e03d-11f1-a297-002b67aa92f3', 'p01', 1, 'fa53ee5c-e0ac-11f1-a297-002b67aa92f3', 'col11111-1111-1111-1111-111111111111', 1, '2026-11-18 16:35:17', '2026-11-18 16:40:31');
INSERT INTO `cart_items` VALUES ('68a1d386-e29f-11f1-904e-002b67aa92f3', '1a696152-e03d-11f1-a297-002b67aa92f3', 'p01', 1, 'fa53ee5c-e0ac-11f1-a297-002b67aa92f3', 'col11111-1111-1111-1111-111111111111', 1, '2026-11-17 22:56:10', '2026-11-17 22:56:33');
INSERT INTO `cart_items` VALUES ('72cf0250-e29e-11f1-904e-002b67aa92f3', '1a696152-e03d-11f1-a297-002b67aa92f3', 'p07', 1, 'fa52b07b-e0ac-11f1-a297-002b67aa92f3', 'col11111-1111-1111-1111-111111111111', 1, '2026-11-17 22:49:18', '2026-11-17 22:50:14');
INSERT INTO `cart_items` VALUES ('7904fbca-e99c-11f1-acd3-002b67aa92f3', '1a696152-e03d-11f1-a297-002b67aa92f3', 'p17', 1, 'fa51bf6f-e0ac-11f1-a297-002b67aa92f3', 'col11111-1111-1111-1111-111111111111', 1, '2026-11-26 20:22:47', '2026-11-26 20:23:14');
INSERT INTO `cart_items` VALUES ('a9375e5f-e335-11f1-904e-002b67aa92f3', '1a696152-e03d-11f1-a297-002b67aa92f3', 'p01', 2, 'fa53ee5c-e0ac-11f1-a297-002b67aa92f3', 'col11111-1111-1111-1111-111111111111', 1, '2026-11-18 16:51:43', '2026-11-18 16:56:30');
INSERT INTO `cart_items` VALUES ('aab98c48-e038-11f1-a297-002b67aa92f3', 'u1111111-1111-1111-1111-111111111111', 'p5555555-5555-5555-5555-555555555555', 1, '3ca25cd5-e038-11f1-a297-002b67aa92f3', 'col11111-1111-1111-1111-111111111111', 0, '2026-11-14 21:35:41', NULL);
INSERT INTO `cart_items` VALUES ('b3aefe4f-e99b-11f1-acd3-002b67aa92f3', '1a696152-e03d-11f1-a297-002b67aa92f3', 'p38', 1, 'fa4f6e31-e0ac-11f1-a297-002b67aa92f3', 'col11111-1111-1111-1111-111111111111', 1, '2026-11-26 20:17:16', '2026-11-26 20:18:52');
INSERT INTO `cart_items` VALUES ('b423acbd-e336-11f1-904e-002b67aa92f3', '1a696152-e03d-11f1-a297-002b67aa92f3', 'p01', 1, 'fa53ee5c-e0ac-11f1-a297-002b67aa92f3', 'col11111-1111-1111-1111-111111111111', 1, '2026-11-18 16:59:11', '2026-11-18 16:59:12');
INSERT INTO `cart_items` VALUES ('b9f2abdd-e0b5-11f1-a297-002b67aa92f3', '1a696152-e03d-11f1-a297-002b67aa92f3', 'p01', 1, 'fa52ab79-e0ac-11f1-a297-002b67aa92f3', 'col11111-1111-1111-1111-111111111111', 1, '2026-11-15 12:30:53', '2026-11-16 10:38:31');
INSERT INTO `cart_items` VALUES ('c219fa4a-e337-11f1-904e-002b67aa92f3', '1a696152-e03d-11f1-a297-002b67aa92f3', 'p01', 1, 'fa53ee5c-e0ac-11f1-a297-002b67aa92f3', 'col11111-1111-1111-1111-111111111111', 1, '2026-11-18 17:06:44', '2026-11-18 17:06:45');
INSERT INTO `cart_items` VALUES ('d707f942-e336-11f1-904e-002b67aa92f3', '1a696152-e03d-11f1-a297-002b67aa92f3', 'p01', 1, 'fa53ee5c-e0ac-11f1-a297-002b67aa92f3', 'col11111-1111-1111-1111-111111111111', 1, '2026-11-18 17:00:10', '2026-11-18 17:00:10');
INSERT INTO `cart_items` VALUES ('f7565346-e337-11f1-904e-002b67aa92f3', '1a696152-e03d-11f1-a297-002b67aa92f3', 'p01', 1, 'fa53ee5c-e0ac-11f1-a297-002b67aa92f3', 'col11111-1111-1111-1111-111111111111', 1, '2026-11-18 17:08:13', '2026-11-18 17:08:14');

-- ----------------------------
-- Table structure for catalog_sections
-- ----------------------------
DROP TABLE IF EXISTS `catalog_sections`;
CREATE TABLE `catalog_sections`  (
  `ItemID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `SectionType` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'service | gender | category | sport',
  `Title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ImageUrl` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `LinkUrl` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `SortOrder` int NOT NULL DEFAULT 0 COMMENT 'thứ tự TOÀN CỤC: service 1xx, gender 2xx, category 3xx, sport 4xx',
  `IsActive` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`ItemID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of catalog_sections
-- ----------------------------
INSERT INTO `catalog_sections` VALUES ('sec-1', 'gender', 'Женщинам', 'https://tse4.mm.bing.net/th/id/OIP.P7JoURvqT8vLR3da1Ct50AHaLH?r=0&rs=1&pid=ImgDetMain&o=7&rm=3', 'women', 201, 1);
INSERT INTO `catalog_sections` VALUES ('sec-2', 'gender', 'Мужчинам', 'https://tse1.mm.bing.net/th/id/OIP.kRudHBhWqe894WdB7oMfjwHaD4?r=0&w=1200&h=630&rs=1&pid=ImgDetMain&o=7&rm=3', 'men', 202, 1);
INSERT INTO `catalog_sections` VALUES ('sec-3', 'gender', 'Детям', 'https://cdn.sportmaster.ru/upload/content/contentgate/prod/ru_sm/menus/%D0%B4%D0%B5%D0%B2%D0%BE%D1%87%D0%BA%D0%B8.png', 'kids', 203, 1);
INSERT INTO `catalog_sections` VALUES ('sec-4', 'sport', 'Бег', 'https://tse4.mm.bing.net/th/id/OIP.bSfPBvKqLS4TAYau7417XgHaE7?r=0&w=700&h=466&rs=1&pid=ImgDetMain&o=7&rm=3', 'running', 401, 1);
INSERT INTO `catalog_sections` VALUES ('sec-5', 'sport', 'Фитнес', 'https://images.unsplash.com/photo-1517838277536-f5f99be501cd?w=500', 'fitness', 402, 1);
INSERT INTO `catalog_sections` VALUES ('sec-6', 'sport', 'Плавание', 'https://images.unsplash.com/photo-1530549387789-4c1017266635?w=500', 'swimming', 403, 1);
INSERT INTO `catalog_sections` VALUES ('sec-7', 'sport', 'Футбол', 'https://images.unsplash.com/photo-1574629810360-7efbbe195018?w=500', 'football', 404, 1);
INSERT INTO `catalog_sections` VALUES ('sec-8', 'sport', 'Теннис', 'https://th.bing.com/th/id/OIP.9aj3XDj0GmZrXeSBES-NHgHaD5?w=314&h=180&c=7&r=0&o=7&pid=1.7&rm=3', 'tennis', 405, 1);

-- ----------------------------
-- Table structure for categories
-- ----------------------------
DROP TABLE IF EXISTS `categories`;
CREATE TABLE `categories`  (
  `CategoryID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `Icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `ParentID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `IsActive` bit(1) NULL DEFAULT NULL,
  PRIMARY KEY (`CategoryID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of categories
-- ----------------------------
INSERT INTO `categories` VALUES ('c1111111-1111-1111-1111-111111111111', 'Обувь', 'footsteps-outline', NULL, b'1');
INSERT INTO `categories` VALUES ('c2222222-2222-2222-2222-222222222222', 'Одежда', 'shirt-outline', NULL, b'1');
INSERT INTO `categories` VALUES ('c3333333-3333-3333-3333-333333333333', 'Аксессуары', 'basketball-outline', NULL, b'1');
INSERT INTO `categories` VALUES ('c4444444-4444-4444-4444-444444444444', 'Тренажеры, фитнес', 'barbell-outline', NULL, b'1');

-- ----------------------------
-- Table structure for chat_messages
-- ----------------------------
DROP TABLE IF EXISTS `chat_messages`;
CREATE TABLE `chat_messages`  (
  `MessageID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `UserID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Sender` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'support' COMMENT 'support | user',
  `Body` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `IsRead` tinyint(1) NOT NULL DEFAULT 0,
  `CreateDate` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`MessageID`) USING BTREE,
  INDEX `idx_chat_user_read`(`UserID` ASC, `IsRead` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of chat_messages
-- ----------------------------
INSERT INTO `chat_messages` VALUES ('5b4c6e83-e03d-11f1-a297-002b67aa92f3', '1a696152-e03d-11f1-a297-002b67aa92f3', 'user', 'Hello shop!', 0, '2026-11-14 22:09:15');
INSERT INTO `chat_messages` VALUES ('69df8c3f-e03d-11f1-a297-002b67aa92f3', '1a696152-e03d-11f1-a297-002b67aa92f3', 'user', 'Hello shop!', 0, '2026-11-14 22:09:39');
INSERT INTO `chat_messages` VALUES ('aab41d4d-e038-11f1-a297-002b67aa92f3', 'u1111111-1111-1111-1111-111111111111', 'user', 'Здравствуйте! Где мой заказ?', 1, '2026-11-14 21:35:41');
INSERT INTO `chat_messages` VALUES ('aab422b9-e038-11f1-a297-002b67aa92f3', 'u1111111-1111-1111-1111-111111111111', 'support', 'Добрый день! Заказ уже в пути, ожидайте смс.', 0, '2026-11-14 21:35:41');

-- ----------------------------
-- Table structure for collections
-- ----------------------------
DROP TABLE IF EXISTS `collections`;
CREATE TABLE `collections`  (
  `CollectionID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `CollectionName` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`CollectionID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of collections
-- ----------------------------
INSERT INTO `collections` VALUES ('col-1', 'Новая коллекция');
INSERT INTO `collections` VALUES ('col-2', 'Спортивная классика');
INSERT INTO `collections` VALUES ('col-3', 'Зимняя экипировка');

-- ----------------------------
-- Table structure for colors
-- ----------------------------
DROP TABLE IF EXISTS `colors`;
CREATE TABLE `colors`  (
  `ColorID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ColorName` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `ColorType` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ColorID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of colors
-- ----------------------------
INSERT INTO `colors` VALUES ('col-black', 'Черный', '#111111');
INSERT INTO `colors` VALUES ('col-blue', 'Синий', '#005BFF');
INSERT INTO `colors` VALUES ('col-red', 'Красный', '#E53935');
INSERT INTO `colors` VALUES ('col-white', 'Белый', '#FFFFFF');
INSERT INTO `colors` VALUES ('col11111-1111-1111-1111-111111111111', 'Белый', 'white');
INSERT INTO `colors` VALUES ('col22222-2222-2222-2222-222222222222', 'Черный', 'black');
INSERT INTO `colors` VALUES ('col33333-3333-3333-3333-333333333333', 'Бежевый', 'beige');
INSERT INTO `colors` VALUES ('col44444-4444-4444-4444-444444444444', 'Розовый', 'pink');
INSERT INTO `colors` VALUES ('col55555-5555-5555-5555-555555555555', 'Серый', 'gray');
INSERT INTO `colors` VALUES ('col66666-6666-6666-6666-666666666666', 'Синий', 'blue');
INSERT INTO `colors` VALUES ('col77777-7777-7777-7777-777777777777', 'Фиолетовый', 'purple');
INSERT INTO `colors` VALUES ('col88888-8888-8888-8888-888888888888', 'Зеленый', 'green');
INSERT INTO `colors` VALUES ('col99999-9999-9999-9999-999999999999', 'Бордовый', 'burgundy');

-- ----------------------------
-- Table structure for daily_deals
-- ----------------------------
DROP TABLE IF EXISTS `daily_deals`;
CREATE TABLE `daily_deals`  (
  `DealID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ProductID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `StartAt` datetime NOT NULL,
  `EndAt` datetime NOT NULL,
  `SortOrder` int NOT NULL DEFAULT 0,
  `IsActive` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`DealID`) USING BTREE,
  INDEX `idx_deal_active`(`IsActive` ASC, `EndAt` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of daily_deals
-- ----------------------------
INSERT INTO `daily_deals` VALUES ('aab25a52-e038-11f1-a297-002b67aa92f3', 'p3333333-3333-3333-3333-333333333333', '2026-11-13 21:35:41', '2026-11-19 21:35:41', 1, 1);
INSERT INTO `daily_deals` VALUES ('aab26c58-e038-11f1-a297-002b67aa92f3', 'p4444444-4444-4444-4444-444444444444', '2026-11-13 21:35:41', '2026-11-19 21:35:41', 2, 1);

-- ----------------------------
-- Table structure for delivery_options
-- ----------------------------
DROP TABLE IF EXISTS `delivery_options`;
CREATE TABLE `delivery_options`  (
  `OptionID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `GroupKey` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'pickup | delivery',
  `OptionCode` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'store_pickup | point_pickup | courier | express',
  `Title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `FeeAmount` decimal(12, 2) NOT NULL DEFAULT 0.00,
  `EtaDaysMin` int NULL DEFAULT NULL,
  `EtaDaysMax` int NULL DEFAULT NULL,
  `EtaMinutes` int NULL DEFAULT NULL COMMENT 'dùng cho giao/nhận trong ngày (vd 15 phút, 120 phút)',
  `PrepayPercent` int NOT NULL DEFAULT 100,
  `Note` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `SortOrder` int NOT NULL DEFAULT 0,
  `IsActive` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`OptionID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of delivery_options
-- ----------------------------
INSERT INTO `delivery_options` VALUES ('do-1', 'pickup', 'store_pickup', 'Самовывоз из магазина', 0.00, 0, 0, 15, 100, 'Через 15 минут', 1, 1);
INSERT INTO `delivery_options` VALUES ('do-2', 'delivery', 'courier', 'Курьерская доставка', 299.00, 1, 2, NULL, 100, 'Завтра', 2, 1);
INSERT INTO `delivery_options` VALUES ('do-3', 'delivery', 'express', 'Экспресс-доставка', 499.00, 0, 0, 120, 100, 'В течение 2 часов', 3, 1);

-- ----------------------------
-- Table structure for order_items
-- ----------------------------
DROP TABLE IF EXISTS `order_items`;
CREATE TABLE `order_items`  (
  `ID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '',
  `OrderID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `ProductID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `ColorID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `SizeID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `UnitPrice` decimal(12, 2) NULL DEFAULT NULL,
  `Quantity` int NULL DEFAULT NULL,
  `LineTotal` decimal(12, 2) NULL DEFAULT NULL COMMENT 'UnitPrice` * `Quantity`',
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of order_items
-- ----------------------------
INSERT INTO `order_items` VALUES ('053269a6-e1a1-11f1-904e-002b67aa92f3', '0532365b-e1a1-11f1-904e-002b67aa92f3', 'p01', 'col11111-1111-1111-1111-111111111111', 'fa52ab79-e0ac-11f1-a297-002b67aa92f3', 10791.00, 1, 10791.00);
INSERT INTO `order_items` VALUES ('1843114f-e334-11f1-904e-002b67aa92f3', '18430552-e334-11f1-904e-002b67aa92f3', 'p01', 'col11111-1111-1111-1111-111111111111', 'fa53ee5c-e0ac-11f1-a297-002b67aa92f3', 10791.00, 1, 10791.00);
INSERT INTO `order_items` VALUES ('1f12a6c0-e334-11f1-904e-002b67aa92f3', '1f1295de-e334-11f1-904e-002b67aa92f3', 'p01', 'col11111-1111-1111-1111-111111111111', 'fa53ee5c-e0ac-11f1-a297-002b67aa92f3', 10791.00, 1, 10791.00);
INSERT INTO `order_items` VALUES ('31871714-e16f-11f1-904e-002b67aa92f3', '31844f02-e16f-11f1-904e-002b67aa92f3', 'p01', 'col11111-1111-1111-1111-111111111111', 'fa52ab79-e0ac-11f1-a297-002b67aa92f3', 10791.00, 1, 10791.00);
INSERT INTO `order_items` VALUES ('5452f731-e336-11f1-904e-002b67aa92f3', '5452eb98-e336-11f1-904e-002b67aa92f3', 'p01', 'col11111-1111-1111-1111-111111111111', 'fa53ee5c-e0ac-11f1-a297-002b67aa92f3', 10791.00, 2, 21582.00);
INSERT INTO `order_items` VALUES ('76298b1d-e29f-11f1-904e-002b67aa92f3', '76292d2a-e29f-11f1-904e-002b67aa92f3', 'p01', 'col11111-1111-1111-1111-111111111111', 'fa53ee5c-e0ac-11f1-a297-002b67aa92f3', 10791.00, 1, 10791.00);
INSERT INTO `order_items` VALUES ('88f94efd-e99c-11f1-acd3-002b67aa92f3', '88f8ee86-e99c-11f1-acd3-002b67aa92f3', 'p17', 'col11111-1111-1111-1111-111111111111', 'fa51bf6f-e0ac-11f1-a297-002b67aa92f3', 3192.00, 1, 3192.00);
INSERT INTO `order_items` VALUES ('942353e5-e29e-11f1-904e-002b67aa92f3', '9420680b-e29e-11f1-904e-002b67aa92f3', 'p07', 'col11111-1111-1111-1111-111111111111', 'fa52b07b-e0ac-11f1-a297-002b67aa92f3', 4543.00, 1, 4543.00);
INSERT INTO `order_items` VALUES ('aab801ba-e038-11f1-a297-002b67aa92f3', 'o1111111-1111-1111-1111-111111111111', 'p1111111-1111-1111-1111-111111111111', 'col11111-1111-1111-1111-111111111111', '3c9c6d6f-e038-11f1-a297-002b67aa92f3', 3399.00, 1, 3399.00);
INSERT INTO `order_items` VALUES ('b496c5ac-e336-11f1-904e-002b67aa92f3', 'b496b25a-e336-11f1-904e-002b67aa92f3', 'p01', 'col11111-1111-1111-1111-111111111111', 'fa53ee5c-e0ac-11f1-a297-002b67aa92f3', 10791.00, 1, 10791.00);
INSERT INTO `order_items` VALUES ('c2963cdd-e337-11f1-904e-002b67aa92f3', 'c296333d-e337-11f1-904e-002b67aa92f3', 'p01', 'col11111-1111-1111-1111-111111111111', 'fa53ee5c-e0ac-11f1-a297-002b67aa92f3', 10791.00, 1, 10791.00);
INSERT INTO `order_items` VALUES ('d77bb64e-e336-11f1-904e-002b67aa92f3', 'd77bad3d-e336-11f1-904e-002b67aa92f3', 'p01', 'col11111-1111-1111-1111-111111111111', 'fa53ee5c-e0ac-11f1-a297-002b67aa92f3', 10791.00, 1, 10791.00);
INSERT INTO `order_items` VALUES ('ecb16295-e99b-11f1-acd3-002b67aa92f3', 'ecb0962b-e99b-11f1-acd3-002b67aa92f3', 'p38', 'col11111-1111-1111-1111-111111111111', 'fa4f6e31-e0ac-11f1-a297-002b67aa92f3', 419.30, 1, 419.30);
INSERT INTO `order_items` VALUES ('f7ca721b-e337-11f1-904e-002b67aa92f3', 'f7ca68af-e337-11f1-904e-002b67aa92f3', 'p01', 'col11111-1111-1111-1111-111111111111', 'fa53ee5c-e0ac-11f1-a297-002b67aa92f3', 10791.00, 1, 10791.00);

-- ----------------------------
-- Table structure for orders
-- ----------------------------
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders`  (
  `ID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `OrderNumber` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `UserID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `PickupID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `ShippingAddress` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `ShippingPhone` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `DeliveryType` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `ShippingFee` decimal(12, 2) NULL DEFAULT NULL,
  `Subtotal` decimal(12, 2) NULL DEFAULT NULL,
  `PaymentType` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `TotalAmount` decimal(12, 2) NULL DEFAULT NULL COMMENT '= Subtotal + ShippingFee - DiscountAmount\',',
  `DiscountAmount` decimal(12, 2) NULL DEFAULT NULL,
  `Status` int NULL DEFAULT NULL COMMENT '1. Confirmed 2.In transit/awaiting pickup, 3.Completed, 4.Cancelled',
  `CreateDate` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of orders
-- ----------------------------
INSERT INTO `orders` VALUES ('0532365b-e1a1-11f1-904e-002b67aa92f3', 'SM261116053239', '1a696152-e03d-11f1-a297-002b67aa92f3', 'pp-1', NULL, '0999999999', 'delivery', 0.00, 10791.00, 'СБП', 10791.00, 0.00, 1, '2026-11-16 16:35:11');
INSERT INTO `orders` VALUES ('18430552-e334-11f1-904e-002b67aa92f3', 'SM261118184305', '1a696152-e03d-11f1-a297-002b67aa92f3', 'pp-1', 'Tomsk, Lenin Ave, 54', '0999999999', 'pickup', 0.00, 10791.00, 'СБП', 10791.00, 0.00, 1, '2026-11-18 16:40:31');
INSERT INTO `orders` VALUES ('1f1295de-e334-11f1-904e-002b67aa92f3', 'SM2611181F1296', '1a696152-e03d-11f1-a297-002b67aa92f3', 'pp-1', 'Tomsk, Lenin Ave, 54', '0999999999', 'pickup', 0.00, 10791.00, 'СБП', 10791.00, 0.00, 1, '2026-11-18 16:40:42');
INSERT INTO `orders` VALUES ('31844f02-e16f-11f1-904e-002b67aa92f3', 'SM26111631847A', '1a696152-e03d-11f1-a297-002b67aa92f3', 'pp-1', NULL, '0999999999', 'pickup', 0.00, 10791.00, 'СБП', 10791.00, 0.00, 1, '2026-11-16 10:38:31');
INSERT INTO `orders` VALUES ('5452eb98-e336-11f1-904e-002b67aa92f3', 'SM2611185452EC', '1a696152-e03d-11f1-a297-002b67aa92f3', 'pp-1', 'Tomsk, Lenin Ave, 54', '0999999999', 'pickup', 0.00, 21582.00, 'СБП', 21582.00, 0.00, 1, '2026-11-18 16:56:30');
INSERT INTO `orders` VALUES ('76292d2a-e29f-11f1-904e-002b67aa92f3', 'SM26111776292E', '1a696152-e03d-11f1-a297-002b67aa92f3', 'pp-1', NULL, '0999999999', 'pickup', 0.00, 10791.00, 'СБП', 10791.00, 0.00, 2, '2026-11-17 22:56:33');
INSERT INTO `orders` VALUES ('88f8ee86-e99c-11f1-acd3-002b67aa92f3', 'SM26112688F8EF', '1a696152-e03d-11f1-a297-002b67aa92f3', 'pp-1', NULL, '0999999999', 'pickup', 0.00, 3192.00, 'СБП', 3192.00, 0.00, 2, '2026-11-26 20:23:14');
INSERT INTO `orders` VALUES ('9420680b-e29e-11f1-904e-002b67aa92f3', 'SM261117942068', '1a696152-e03d-11f1-a297-002b67aa92f3', 'pp-1', NULL, '0999999999', 'pickup', 0.00, 4543.00, 'СБП', 4543.00, 0.00, 1, '2026-11-17 22:50:14');
INSERT INTO `orders` VALUES ('b496b25a-e336-11f1-904e-002b67aa92f3', 'SM261118B496B3', '1a696152-e03d-11f1-a297-002b67aa92f3', 'pp-1', 'Tomsk, Lenin Ave, 54', '0999999999', 'pickup', 0.00, 10791.00, 'СБП', 10791.00, 0.00, 1, '2026-11-18 16:59:12');
INSERT INTO `orders` VALUES ('c296333d-e337-11f1-904e-002b67aa92f3', 'SM261118C29633', '1a696152-e03d-11f1-a297-002b67aa92f3', 'pp-1', 'Tomsk, Lenin Ave, 54', '0999999999', 'pickup', 0.00, 10791.00, 'СБП', 10791.00, 0.00, 1, '2026-11-18 17:06:45');
INSERT INTO `orders` VALUES ('d77bad3d-e336-11f1-904e-002b67aa92f3', 'SM261118D77BAD', '1a696152-e03d-11f1-a297-002b67aa92f3', 'pp-1', 'Tomsk, Lenin Ave, 54', '0999999999', 'pickup', 0.00, 10791.00, 'СБП', 10791.00, 0.00, 1, '2026-11-18 17:00:10');
INSERT INTO `orders` VALUES ('ecb0962b-e99b-11f1-acd3-002b67aa92f3', 'SM261126ECB0BF', '1a696152-e03d-11f1-a297-002b67aa92f3', 'pp-1', NULL, '0999999999', 'pickup', 0.00, 419.30, 'СБП', 419.30, 0.00, 2, '2026-11-26 20:18:52');
INSERT INTO `orders` VALUES ('f7ca68af-e337-11f1-904e-002b67aa92f3', 'SM261118F7CA68', '1a696152-e03d-11f1-a297-002b67aa92f3', 'pp-1', 'Tomsk, Lenin Ave, 54', '0999999999', 'pickup', 0.00, 10791.00, 'СБП', 10791.00, 0.00, 1, '2026-11-18 17:08:14');
INSERT INTO `orders` VALUES ('o1111111-1111-1111-1111-111111111111', 'SM260101ABC123', 'u1111111-1111-1111-1111-111111111111', 'pp-1', NULL, '+79099089012', 'pickup', 0.00, 3399.00, 'СБП', 3399.00, 0.00, 2, '2026-11-14 21:35:41');

-- ----------------------------
-- Table structure for pickup_points
-- ----------------------------
DROP TABLE IF EXISTS `pickup_points`;
CREATE TABLE `pickup_points`  (
  `PickupID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `Address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Latitude` decimal(10, 8) NOT NULL,
  `Longitude` decimal(11, 8) NOT NULL,
  `WorkingHours` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `StorageDays` int NULL DEFAULT 14,
  `IsActive` tinyint NULL DEFAULT 1,
  `PointType` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '\'store | partner | locker',
  `PickupFee` decimal(12, 2) NULL DEFAULT NULL,
  `EtaDaysMin` int NULL DEFAULT NULL,
  `EtaDaysMax` int NULL DEFAULT NULL,
  `IsInstant` tinyint NULL DEFAULT 0 COMMENT '1 = nhận trong ngày (chip \"Через 15 минут\")',
  `PrepayPercent` int NULL DEFAULT NULL,
  PRIMARY KEY (`PickupID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pickup_points
-- ----------------------------
INSERT INTO `pickup_points` VALUES ('d07ccdf3-e173-11f1-904e-002b67aa92f3', 'Пункт выдачи Яндекс Маркет', 'Томск, улица Гоголя, Дом 36/5', 56.48460000, 84.94820000, 'Пн-Вс: 10:00 - 20:00', 7, 1, 'partner', 290.00, 1, 2, 0, 100);
INSERT INTO `pickup_points` VALUES ('d07ce8e0-e173-11f1-904e-002b67aa92f3', 'Пункт выдачи Яндекс Маркет', 'Томск, Комсомольский проспект, Дом 48Б', 56.49770000, 84.97440000, 'Пн-Вс: 10:00 - 20:00', 7, 1, 'partner', 290.00, 1, 2, 0, 100);
INSERT INTO `pickup_points` VALUES ('d07ceaa2-e173-11f1-904e-002b67aa92f3', 'Пункт выдачи Яндекс Маркет', 'Томск, Грузинская улица, Дом 14', 56.50100000, 84.98000000, 'Пн-Вс: 10:00 - 20:00', 7, 1, 'partner', 290.00, 1, 2, 0, 100);
INSERT INTO `pickup_points` VALUES ('d07ceb40-e173-11f1-904e-002b67aa92f3', 'Пункт выдачи Яндекс Маркет', 'Томск, улица Ломоносова, Дом 5', 56.49500000, 84.96000000, 'Пн-Вс: 10:00 - 20:00', 7, 1, 'partner', 290.00, 1, 2, 0, 100);
INSERT INTO `pickup_points` VALUES ('d07cebbc-e173-11f1-904e-002b67aa92f3', 'Пункт выдачи Яндекс Маркет', 'Томск, Речной переулок, Дом 6', 56.48800000, 84.97000000, 'Пн-Вс: 10:00 - 20:00', 7, 1, 'partner', 290.00, 1, 2, 0, 100);
INSERT INTO `pickup_points` VALUES ('d07cec59-e173-11f1-904e-002b67aa92f3', 'Пункт выдачи Яндекс Маркет', 'Томск, проспект Фрунзе, Дом 94', 56.49000000, 84.95500000, 'Пн-Вс: 10:00 - 20:00', 7, 1, 'partner', 290.00, 1, 2, 0, 100);
INSERT INTO `pickup_points` VALUES ('pp-1', 'Спортмастер Томск', 'г. Томск, ТЦ \"Мегаполис\", пр-т. Ленина, д. 217/14', 56.49770000, 84.97440000, 'Пн-Вс: 10:00 - 22:00', 14, 1, 'store', 100.00, 0, 1, 1, 100);
INSERT INTO `pickup_points` VALUES ('pp-2', 'Пункт выдачи Boxberry', 'Томск, пр. Ленина, 54', 56.48460000, 84.94820000, 'Пн-Пт: 09:00 - 20:00', 7, 1, 'partner', 150.00, 1, 3, 0, 100);

-- ----------------------------
-- Table structure for product_characteristics
-- ----------------------------
DROP TABLE IF EXISTS `product_characteristics`;
CREATE TABLE `product_characteristics`  (
  `CharateristicID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `CharKey` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `CharValue` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `ProductID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `GroupTitle` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `SortOrder` int NULL DEFAULT NULL,
  PRIMARY KEY (`CharateristicID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of product_characteristics
-- ----------------------------
INSERT INTO `product_characteristics` VALUES ('aaae22a9-e038-11f1-a297-002b67aa92f3', 'Тип', 'Кроссовки', 'p1111111-1111-1111-1111-111111111111', 'Основные', 1);
INSERT INTO `product_characteristics` VALUES ('aaae2596-e038-11f1-a297-002b67aa92f3', 'Вид спорта', 'Лайфстайл', 'p1111111-1111-1111-1111-111111111111', 'Основные', 2);
INSERT INTO `product_characteristics` VALUES ('aaae2689-e038-11f1-a297-002b67aa92f3', 'Сезон', 'Демисезон', 'p1111111-1111-1111-1111-111111111111', 'Основные', 3);

-- ----------------------------
-- Table structure for product_collections
-- ----------------------------
DROP TABLE IF EXISTS `product_collections`;
CREATE TABLE `product_collections`  (
  `ProductID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `CollectionID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of product_collections
-- ----------------------------
INSERT INTO `product_collections` VALUES ('p1111111-1111-1111-1111-111111111111', 'col-1');
INSERT INTO `product_collections` VALUES ('p6666666-6666-6666-6666-666666666666', 'col-1');
INSERT INTO `product_collections` VALUES ('p3333333-3333-3333-3333-333333333333', 'col-3');
INSERT INTO `product_collections` VALUES ('p7777777-7777-7777-7777-777777777777', 'col-3');

-- ----------------------------
-- Table structure for product_colors
-- ----------------------------
DROP TABLE IF EXISTS `product_colors`;
CREATE TABLE `product_colors`  (
  `ProductID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ColorID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of product_colors
-- ----------------------------
INSERT INTO `product_colors` VALUES ('p01', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p02', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p03', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p04', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p05', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p06', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p07', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p08', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p09', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p10', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p11', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p12', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p13', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p14', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p15', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p16', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p17', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p18', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p19', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p20', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p21', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p22', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p23', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p24', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p25', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p26', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p27', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p28', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p29', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p30', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p31', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p32', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p33', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p34', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p35', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p36', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p37', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p38', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p39', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p40', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p41', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p42', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p43', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p44', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p45', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p46', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p47', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p48', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p49', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p50', 'col11111-1111-1111-1111-111111111111');
INSERT INTO `product_colors` VALUES ('p01', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p02', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p03', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p04', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p05', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p06', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p07', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p08', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p09', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p10', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p11', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p12', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p13', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p14', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p15', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p16', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p17', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p18', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p19', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p20', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p21', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p22', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p23', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p24', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p25', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p26', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p27', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p28', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p29', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p30', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p31', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p32', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p33', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p34', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p35', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p36', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p37', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p38', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p39', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p40', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p41', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p42', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p43', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p44', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p45', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p46', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p47', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p48', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p49', 'col22222-2222-2222-2222-222222222222');
INSERT INTO `product_colors` VALUES ('p50', 'col22222-2222-2222-2222-222222222222');

-- ----------------------------
-- Table structure for product_reviews
-- ----------------------------
DROP TABLE IF EXISTS `product_reviews`;
CREATE TABLE `product_reviews`  (
  `ReviewID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ProductID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `UserID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `Rating` int NULL DEFAULT NULL,
  `comment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `CreateDate` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ReviewID`) USING BTREE,
  CONSTRAINT `product_reviews_chk_1` CHECK (`Rating` between 1 and 5)
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of product_reviews
-- ----------------------------
INSERT INTO `product_reviews` VALUES ('59f59834-e03d-11f1-a297-002b67aa92f3', 'p1111111-1111-1111-1111-111111111111', '1a696152-e03d-11f1-a297-002b67aa92f3', 5, 'Отличный товар!', '2026-11-14 22:09:37');
INSERT INTO `product_reviews` VALUES ('aab0c561-e038-11f1-a297-002b67aa92f3', 'p1111111-1111-1111-1111-111111111111', 'u1111111-1111-1111-1111-111111111111', 5, 'Отличные кроссовки, очень удобные!', '2026-11-14 21:35:41');
INSERT INTO `product_reviews` VALUES ('aab0d399-e038-11f1-a297-002b67aa92f3', 'p5555555-5555-5555-5555-555555555555', 'u1111111-1111-1111-1111-111111111111', 4, 'Хорошие, но маломерят.', '2026-11-14 21:35:41');

-- ----------------------------
-- Table structure for product_sections
-- ----------------------------
DROP TABLE IF EXISTS `product_sections`;
CREATE TABLE `product_sections`  (
  `SectionID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ProductID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `SectionKey` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'amortization | technology | reviews | ...',
  `Title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `Body` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `SortOrder` int NOT NULL DEFAULT 0,
  PRIMARY KEY (`SectionID`) USING BTREE,
  INDEX `idx_sections_product`(`ProductID` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of product_sections
-- ----------------------------

-- ----------------------------
-- Table structure for product_sizes
-- ----------------------------
DROP TABLE IF EXISTS `product_sizes`;
CREATE TABLE `product_sizes`  (
  `ID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Size` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `StockQuantity` int NULL DEFAULT NULL,
  `ProductID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `FootLengthCm` decimal(4, 1) NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of product_sizes
-- ----------------------------
INSERT INTO `product_sizes` VALUES ('fa4f5f92-e0ac-11f1-a297-002b67aa92f3', 'S', 19, 'p01', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f6212-e0ac-11f1-a297-002b67aa92f3', 'S', 19, 'p02', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f62f0-e0ac-11f1-a297-002b67aa92f3', 'S', 14, 'p03', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f635a-e0ac-11f1-a297-002b67aa92f3', 'S', 9, 'p04', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f63b4-e0ac-11f1-a297-002b67aa92f3', 'S', 20, 'p05', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f6408-e0ac-11f1-a297-002b67aa92f3', 'S', 5, 'p06', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f645b-e0ac-11f1-a297-002b67aa92f3', 'S', 22, 'p07', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f64b3-e0ac-11f1-a297-002b67aa92f3', 'S', 12, 'p08', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f6509-e0ac-11f1-a297-002b67aa92f3', 'S', 7, 'p09', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f655b-e0ac-11f1-a297-002b67aa92f3', 'S', 14, 'p10', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f65ae-e0ac-11f1-a297-002b67aa92f3', 'S', 5, 'p11', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f6600-e0ac-11f1-a297-002b67aa92f3', 'S', 19, 'p12', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f6651-e0ac-11f1-a297-002b67aa92f3', 'S', 14, 'p13', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f66a0-e0ac-11f1-a297-002b67aa92f3', 'S', 12, 'p14', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f66f0-e0ac-11f1-a297-002b67aa92f3', 'S', 10, 'p15', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f6740-e0ac-11f1-a297-002b67aa92f3', 'S', 10, 'p16', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f6790-e0ac-11f1-a297-002b67aa92f3', 'S', 16, 'p17', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f67f1-e0ac-11f1-a297-002b67aa92f3', 'S', 7, 'p18', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f6842-e0ac-11f1-a297-002b67aa92f3', 'S', 21, 'p19', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f6892-e0ac-11f1-a297-002b67aa92f3', 'S', 19, 'p20', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f68e0-e0ac-11f1-a297-002b67aa92f3', 'S', 6, 'p21', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f6932-e0ac-11f1-a297-002b67aa92f3', 'S', 11, 'p22', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f698c-e0ac-11f1-a297-002b67aa92f3', 'S', 11, 'p23', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f69dc-e0ac-11f1-a297-002b67aa92f3', 'S', 17, 'p24', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f6a2b-e0ac-11f1-a297-002b67aa92f3', 'S', 7, 'p25', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f6a79-e0ac-11f1-a297-002b67aa92f3', 'S', 19, 'p26', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f6ac6-e0ac-11f1-a297-002b67aa92f3', 'S', 11, 'p27', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f6b15-e0ac-11f1-a297-002b67aa92f3', 'S', 13, 'p28', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f6b64-e0ac-11f1-a297-002b67aa92f3', 'S', 5, 'p29', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f6bb3-e0ac-11f1-a297-002b67aa92f3', 'S', 5, 'p30', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f6c04-e0ac-11f1-a297-002b67aa92f3', 'S', 5, 'p31', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f6c53-e0ac-11f1-a297-002b67aa92f3', 'S', 5, 'p32', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f6ca3-e0ac-11f1-a297-002b67aa92f3', 'S', 7, 'p33', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f6cf1-e0ac-11f1-a297-002b67aa92f3', 'S', 15, 'p34', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f6d43-e0ac-11f1-a297-002b67aa92f3', 'S', 11, 'p35', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f6d91-e0ac-11f1-a297-002b67aa92f3', 'S', 23, 'p36', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f6ddf-e0ac-11f1-a297-002b67aa92f3', 'S', 20, 'p37', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f6e31-e0ac-11f1-a297-002b67aa92f3', 'S', 22, 'p38', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f6eb6-e0ac-11f1-a297-002b67aa92f3', 'S', 14, 'p39', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f6f39-e0ac-11f1-a297-002b67aa92f3', 'S', 15, 'p40', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f6fb6-e0ac-11f1-a297-002b67aa92f3', 'S', 9, 'p41', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f7032-e0ac-11f1-a297-002b67aa92f3', 'S', 14, 'p42', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f70bc-e0ac-11f1-a297-002b67aa92f3', 'S', 21, 'p43', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f7139-e0ac-11f1-a297-002b67aa92f3', 'S', 15, 'p44', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f718b-e0ac-11f1-a297-002b67aa92f3', 'S', 10, 'p45', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f71de-e0ac-11f1-a297-002b67aa92f3', 'S', 21, 'p46', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f722b-e0ac-11f1-a297-002b67aa92f3', 'S', 9, 'p47', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f7279-e0ac-11f1-a297-002b67aa92f3', 'S', 16, 'p48', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f72c5-e0ac-11f1-a297-002b67aa92f3', 'S', 10, 'p49', NULL);
INSERT INTO `product_sizes` VALUES ('fa4f7311-e0ac-11f1-a297-002b67aa92f3', 'S', 19, 'p50', NULL);
INSERT INTO `product_sizes` VALUES ('fa507fb0-e0ac-11f1-a297-002b67aa92f3', 'M', 20, 'p01', NULL);
INSERT INTO `product_sizes` VALUES ('fa50823f-e0ac-11f1-a297-002b67aa92f3', 'M', 19, 'p02', NULL);
INSERT INTO `product_sizes` VALUES ('fa5082bd-e0ac-11f1-a297-002b67aa92f3', 'M', 11, 'p03', NULL);
INSERT INTO `product_sizes` VALUES ('fa508312-e0ac-11f1-a297-002b67aa92f3', 'M', 14, 'p04', NULL);
INSERT INTO `product_sizes` VALUES ('fa50835c-e0ac-11f1-a297-002b67aa92f3', 'M', 10, 'p05', NULL);
INSERT INTO `product_sizes` VALUES ('fa5083a6-e0ac-11f1-a297-002b67aa92f3', 'M', 24, 'p06', NULL);
INSERT INTO `product_sizes` VALUES ('fa5083f1-e0ac-11f1-a297-002b67aa92f3', 'M', 24, 'p07', NULL);
INSERT INTO `product_sizes` VALUES ('fa50843d-e0ac-11f1-a297-002b67aa92f3', 'M', 5, 'p08', NULL);
INSERT INTO `product_sizes` VALUES ('fa508486-e0ac-11f1-a297-002b67aa92f3', 'M', 8, 'p09', NULL);
INSERT INTO `product_sizes` VALUES ('fa5084d1-e0ac-11f1-a297-002b67aa92f3', 'M', 20, 'p10', NULL);
INSERT INTO `product_sizes` VALUES ('fa508518-e0ac-11f1-a297-002b67aa92f3', 'M', 10, 'p11', NULL);
INSERT INTO `product_sizes` VALUES ('fa508560-e0ac-11f1-a297-002b67aa92f3', 'M', 7, 'p12', NULL);
INSERT INTO `product_sizes` VALUES ('fa5085c4-e0ac-11f1-a297-002b67aa92f3', 'M', 22, 'p13', NULL);
INSERT INTO `product_sizes` VALUES ('fa50860e-e0ac-11f1-a297-002b67aa92f3', 'M', 24, 'p14', NULL);
INSERT INTO `product_sizes` VALUES ('fa50865c-e0ac-11f1-a297-002b67aa92f3', 'M', 11, 'p15', NULL);
INSERT INTO `product_sizes` VALUES ('fa5086a6-e0ac-11f1-a297-002b67aa92f3', 'M', 17, 'p16', NULL);
INSERT INTO `product_sizes` VALUES ('fa5086ee-e0ac-11f1-a297-002b67aa92f3', 'M', 10, 'p17', NULL);
INSERT INTO `product_sizes` VALUES ('fa508743-e0ac-11f1-a297-002b67aa92f3', 'M', 12, 'p18', NULL);
INSERT INTO `product_sizes` VALUES ('fa50878b-e0ac-11f1-a297-002b67aa92f3', 'M', 5, 'p19', NULL);
INSERT INTO `product_sizes` VALUES ('fa5087d3-e0ac-11f1-a297-002b67aa92f3', 'M', 6, 'p20', NULL);
INSERT INTO `product_sizes` VALUES ('fa50881a-e0ac-11f1-a297-002b67aa92f3', 'M', 12, 'p21', NULL);
INSERT INTO `product_sizes` VALUES ('fa50885f-e0ac-11f1-a297-002b67aa92f3', 'M', 14, 'p22', NULL);
INSERT INTO `product_sizes` VALUES ('fa5088b6-e0ac-11f1-a297-002b67aa92f3', 'M', 13, 'p23', NULL);
INSERT INTO `product_sizes` VALUES ('fa508900-e0ac-11f1-a297-002b67aa92f3', 'M', 17, 'p24', NULL);
INSERT INTO `product_sizes` VALUES ('fa508948-e0ac-11f1-a297-002b67aa92f3', 'M', 20, 'p25', NULL);
INSERT INTO `product_sizes` VALUES ('fa508991-e0ac-11f1-a297-002b67aa92f3', 'M', 7, 'p26', NULL);
INSERT INTO `product_sizes` VALUES ('fa5089db-e0ac-11f1-a297-002b67aa92f3', 'M', 10, 'p27', NULL);
INSERT INTO `product_sizes` VALUES ('fa508a23-e0ac-11f1-a297-002b67aa92f3', 'M', 22, 'p28', NULL);
INSERT INTO `product_sizes` VALUES ('fa508a69-e0ac-11f1-a297-002b67aa92f3', 'M', 18, 'p29', NULL);
INSERT INTO `product_sizes` VALUES ('fa508aae-e0ac-11f1-a297-002b67aa92f3', 'M', 20, 'p30', NULL);
INSERT INTO `product_sizes` VALUES ('fa508af3-e0ac-11f1-a297-002b67aa92f3', 'M', 19, 'p31', NULL);
INSERT INTO `product_sizes` VALUES ('fa508b3f-e0ac-11f1-a297-002b67aa92f3', 'M', 14, 'p32', NULL);
INSERT INTO `product_sizes` VALUES ('fa508b85-e0ac-11f1-a297-002b67aa92f3', 'M', 6, 'p33', NULL);
INSERT INTO `product_sizes` VALUES ('fa508bcc-e0ac-11f1-a297-002b67aa92f3', 'M', 24, 'p34', NULL);
INSERT INTO `product_sizes` VALUES ('fa508c12-e0ac-11f1-a297-002b67aa92f3', 'M', 16, 'p35', NULL);
INSERT INTO `product_sizes` VALUES ('fa508c5a-e0ac-11f1-a297-002b67aa92f3', 'M', 23, 'p36', NULL);
INSERT INTO `product_sizes` VALUES ('fa508ca0-e0ac-11f1-a297-002b67aa92f3', 'M', 23, 'p37', NULL);
INSERT INTO `product_sizes` VALUES ('fa508ce7-e0ac-11f1-a297-002b67aa92f3', 'M', 21, 'p38', NULL);
INSERT INTO `product_sizes` VALUES ('fa508d2f-e0ac-11f1-a297-002b67aa92f3', 'M', 10, 'p39', NULL);
INSERT INTO `product_sizes` VALUES ('fa508d77-e0ac-11f1-a297-002b67aa92f3', 'M', 6, 'p40', NULL);
INSERT INTO `product_sizes` VALUES ('fa508dbc-e0ac-11f1-a297-002b67aa92f3', 'M', 13, 'p41', NULL);
INSERT INTO `product_sizes` VALUES ('fa508e01-e0ac-11f1-a297-002b67aa92f3', 'M', 24, 'p42', NULL);
INSERT INTO `product_sizes` VALUES ('fa508e48-e0ac-11f1-a297-002b67aa92f3', 'M', 15, 'p43', NULL);
INSERT INTO `product_sizes` VALUES ('fa508e99-e0ac-11f1-a297-002b67aa92f3', 'M', 18, 'p44', NULL);
INSERT INTO `product_sizes` VALUES ('fa508ee0-e0ac-11f1-a297-002b67aa92f3', 'M', 22, 'p45', NULL);
INSERT INTO `product_sizes` VALUES ('fa508f26-e0ac-11f1-a297-002b67aa92f3', 'M', 13, 'p46', NULL);
INSERT INTO `product_sizes` VALUES ('fa508f6b-e0ac-11f1-a297-002b67aa92f3', 'M', 14, 'p47', NULL);
INSERT INTO `product_sizes` VALUES ('fa508fb5-e0ac-11f1-a297-002b67aa92f3', 'M', 5, 'p48', NULL);
INSERT INTO `product_sizes` VALUES ('fa508ffb-e0ac-11f1-a297-002b67aa92f3', 'M', 18, 'p49', NULL);
INSERT INTO `product_sizes` VALUES ('fa509041-e0ac-11f1-a297-002b67aa92f3', 'M', 10, 'p50', NULL);
INSERT INTO `product_sizes` VALUES ('fa51b7f5-e0ac-11f1-a297-002b67aa92f3', 'L', 14, 'p01', NULL);
INSERT INTO `product_sizes` VALUES ('fa51bad2-e0ac-11f1-a297-002b67aa92f3', 'L', 13, 'p02', NULL);
INSERT INTO `product_sizes` VALUES ('fa51bb45-e0ac-11f1-a297-002b67aa92f3', 'L', 20, 'p03', NULL);
INSERT INTO `product_sizes` VALUES ('fa51bb96-e0ac-11f1-a297-002b67aa92f3', 'L', 16, 'p04', NULL);
INSERT INTO `product_sizes` VALUES ('fa51bbe9-e0ac-11f1-a297-002b67aa92f3', 'L', 18, 'p05', NULL);
INSERT INTO `product_sizes` VALUES ('fa51bc37-e0ac-11f1-a297-002b67aa92f3', 'L', 14, 'p06', NULL);
INSERT INTO `product_sizes` VALUES ('fa51bc84-e0ac-11f1-a297-002b67aa92f3', 'L', 13, 'p07', NULL);
INSERT INTO `product_sizes` VALUES ('fa51bccd-e0ac-11f1-a297-002b67aa92f3', 'L', 20, 'p08', NULL);
INSERT INTO `product_sizes` VALUES ('fa51bd1a-e0ac-11f1-a297-002b67aa92f3', 'L', 17, 'p09', NULL);
INSERT INTO `product_sizes` VALUES ('fa51bd6c-e0ac-11f1-a297-002b67aa92f3', 'L', 20, 'p10', NULL);
INSERT INTO `product_sizes` VALUES ('fa51bdb4-e0ac-11f1-a297-002b67aa92f3', 'L', 24, 'p11', NULL);
INSERT INTO `product_sizes` VALUES ('fa51bdfb-e0ac-11f1-a297-002b67aa92f3', 'L', 14, 'p12', NULL);
INSERT INTO `product_sizes` VALUES ('fa51be47-e0ac-11f1-a297-002b67aa92f3', 'L', 13, 'p13', NULL);
INSERT INTO `product_sizes` VALUES ('fa51be94-e0ac-11f1-a297-002b67aa92f3', 'L', 19, 'p14', NULL);
INSERT INTO `product_sizes` VALUES ('fa51bedc-e0ac-11f1-a297-002b67aa92f3', 'L', 14, 'p15', NULL);
INSERT INTO `product_sizes` VALUES ('fa51bf24-e0ac-11f1-a297-002b67aa92f3', 'L', 5, 'p16', NULL);
INSERT INTO `product_sizes` VALUES ('fa51bf6f-e0ac-11f1-a297-002b67aa92f3', 'L', 20, 'p17', NULL);
INSERT INTO `product_sizes` VALUES ('fa51bfcc-e0ac-11f1-a297-002b67aa92f3', 'L', 6, 'p18', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c015-e0ac-11f1-a297-002b67aa92f3', 'L', 22, 'p19', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c05e-e0ac-11f1-a297-002b67aa92f3', 'L', 6, 'p20', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c0a7-e0ac-11f1-a297-002b67aa92f3', 'L', 22, 'p21', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c0ed-e0ac-11f1-a297-002b67aa92f3', 'L', 5, 'p22', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c13b-e0ac-11f1-a297-002b67aa92f3', 'L', 15, 'p23', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c185-e0ac-11f1-a297-002b67aa92f3', 'L', 14, 'p24', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c1ce-e0ac-11f1-a297-002b67aa92f3', 'L', 23, 'p25', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c216-e0ac-11f1-a297-002b67aa92f3', 'L', 7, 'p26', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c25e-e0ac-11f1-a297-002b67aa92f3', 'L', 22, 'p27', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c2a7-e0ac-11f1-a297-002b67aa92f3', 'L', 24, 'p28', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c2ee-e0ac-11f1-a297-002b67aa92f3', 'L', 8, 'p29', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c332-e0ac-11f1-a297-002b67aa92f3', 'L', 6, 'p30', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c377-e0ac-11f1-a297-002b67aa92f3', 'L', 21, 'p31', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c3bc-e0ac-11f1-a297-002b67aa92f3', 'L', 23, 'p32', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c404-e0ac-11f1-a297-002b67aa92f3', 'L', 7, 'p33', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c449-e0ac-11f1-a297-002b67aa92f3', 'L', 21, 'p34', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c48f-e0ac-11f1-a297-002b67aa92f3', 'L', 20, 'p35', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c4d4-e0ac-11f1-a297-002b67aa92f3', 'L', 12, 'p36', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c51a-e0ac-11f1-a297-002b67aa92f3', 'L', 18, 'p37', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c561-e0ac-11f1-a297-002b67aa92f3', 'L', 7, 'p38', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c5a6-e0ac-11f1-a297-002b67aa92f3', 'L', 18, 'p39', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c5ec-e0ac-11f1-a297-002b67aa92f3', 'L', 5, 'p40', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c633-e0ac-11f1-a297-002b67aa92f3', 'L', 24, 'p41', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c679-e0ac-11f1-a297-002b67aa92f3', 'L', 24, 'p42', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c6bf-e0ac-11f1-a297-002b67aa92f3', 'L', 21, 'p43', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c70f-e0ac-11f1-a297-002b67aa92f3', 'L', 7, 'p44', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c759-e0ac-11f1-a297-002b67aa92f3', 'L', 10, 'p45', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c79d-e0ac-11f1-a297-002b67aa92f3', 'L', 23, 'p46', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c7e2-e0ac-11f1-a297-002b67aa92f3', 'L', 22, 'p47', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c827-e0ac-11f1-a297-002b67aa92f3', 'L', 17, 'p48', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c870-e0ac-11f1-a297-002b67aa92f3', 'L', 13, 'p49', NULL);
INSERT INTO `product_sizes` VALUES ('fa51c92b-e0ac-11f1-a297-002b67aa92f3', 'L', 10, 'p50', NULL);
INSERT INTO `product_sizes` VALUES ('fa52ab79-e0ac-11f1-a297-002b67aa92f3', '40', 0, 'p01', NULL);
INSERT INTO `product_sizes` VALUES ('fa52aea5-e0ac-11f1-a297-002b67aa92f3', '40', 9, 'p02', NULL);
INSERT INTO `product_sizes` VALUES ('fa52af2a-e0ac-11f1-a297-002b67aa92f3', '40', 8, 'p03', NULL);
INSERT INTO `product_sizes` VALUES ('fa52af82-e0ac-11f1-a297-002b67aa92f3', '40', 5, 'p04', NULL);
INSERT INTO `product_sizes` VALUES ('fa52afd5-e0ac-11f1-a297-002b67aa92f3', '40', 9, 'p05', NULL);
INSERT INTO `product_sizes` VALUES ('fa52b02c-e0ac-11f1-a297-002b67aa92f3', '40', 1, 'p06', NULL);
INSERT INTO `product_sizes` VALUES ('fa52b07b-e0ac-11f1-a297-002b67aa92f3', '40', 5, 'p07', NULL);
INSERT INTO `product_sizes` VALUES ('fa52b0ca-e0ac-11f1-a297-002b67aa92f3', '40', 8, 'p08', NULL);
INSERT INTO `product_sizes` VALUES ('fa52b11a-e0ac-11f1-a297-002b67aa92f3', '40', 9, 'p09', NULL);
INSERT INTO `product_sizes` VALUES ('fa52b16a-e0ac-11f1-a297-002b67aa92f3', '40', 3, 'p10', NULL);
INSERT INTO `product_sizes` VALUES ('fa52b1b7-e0ac-11f1-a297-002b67aa92f3', '40', 9, 'p11', NULL);
INSERT INTO `product_sizes` VALUES ('fa52b204-e0ac-11f1-a297-002b67aa92f3', '40', 2, 'p12', NULL);
INSERT INTO `product_sizes` VALUES ('fa52b251-e0ac-11f1-a297-002b67aa92f3', '40', 6, 'p13', NULL);
INSERT INTO `product_sizes` VALUES ('fa52b29f-e0ac-11f1-a297-002b67aa92f3', '40', 1, 'p14', NULL);
INSERT INTO `product_sizes` VALUES ('fa52b2ee-e0ac-11f1-a297-002b67aa92f3', '40', 6, 'p15', NULL);
INSERT INTO `product_sizes` VALUES ('fa53ee5c-e0ac-11f1-a297-002b67aa92f3', '41', 0, 'p01', NULL);
INSERT INTO `product_sizes` VALUES ('fa53f05a-e0ac-11f1-a297-002b67aa92f3', '41', 6, 'p02', NULL);
INSERT INTO `product_sizes` VALUES ('fa53f0c6-e0ac-11f1-a297-002b67aa92f3', '41', 1, 'p03', NULL);
INSERT INTO `product_sizes` VALUES ('fa53f120-e0ac-11f1-a297-002b67aa92f3', '41', 7, 'p04', NULL);
INSERT INTO `product_sizes` VALUES ('fa53f16d-e0ac-11f1-a297-002b67aa92f3', '41', 3, 'p05', NULL);
INSERT INTO `product_sizes` VALUES ('fa53f1bb-e0ac-11f1-a297-002b67aa92f3', '41', 2, 'p06', NULL);
INSERT INTO `product_sizes` VALUES ('fa53f208-e0ac-11f1-a297-002b67aa92f3', '41', 2, 'p07', NULL);
INSERT INTO `product_sizes` VALUES ('fa53f251-e0ac-11f1-a297-002b67aa92f3', '41', 2, 'p08', NULL);
INSERT INTO `product_sizes` VALUES ('fa53f29d-e0ac-11f1-a297-002b67aa92f3', '41', 2, 'p09', NULL);
INSERT INTO `product_sizes` VALUES ('fa53f2ee-e0ac-11f1-a297-002b67aa92f3', '41', 5, 'p10', NULL);
INSERT INTO `product_sizes` VALUES ('fa53f336-e0ac-11f1-a297-002b67aa92f3', '41', 1, 'p11', NULL);
INSERT INTO `product_sizes` VALUES ('fa53f37f-e0ac-11f1-a297-002b67aa92f3', '41', 6, 'p12', NULL);
INSERT INTO `product_sizes` VALUES ('fa53f3c6-e0ac-11f1-a297-002b67aa92f3', '41', 7, 'p13', NULL);
INSERT INTO `product_sizes` VALUES ('fa53f40e-e0ac-11f1-a297-002b67aa92f3', '41', 6, 'p14', NULL);
INSERT INTO `product_sizes` VALUES ('fa53f455-e0ac-11f1-a297-002b67aa92f3', '41', 9, 'p15', NULL);
INSERT INTO `product_sizes` VALUES ('fa55186e-e0ac-11f1-a297-002b67aa92f3', '42', 8, 'p01', NULL);
INSERT INTO `product_sizes` VALUES ('fa551a4f-e0ac-11f1-a297-002b67aa92f3', '42', 10, 'p02', NULL);
INSERT INTO `product_sizes` VALUES ('fa551aba-e0ac-11f1-a297-002b67aa92f3', '42', 8, 'p03', NULL);
INSERT INTO `product_sizes` VALUES ('fa551b0a-e0ac-11f1-a297-002b67aa92f3', '42', 10, 'p04', NULL);
INSERT INTO `product_sizes` VALUES ('fa551b57-e0ac-11f1-a297-002b67aa92f3', '42', 4, 'p05', NULL);
INSERT INTO `product_sizes` VALUES ('fa551ba1-e0ac-11f1-a297-002b67aa92f3', '42', 1, 'p06', NULL);
INSERT INTO `product_sizes` VALUES ('fa551be8-e0ac-11f1-a297-002b67aa92f3', '42', 10, 'p07', NULL);
INSERT INTO `product_sizes` VALUES ('fa551c2e-e0ac-11f1-a297-002b67aa92f3', '42', 8, 'p08', NULL);
INSERT INTO `product_sizes` VALUES ('fa551c72-e0ac-11f1-a297-002b67aa92f3', '42', 1, 'p09', NULL);
INSERT INTO `product_sizes` VALUES ('fa551cba-e0ac-11f1-a297-002b67aa92f3', '42', 10, 'p10', NULL);
INSERT INTO `product_sizes` VALUES ('fa551d01-e0ac-11f1-a297-002b67aa92f3', '42', 6, 'p11', NULL);
INSERT INTO `product_sizes` VALUES ('fa551d47-e0ac-11f1-a297-002b67aa92f3', '42', 9, 'p12', NULL);
INSERT INTO `product_sizes` VALUES ('fa551d91-e0ac-11f1-a297-002b67aa92f3', '42', 6, 'p13', NULL);
INSERT INTO `product_sizes` VALUES ('fa551dd9-e0ac-11f1-a297-002b67aa92f3', '42', 1, 'p14', NULL);
INSERT INTO `product_sizes` VALUES ('fa551e1e-e0ac-11f1-a297-002b67aa92f3', '42', 9, 'p15', NULL);

-- ----------------------------
-- Table structure for product_technologies
-- ----------------------------
DROP TABLE IF EXISTS `product_technologies`;
CREATE TABLE `product_technologies`  (
  `ID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ProductID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `Technology` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of product_technologies
-- ----------------------------
INSERT INTO `product_technologies` VALUES ('6f816f41-e29a-11f1-904e-002b67aa92f3', 'p01', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f816f95-e29a-11f1-904e-002b67aa92f3', 'p02', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f816fa4-e29a-11f1-904e-002b67aa92f3', 'p03', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f816fb1-e29a-11f1-904e-002b67aa92f3', 'p04', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f816fbc-e29a-11f1-904e-002b67aa92f3', 'p05', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f816fc9-e29a-11f1-904e-002b67aa92f3', 'p06', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f816fd5-e29a-11f1-904e-002b67aa92f3', 'p07', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f816fe1-e29a-11f1-904e-002b67aa92f3', 'p08', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f816fec-e29a-11f1-904e-002b67aa92f3', 'p09', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f816ff8-e29a-11f1-904e-002b67aa92f3', 'p10', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f817004-e29a-11f1-904e-002b67aa92f3', 'p11', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f81700f-e29a-11f1-904e-002b67aa92f3', 'p12', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f81701d-e29a-11f1-904e-002b67aa92f3', 'p13', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f817028-e29a-11f1-904e-002b67aa92f3', 'p14', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f817035-e29a-11f1-904e-002b67aa92f3', 'p15', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f817042-e29a-11f1-904e-002b67aa92f3', 'p16', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f81704e-e29a-11f1-904e-002b67aa92f3', 'p17', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f81705a-e29a-11f1-904e-002b67aa92f3', 'p18', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f817066-e29a-11f1-904e-002b67aa92f3', 'p19', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f817071-e29a-11f1-904e-002b67aa92f3', 'p20', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f81707c-e29a-11f1-904e-002b67aa92f3', 'p21', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f817089-e29a-11f1-904e-002b67aa92f3', 'p22', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f817093-e29a-11f1-904e-002b67aa92f3', 'p23', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f81709f-e29a-11f1-904e-002b67aa92f3', 'p24', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f8170a9-e29a-11f1-904e-002b67aa92f3', 'p25', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f8170b7-e29a-11f1-904e-002b67aa92f3', 'p26', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f8170c1-e29a-11f1-904e-002b67aa92f3', 'p27', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f8170cc-e29a-11f1-904e-002b67aa92f3', 'p28', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f8170d6-e29a-11f1-904e-002b67aa92f3', 'p29', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f8170e1-e29a-11f1-904e-002b67aa92f3', 'p30', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f8170eb-e29a-11f1-904e-002b67aa92f3', 'p31', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f817106-e29a-11f1-904e-002b67aa92f3', 'p32', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f817111-e29a-11f1-904e-002b67aa92f3', 'p33', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f81711c-e29a-11f1-904e-002b67aa92f3', 'p34', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f817127-e29a-11f1-904e-002b67aa92f3', 'p35', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f817132-e29a-11f1-904e-002b67aa92f3', 'p36', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f81713c-e29a-11f1-904e-002b67aa92f3', 'p37', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f817147-e29a-11f1-904e-002b67aa92f3', 'p38', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f817151-e29a-11f1-904e-002b67aa92f3', 'p39', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f81715c-e29a-11f1-904e-002b67aa92f3', 'p40', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f817166-e29a-11f1-904e-002b67aa92f3', 'p41', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f817171-e29a-11f1-904e-002b67aa92f3', 'p42', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f81717c-e29a-11f1-904e-002b67aa92f3', 'p43', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f817186-e29a-11f1-904e-002b67aa92f3', 'p44', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f817191-e29a-11f1-904e-002b67aa92f3', 'p45', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f81719c-e29a-11f1-904e-002b67aa92f3', 'p46', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f8171a6-e29a-11f1-904e-002b67aa92f3', 'p47', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f8171b2-e29a-11f1-904e-002b67aa92f3', 'p48', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f8171bd-e29a-11f1-904e-002b67aa92f3', 'p49', 'EVA');
INSERT INTO `product_technologies` VALUES ('6f8171c7-e29a-11f1-904e-002b67aa92f3', 'p50', 'EVA');
INSERT INTO `product_technologies` VALUES ('aaac72ed-e038-11f1-a297-002b67aa92f3', 'p1111111-1111-1111-1111-111111111111', 'SoftFoam+');
INSERT INTO `product_technologies` VALUES ('aaac768d-e038-11f1-a297-002b67aa92f3', 'p1111111-1111-1111-1111-111111111111', 'IMEVA');
INSERT INTO `product_technologies` VALUES ('aaac7787-e038-11f1-a297-002b67aa92f3', 'p5555555-5555-5555-5555-555555555555', 'Nike Air');
INSERT INTO `product_technologies` VALUES ('aaac77e7-e038-11f1-a297-002b67aa92f3', 'p6666666-6666-6666-6666-666666666666', 'Cloudfoam');

-- ----------------------------
-- Table structure for product_views
-- ----------------------------
DROP TABLE IF EXISTS `product_views`;
CREATE TABLE `product_views`  (
  `UserID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ProductID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ViewedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`UserID`, `ProductID`) USING BTREE,
  INDEX `idx_views_user_time`(`UserID` ASC, `ViewedAt` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of product_views
-- ----------------------------
INSERT INTO `product_views` VALUES ('1a696152-e03d-11f1-a297-002b67aa92f3', 'p1111111-1111-1111-1111-111111111111', '2026-11-14 22:09:37');
INSERT INTO `product_views` VALUES ('1a696152-e03d-11f1-a297-002b67aa92f3', 'p01', '2026-11-18 17:08:14');

-- ----------------------------
-- Table structure for products
-- ----------------------------
DROP TABLE IF EXISTS `products`;
CREATE TABLE `products`  (
  `ProductID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ProductName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `SKU` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `Price` decimal(10, 2) NOT NULL,
  `Discount` int NULL DEFAULT NULL,
  `CategoryID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `BrandID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `Gender` int NULL DEFAULT NULL,
  `Season` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `SportType` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `UpperMaterial` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `Fastener` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `WaterProtection` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `Insulation` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `IsSale` tinyint(1) NULL DEFAULT 0,
  `IsBestPrice` tinyint(1) NULL DEFAULT 0,
  `IsNewCollection` tinyint(1) NULL DEFAULT 0,
  `IsComingSoon` tinyint(1) NULL DEFAULT 0,
  `IsExclusive` tinyint(1) NULL DEFAULT 0,
  `IsPremium` tinyint(1) NULL DEFAULT 0,
  `IsEco` tinyint(1) NULL DEFAULT 0,
  `ImageUrl` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `Description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `CreatedDate` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `Pronation` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'Тип пронации',
  `TrainingType` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'Тип тренировки',
  `ShoeWidth` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'Полнота',
  `SoleColor` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'Цвет подошвы',
  `IsBarefoot` tinyint(1) NULL DEFAULT 0 COMMENT 'Босоногая обувь',
  PRIMARY KEY (`ProductID`) USING BTREE,
  UNIQUE INDEX `SKU`(`SKU` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of products
-- ----------------------------
INSERT INTO `products` VALUES ('p01', 'Кроссовки мужские Nike Air Zoom Pegasus', 'SKU-P01', 11990.00, 10, 'c1111111-1111-1111-1111-111111111111', 'b7777777-7777-7777-7777-777777777777', 1, 'Лето', 'Бег', 'Сетка', 'Шнуровка', 'Отсутствует', 'Без утеплителя', 1, 1, 0, 0, 0, 0, 0, 'https://tse4.mm.bing.net/th/id/OIP.dNlcgsRUMglBAe3d5krDcgHaHa?r=0&rs=1&pid=ImgDetMain&o=7&rm=3', 'Легендарная амортизация для ежедневных пробежек.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p02', 'Кроссовки женские adidas Ultraboost Light', 'SKU-P02', 15990.00, 20, 'c1111111-1111-1111-1111-111111111111', 'b8888888-8888-8888-8888-888888888888', 2, 'Всесезон', 'Бег', 'Текстиль', 'Шнуровка', 'Отсутствует', 'Без утеплителя', 1, 1, 1, 0, 0, 0, 0, 'https://th.bing.com/th/id/OIP.wNL5NvN0PJ5V_GLgQR4lMAHaHa?r=0&o=7rm=3&rs=1&pid=ImgDetMain&o=7&rm=3', 'Самый легкий буст за всю историю adidas.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p03', 'Кеды Puma Smash v2', 'SKU-P03', 4990.00, 0, 'c1111111-1111-1111-1111-111111111111', 'b1111111-1111-1111-1111-111111111111', 3, 'Демисезон', 'Лайфстайл', 'Кожа', 'Шнуровка', 'Отсутствует', 'Без утеплителя', 0, 0, 0, 0, 0, 0, 0, 'https://th.bing.com/th/id/OIP.88HNbdzUqn7iVciI7ORLwQHaJQ?r=0&o=7rm=3&rs=1&pid=ImgDetMain&o=7&rm=3', 'Вечная классика в минималистичном дизайне.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p04', 'Ботинки Timberland Premium 6-Inch', 'SKU-P04', 18990.00, 15, 'c1111111-1111-1111-1111-111111111111', 'b9999999-9999-9999-9999-999999999999', 1, 'Зима', 'Туризм', 'Натуральная кожа', 'Шнуровка', 'Отсутствует', 'Без утеплителя', 1, 1, 0, 0, 0, 0, 0, 'https://th.bing.com/th/id/OIP.R-LvoT5Pr9H5cbXq2Ly_VwHaHY?r=0&o=7rm=3&rs=1&pid=ImgDetMain&o=7&rm=3', 'Водонепроницаемые ботинки, проверенные временем.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p05', 'Кроссовки детские Reebok Royal Classic', 'SKU-P05', 3490.00, 25, 'c1111111-1111-1111-1111-111111111111', 'baaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 4, 'Всесезон', 'Лайфстайл', 'Текстиль', 'Липучки', 'Отсутствует', 'Без утеплителя', 1, 0, 1, 0, 0, 0, 0, 'https://tse2.mm.bing.net/th/id/OIP.Ub1zGQEKIDVDLWzNJbd3WQHaHa?r=0&rs=1&pid=ImgDetMain&o=7&rm=3', 'Удобные кеды для активных детей.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p06', 'Кроссовки женские Salomon Speedcross 6', 'SKU-P06', 13990.00, 0, 'c1111111-1111-1111-1111-111111111111', 'b4444444-4444-4444-4444-444444444444', 2, 'Лето', 'Трейлраннинг', 'Сетка', 'Шнуровка Quicklace', 'Отсутствует', 'Без утеплителя', 0, 0, 1, 0, 0, 0, 0, 'https://tse1.mm.bing.net/th/id/OIP.UFVd7LYND-A7CCDehCaiwAHaHa?r=0&w=1500&h=1500&rs=1&pid=ImgDetMain&o=7&rm=3', 'Сцепление и защита для агрессивного бега по бездорожью.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p07', 'Сандалии мужские Merrell Sandspur', 'SKU-P07', 6490.00, 30, 'c1111111-1111-1111-1111-111111111111', 'b5555555-5555-5555-5555-555555555555', 1, 'Лето', 'Туризм', 'Кожа', 'Липучки', 'Отсутствует', 'Без утеплителя', 1, 0, 0, 0, 0, 0, 0, 'https://content2.rozetka.com.ua/goods/images/big/421085528.jpg', 'Надежные сандалии для походов и прогулок.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p08', 'Кроссовки унисекс Asics Gel-Kayano 30', 'SKU-P08', 17990.00, 10, 'c1111111-1111-1111-1111-111111111111', 'b6666666-6666-6666-6666-666666666666', 3, 'Всесезон', 'Бег', 'Сетка', 'Шнуровка', 'Отсутствует', 'Без утеплителя', 1, 1, 1, 0, 0, 0, 0, 'https://tse1.mm.bing.net/th/id/OIP.omNXsB6WcWUg76D-XBoE4gHaFj?r=0&rs=1&pid=ImgDetMain&o=7&rm=3', 'Максимальный комфорт и поддержка на длинных дистанциях.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p09', 'Кеды женские Converse Chuck Taylor', 'SKU-P09', 6990.00, 0, 'c1111111-1111-1111-1111-111111111111', 'b2222222-2222-2222-2222-222222222222', 2, 'Демисезон', 'Лайфстайл', 'Текстиль', 'Шнуровка', 'Отсутствует', 'Без утеплителя', 0, 0, 0, 0, 0, 0, 0, 'https://tse4.mm.bing.net/th/id/OIP.vpMSdY9FloAti27P3sYzQAHaHa?r=0&rs=1&pid=ImgDetMain&o=7&rm=3', 'Культовые кеды, которые подходят ко всему.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p10', 'Ботинки зимние детские Demix', 'SKU-P10', 4590.00, 20, 'c1111111-1111-1111-1111-111111111111', 'b5555555-5555-5555-5555-555555555555', 4, 'Зима', 'Лайфстайл', 'Искусственная кожа', 'Молния', 'Отсутствует', 'Без утеплителя', 1, 0, 0, 0, 0, 0, 0, 'https://tse4.mm.bing.net/th/id/OIP.XkGai6GsOdDz29NKcdWgMgHaJ4?r=0&rs=1&pid=ImgDetMain&o=7&rm=3', 'Теплые и непромокаемые ботинки для суровых зим.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p11', 'Кроссовки мужские Under Armour Charged', 'SKU-P11', 8990.00, 25, 'c1111111-1111-1111-1111-111111111111', 'b3333333-3333-3333-3333-333333333333', 1, 'Всесезон', 'Тренажерный зал', 'Текстиль', 'Шнуровка', 'Отсутствует', 'Без утеплителя', 1, 1, 0, 0, 0, 0, 0, 'https://tse4.mm.bing.net/th/id/OIP.7quPoDvXX8XE4YZddUETfwHaHa?r=0&rs=1&pid=ImgDetMain&o=7&rm=3', 'Отличная фиксация и амортизация для тренировок.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p12', 'Кроссовки женские New Balance 574', 'SKU-P12', 9990.00, 0, 'c1111111-1111-1111-1111-111111111111', 'b7777777-7777-7777-7777-777777777777', 2, 'Демисезон', 'Лайфстайл', 'Замша', 'Шнуровка', 'Отсутствует', 'Без утеплителя', 0, 0, 1, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=500&q=80', 'Ретро-стиль и непревзойденный комфорт на каждый день.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p13', 'Слипоны мужские Vans Classic', 'SKU-P13', 5490.00, 15, 'c1111111-1111-1111-1111-111111111111', 'b4444444-4444-4444-4444-444444444444', 1, 'Лето', 'Скейтбординг', 'Текстиль', 'Без застежки', 'Отсутствует', 'Без утеплителя', 1, 0, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=500&q=80', 'Классические слипоны для скейт-парка и улиц.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p14', 'Кроссовки детские adidas Runfalcon', 'SKU-P14', 3990.00, 0, 'c1111111-1111-1111-1111-111111111111', 'b8888888-8888-8888-8888-888888888888', 4, 'Всесезон', 'Бег', 'Текстиль', 'Шнуровка', 'Отсутствует', 'Без утеплителя', 0, 0, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=500&q=80', 'Универсальные беговые кроссовки для юных спортсменов.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p15', 'Кроссовки женские Fila Disruptor II', 'SKU-P15', 7490.00, 30, 'c1111111-1111-1111-1111-111111111111', 'b2222222-2222-2222-2222-222222222222', 2, 'Демисезон', 'Лайфстайл', 'Кожа', 'Шнуровка', 'Отсутствует', 'Без утеплителя', 1, 1, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=500&q=80', 'Массивная подошва и дерзкий дизайн в стиле 90-х.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p16', 'Куртка мужская The North Face 1996 Retro Nuptse', 'SKU-P16', 27990.00, 0, 'c2222222-2222-2222-2222-222222222222', 'b9999999-9999-9999-9999-999999999999', 1, 'Зима', 'Лайфстайл', 'Текстиль', 'Молния', 'Отсутствует', 'Без утеплителя', 0, 0, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=500&q=80', 'Культовый пуховик, который согреет в любой мороз.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p17', 'Худи женское Puma Essentials', 'SKU-P17', 3990.00, 20, 'c2222222-2222-2222-2222-222222222222', 'b1111111-1111-1111-1111-111111111111', 2, 'Демисезон', 'Лайфстайл', 'Текстиль', 'Без застежки', 'Отсутствует', 'Без утеплителя', 1, 0, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=500&q=80', 'Базовое худи из мягкого хлопка с логотипом бренда.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p18', 'Шорты мужские Nike Dri-FIT', 'SKU-P18', 2990.00, 15, 'c2222222-2222-2222-2222-222222222222', 'b7777777-7777-7777-7777-777777777777', 1, 'Лето', 'Бег', 'Текстиль', 'Без застежки', 'Отсутствует', 'Без утеплителя', 1, 0, 1, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=500&q=80', 'Легкие шорты, отводящие влагу во время тренировок.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p19', 'Джинсы женские Levi\'s 501 Original', 'SKU-P19', 8990.00, 0, 'c2222222-2222-2222-2222-222222222222', 'b4444444-4444-4444-4444-444444444444', 2, 'Всесезон', 'Лайфстайл', 'Текстиль', 'Пуговицы', 'Отсутствует', 'Без утеплителя', 0, 0, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=500&q=80', 'Легендарные прямые джинсы, которые всегда в моде.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p20', 'Футболка мужская adidas Badge of Sport', 'SKU-P20', 1990.00, 25, 'c2222222-2222-2222-2222-222222222222', 'b8888888-8888-8888-8888-888888888888', 1, 'Всесезон', 'Фитнес', 'Текстиль', 'Без застежки', 'Отсутствует', 'Без утеплителя', 1, 0, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=500&q=80', 'Спортивная футболка с логотипом adidas.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p21', 'Платье спортивное Reebok', 'SKU-P21', 4990.00, 10, 'c2222222-2222-2222-2222-222222222222', 'baaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 2, 'Лето', 'Теннис', 'Текстиль', 'Без застежки', 'Отсутствует', 'Без утеплителя', 1, 0, 1, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1556821840-3a63f95609a7?w=500&q=80', 'Удобное платье для тенниса и активного отдыха.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p22', 'Ветровка женская Outventure', 'SKU-P22', 5490.00, 30, 'c2222222-2222-2222-2222-222222222222', 'b4444444-4444-4444-4444-444444444444', 2, 'Демисезон', 'Туризм', 'Текстиль', 'Молния', 'Отсутствует', 'Без утеплителя', 1, 1, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1556821840-3a63f95609a7?w=500&q=80', 'Ветрозащитная куртка для походов и прогулок.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p23', 'Рубашка мужская Columbia Tamiami II', 'SKU-P23', 5990.00, 0, 'c2222222-2222-2222-2222-222222222222', 'b5555555-5555-5555-5555-555555555555', 1, 'Лето', 'Рыбалка', 'Текстиль', 'Пуговицы', 'Отсутствует', 'Без утеплителя', 0, 0, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1556821840-3a63f95609a7?w=500&q=80', 'Рубашка с защитой от солнца и вентиляцией.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p24', 'Толстовка детская Demix', 'SKU-P24', 2990.00, 15, 'c2222222-2222-2222-2222-222222222222', 'b5555555-5555-5555-5555-555555555555', 4, 'Демисезон', 'Школа', 'Текстиль', 'Молния', 'Отсутствует', 'Без утеплителя', 1, 0, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1556821840-3a63f95609a7?w=500&q=80', 'Яркая и теплая толстовка для активных детей.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p25', 'Леггинсы женские Nike Sculpt', 'SKU-P25', 4490.00, 20, 'c2222222-2222-2222-2222-222222222222', 'b7777777-7777-7777-7777-777777777777', 2, 'Всесезон', 'Йога', 'Текстиль', 'Без застежки', 'Отсутствует', 'Без утеплителя', 1, 0, 1, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1556821840-3a63f95609a7?w=500&q=80', 'Плотные леггинсы с эффектом пуш-ап.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p26', 'Куртка зимняя детская Kappa', 'SKU-P26', 7990.00, 25, 'c2222222-2222-2222-2222-222222222222', 'b3333333-3333-3333-3333-333333333333', 4, 'Зима', 'Лайфстайл', 'Текстиль', 'Молния', 'Отсутствует', 'Без утеплителя', 1, 1, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1578587018452-892bacefd3f2?w=500&q=80', 'Теплая куртка с капюшоном для зимних игр.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p27', 'Свитшот женский FILA', 'SKU-P27', 3990.00, 0, 'c2222222-2222-2222-2222-222222222222', 'b2222222-2222-2222-2222-222222222222', 2, 'Демисезон', 'Лайфстайл', 'Текстиль', 'Без застежки', 'Отсутствует', 'Без утеплителя', 0, 0, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1578587018452-892bacefd3f2?w=500&q=80', 'Уютный свитшот с логотипом FILA.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p28', 'Брюки карго мужские The North Face', 'SKU-P28', 6990.00, 10, 'c2222222-2222-2222-2222-222222222222', 'b9999999-9999-9999-9999-999999999999', 1, 'Всесезон', 'Туризм', 'Текстиль', 'Пуговицы', 'Отсутствует', 'Без утеплителя', 1, 0, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1578587018452-892bacefd3f2?w=500&q=80', 'Прочные брюки с множеством карманов.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p29', 'Спортивный костюм детский adidas', 'SKU-P29', 5990.00, 20, 'c2222222-2222-2222-2222-222222222222', 'b8888888-8888-8888-8888-888888888888', 4, 'Всесезон', 'Фитнес', 'Текстиль', 'Молния', 'Отсутствует', 'Без утеплителя', 1, 0, 1, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1578587018452-892bacefd3f2?w=500&q=80', 'Классический костюм в стиле adidas.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p30', 'Джемпер женский Reebok', 'SKU-P30', 3490.00, 0, 'c2222222-2222-2222-2222-222222222222', 'baaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 2, 'Зима', 'Лайфстайл', 'Текстиль', 'Без застежки', 'Отсутствует', 'Без утеплителя', 0, 0, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1578587018452-892bacefd3f2?w=500&q=80', 'Теплый джемпер из флиса.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p31', 'Рюкзак городской Nike Heritage', 'SKU-P31', 2990.00, 15, 'c3333333-3333-3333-3333-333333333333', 'b7777777-7777-7777-7777-777777777777', 3, 'Всесезон', 'Лайфстайл', 'Полиэстер', 'Молния', 'Отсутствует', 'Без утеплителя', 1, 0, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500&q=80', 'Вместительный рюкзак для школы и тренировок.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p32', 'Бутылка для воды Outventure 750 мл', 'SKU-P32', 499.00, 20, 'c3333333-3333-3333-3333-333333333333', 'b4444444-4444-4444-4444-444444444444', 3, 'Всесезон', 'Туризм', 'Пластик', 'Шнурки', 'Отсутствует', 'Без утеплителя', 1, 0, 1, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500&q=80', 'Удобная спортивная бутылка без BPA.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p33', 'Кепка бейсболка adidas', 'SKU-P33', 1290.00, 10, 'c3333333-3333-3333-3333-333333333333', 'b8888888-8888-8888-8888-888888888888', 1, 'Лето', 'Лайфстайл', 'Хлопок', 'Липучка', 'Отсутствует', 'Без утеплителя', 1, 0, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500&q=80', 'Классическая бейсболка с логотипом.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p34', 'Перчатки для фитнеса Demix', 'SKU-P34', 899.00, 0, 'c3333333-3333-3333-3333-333333333333', 'b5555555-5555-5555-5555-555555555555', 3, 'Всесезон', 'Фитнес', 'Синтетика', 'Липучка', 'Отсутствует', 'Без утеплителя', 0, 0, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500&q=80', 'Защита рук при работе с тяжестями.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p35', 'Сумка спортивная Puma Phase', 'SKU-P35', 2490.00, 20, 'c3333333-3333-3333-3333-333333333333', 'b1111111-1111-1111-1111-111111111111', 3, 'Всесезон', 'Фитнес', 'Полиэстер', 'Молния', 'Отсутствует', 'Без утеплителя', 1, 0, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500&q=80', 'Сумка для тренировок и поездок.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p36', 'Шапка вязаная The North Face', 'SKU-P36', 1990.00, 15, 'c3333333-3333-3333-3333-333333333333', 'b9999999-9999-9999-9999-999999999999', 3, 'Зима', 'Лайфстайл', 'Акрил', 'Шнурки', 'Отсутствует', 'Без утеплителя', 1, 0, 1, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1588850561407-ed78c282e89b?w=500&q=80', 'Теплая шапка с помпоном.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p37', 'Очки солнцезащитные Nike', 'SKU-P37', 3490.00, 0, 'c3333333-3333-3333-3333-333333333333', 'b7777777-7777-7777-7777-777777777777', 3, 'Лето', 'Бег', 'Пластик', 'Шнурки', 'Отсутствует', 'Без утеплителя', 0, 0, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1588850561407-ed78c282e89b?w=500&q=80', 'Спортивные очки с защитой от УФ.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p38', 'Носки спортивные 3 пары', 'SKU-P38', 599.00, 30, 'c3333333-3333-3333-3333-333333333333', 'b8888888-8888-8888-8888-888888888888', 3, 'Всесезон', 'Фитнес', 'Хлопок', 'Шнурки', 'Отсутствует', 'Без утеплителя', 1, 0, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1588850561407-ed78c282e89b?w=500&q=80', 'Комфортные носки для ежедневного ношения.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p39', 'Браслет фитнес-трекер Xiaomi', 'SKU-P39', 2990.00, 10, 'c3333333-3333-3333-3333-333333333333', 'b6666666-6666-6666-6666-666666666666', 3, 'Всесезон', 'Фитнес', 'Силикон', 'Шнурки', 'Отсутствует', 'Без утеплителя', 1, 0, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1588850561407-ed78c282e89b?w=500&q=80', 'Отслеживание активности и сна.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p40', 'Ремень для брюк мужской', 'SKU-P40', 1290.00, 0, 'c3333333-3333-3333-3333-333333333333', 'b4444444-4444-4444-4444-444444444444', 1, 'Всесезон', 'Лайфстайл', 'Кожа', 'Пряжка', 'Отсутствует', 'Без утеплителя', 0, 0, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1588850561407-ed78c282e89b?w=500&q=80', 'Классический кожаный ремень.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p41', 'Зонт автоматический', 'SKU-P41', 1490.00, 20, 'c3333333-3333-3333-3333-333333333333', 'b5555555-5555-5555-5555-555555555555', 3, 'Всесезон', 'Лайфстайл', 'Нейлон', 'Кнопка', 'Отсутствует', 'Без утеплителя', 1, 0, 1, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=500&q=80', 'Надежный зонт для любой погоды.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p42', 'Поясная сумка (бананка) Puma', 'SKU-P42', 1890.00, 15, 'c3333333-3333-3333-3333-333333333333', 'b1111111-1111-1111-1111-111111111111', 3, 'Всесезон', 'Лайфстайл', 'Полиэстер', 'Молния', 'Отсутствует', 'Без утеплителя', 1, 0, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=500&q=80', 'Стильная сумка для документов и телефона.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p43', 'Гантели разборные 10 кг', 'SKU-P43', 3990.00, 0, 'c4444444-4444-4444-4444-444444444444', 'b5555555-5555-5555-5555-555555555555', 3, 'Всесезон', 'Тренажерный зал', 'Металл', 'Шнурки', 'Отсутствует', 'Без утеплителя', 0, 0, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?w=500&q=80', 'Набор для домашних тренировок.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p44', 'Коврик для йоги Outventure', 'SKU-P44', 1990.00, 10, 'c4444444-4444-4444-4444-444444444444', 'b4444444-4444-4444-4444-444444444444', 3, 'Всесезон', 'Йога', 'Резина', 'Шнурки', 'Отсутствует', 'Без утеплителя', 1, 0, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?w=500&q=80', 'Нескользящий коврик для комфортных занятий.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p45', 'Скакалка скоростная', 'SKU-P45', 690.00, 20, 'c4444444-4444-4444-4444-444444444444', 'b7777777-7777-7777-7777-777777777777', 3, 'Всесезон', 'Фитнес', 'Пластик', 'Шнурки', 'Отсутствует', 'Без утеплителя', 1, 0, 1, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?w=500&q=80', 'Скакалка для кардио и разминки.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p46', 'Эспандер кистевой', 'SKU-P46', 390.00, 0, 'c4444444-4444-4444-4444-444444444444', 'b5555555-5555-5555-5555-555555555555', 3, 'Всесезон', 'Фитнес', 'Резина', 'Шнурки', 'Отсутствует', 'Без утеплителя', 0, 0, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?w=500&q=80', 'Укрепляет мышцы рук и запястий.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p47', 'Бинт эластичный спортивный', 'SKU-P47', 290.00, 10, 'c4444444-4444-4444-4444-444444444444', 'b4444444-4444-4444-4444-444444444444', 3, 'Всесезон', 'Травматология', 'Текстиль', 'Шнурки', 'Отсутствует', 'Без утеплителя', 1, 0, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?w=500&q=80', 'Для фиксации суставов при тренировках.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p48', 'Массажный ролл Demix', 'SKU-P48', 1590.00, 20, 'c4444444-4444-4444-4444-444444444444', 'b5555555-5555-5555-5555-555555555555', 3, 'Всесезон', 'Восстановление', 'Пенополиуретан', 'Шнурки', 'Отсутствует', 'Без утеплителя', 1, 0, 1, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?w=500&q=80', 'Для миофасциального массажа после тренировок.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p49', 'Фитнес-резинка (набор)', 'SKU-P49', 890.00, 15, 'c4444444-4444-4444-4444-444444444444', 'b7777777-7777-7777-7777-777777777777', 3, 'Всесезон', 'Фитнес', 'Латекс', 'Шнурки', 'Отсутствует', 'Без утеплителя', 1, 0, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?w=500&q=80', 'Набор из 3 резинок разной жесткости.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);
INSERT INTO `products` VALUES ('p50', 'Подушка для шеи (дорожная)', 'SKU-P50', 790.00, 0, 'c3333333-3333-3333-3333-333333333333', 'b4444444-4444-4444-4444-444444444444', 3, 'Всесезон', 'Туризм', 'Пена с эффектом памяти', 'Шнурки', 'Отсутствует', 'Без утеплителя', 0, 0, 0, 0, 0, 0, 0, 'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=500&q=80', 'Для комфортного сна в путешествиях.', '2026-11-15 11:28:16', 'Нейтральная', 'Бег по асфальту', 'Стандартная', 'Белый', 0);

-- ----------------------------
-- Table structure for profile_menu_items
-- ----------------------------
DROP TABLE IF EXISTS `profile_menu_items`;
CREATE TABLE `profile_menu_items`  (
  `MenuID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'tên icon Ionicons',
  `BadgeText` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `IsNew` tinyint(1) NOT NULL DEFAULT 0,
  `SortOrder` int NOT NULL DEFAULT 0,
  `IsActive` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`MenuID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of profile_menu_items
-- ----------------------------
INSERT INTO `profile_menu_items` VALUES ('912fa760-e1c4-11f1-904e-002b67aa92f3', 'Мои заказы', 'bag-handle-outline', NULL, 0, 1, 1);
INSERT INTO `profile_menu_items` VALUES ('912fad8a-e1c4-11f1-904e-002b67aa92f3', 'Мои возвраты', 'return-down-back-outline', NULL, 0, 2, 1);
INSERT INTO `profile_menu_items` VALUES ('912faf15-e1c4-11f1-904e-002b67aa92f3', 'Мои разряды', 'ribbon-outline', NULL, 0, 3, 1);
INSERT INTO `profile_menu_items` VALUES ('912faf86-e1c4-11f1-904e-002b67aa92f3', 'Промокоды и акции', 'ticket-outline', NULL, 0, 4, 1);
INSERT INTO `profile_menu_items` VALUES ('912fafd5-e1c4-11f1-904e-002b67aa92f3', 'Мои скидки', 'pricetag-outline', '1', 0, 5, 1);
INSERT INTO `profile_menu_items` VALUES ('912fb026-e1c4-11f1-904e-002b67aa92f3', 'Семейный счёт', 'people-outline', NULL, 1, 6, 1);
INSERT INTO `profile_menu_items` VALUES ('912fb09b-e1c4-11f1-904e-002b67aa92f3', 'Витрина предложений', 'storefront-outline', NULL, 1, 7, 1);
INSERT INTO `profile_menu_items` VALUES ('912fb0e6-e1c4-11f1-904e-002b67aa92f3', 'Список сравнения', 'git-compare-outline', NULL, 0, 8, 1);
INSERT INTO `profile_menu_items` VALUES ('912fb12d-e1c4-11f1-904e-002b67aa92f3', 'Избранное', 'heart-outline', NULL, 0, 9, 1);
INSERT INTO `profile_menu_items` VALUES ('912fb172-e1c4-11f1-904e-002b67aa92f3', 'Мои магазины', 'storefront-outline', NULL, 0, 10, 1);
INSERT INTO `profile_menu_items` VALUES ('912fb1b8-e1c4-11f1-904e-002b67aa92f3', 'Адреса доставки', 'location-outline', NULL, 0, 11, 1);
INSERT INTO `profile_menu_items` VALUES ('912fb1fe-e1c4-11f1-904e-002b67aa92f3', 'История просмотров', 'time-outline', NULL, 0, 12, 1);
INSERT INTO `profile_menu_items` VALUES ('912fb28d-e1c4-11f1-904e-002b67aa92f3', 'Управление подписками', 'settings-outline', NULL, 0, 13, 1);
INSERT INTO `profile_menu_items` VALUES ('912fb2dc-e1c4-11f1-904e-002b67aa92f3', 'Пригласи друга', 'person-add-outline', NULL, 1, 14, 1);

-- ----------------------------
-- Table structure for system_key
-- ----------------------------
DROP TABLE IF EXISTS `system_key`;
CREATE TABLE `system_key`  (
  `ID` int NOT NULL AUTO_INCREMENT,
  `ParentID` int NOT NULL DEFAULT 0 COMMENT '0 là cấp cha cao nhất',
  `CodeKey` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `CodeValue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `Description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `SortOrder` int NOT NULL DEFAULT 0,
  `IsDelete` tinyint(1) NOT NULL DEFAULT 0,
  `DossierCatID` int NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 220 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of system_key
-- ----------------------------
INSERT INTO `system_key` VALUES (1, 0, 'ORDER_STATUS', '0', 'Статус заказа', 0, 0, NULL);
INSERT INTO `system_key` VALUES (2, 1, 'ORDER_STATUS_1', '1', 'Создан', 1, 0, NULL);
INSERT INTO `system_key` VALUES (3, 1, 'ORDER_STATUS_2', '2', 'В пути', 2, 0, NULL);
INSERT INTO `system_key` VALUES (4, 1, 'ORDER_STATUS_3', '3', 'Выполнен', 3, 0, NULL);
INSERT INTO `system_key` VALUES (5, 1, 'ORDER_STATUS_4', '4', 'Отменён', 4, 0, NULL);
INSERT INTO `system_key` VALUES (10, 0, 'PAYMENT_TYPE', '0', 'Способ оплаты', 0, 0, NULL);
INSERT INTO `system_key` VALUES (11, 10, 'PAYMENT_TYPE_SBP', 'СБП', 'СБП', 1, 0, NULL);
INSERT INTO `system_key` VALUES (12, 10, 'PAYMENT_TYPE_SBERPAY', 'SberPay', 'SberPay', 2, 0, NULL);
INSERT INTO `system_key` VALUES (13, 10, 'PAYMENT_TYPE_CARD', 'Картой', 'Картой', 3, 0, NULL);
INSERT INTO `system_key` VALUES (14, 10, 'PAYMENT_TYPE_CASH', 'При получении', 'При получении', 4, 0, NULL);
INSERT INTO `system_key` VALUES (20, 0, 'DELIVERY_TYPE', '0', 'Способ получения', 0, 0, NULL);
INSERT INTO `system_key` VALUES (21, 20, 'DELIVERY_TYPE_PICKUP', 'pickup', 'Самовывоз', 1, 0, NULL);
INSERT INTO `system_key` VALUES (22, 20, 'DELIVERY_TYPE_DELIVERY', 'delivery', 'Доставка', 2, 0, NULL);
INSERT INTO `system_key` VALUES (30, 0, 'POINT_TYPE', '0', 'Тип пункта выдачи', 0, 0, NULL);
INSERT INTO `system_key` VALUES (31, 30, 'POINT_TYPE_STORE', 'store', 'Магазин', 1, 0, NULL);
INSERT INTO `system_key` VALUES (32, 30, 'POINT_TYPE_PARTNER', 'partner', 'Партнер', 2, 0, NULL);
INSERT INTO `system_key` VALUES (33, 30, 'POINT_TYPE_LOCKER', 'locker', 'Постамат', 3, 0, NULL);
INSERT INTO `system_key` VALUES (40, 0, 'SEX_TYPE', '0', 'Пол', 0, 0, NULL);
INSERT INTO `system_key` VALUES (41, 40, 'SEX_TYPE_MALE', '1', 'Мужской', 1, 0, NULL);
INSERT INTO `system_key` VALUES (42, 40, 'SEX_TYPE_FEMALE', '0', 'Женский', 2, 0, NULL);
INSERT INTO `system_key` VALUES (50, 0, 'MEMBERSHIP_RANK', '0', 'Уровень участия', 0, 0, NULL);
INSERT INTO `system_key` VALUES (51, 50, 'MEMBERSHIP_RANK_NORMAL', '1', 'Стандартный', 1, 0, NULL);
INSERT INTO `system_key` VALUES (52, 50, 'MEMBERSHIP_RANK_GOLD', '2', 'Золотой', 2, 0, NULL);
INSERT INTO `system_key` VALUES (53, 50, 'MEMBERSHIP_RANK_VIP', '3', 'VIP', 3, 0, NULL);
INSERT INTO `system_key` VALUES (60, 0, 'BANNER_TYPE', '0', 'Тип баннера', 0, 0, NULL);
INSERT INTO `system_key` VALUES (61, 60, 'BANNER_TYPE_MAIN', '1', 'Главный', 1, 0, NULL);
INSERT INTO `system_key` VALUES (62, 60, 'BANNER_TYPE_DISCOUNT', '2', 'Скидочный', 2, 0, NULL);
INSERT INTO `system_key` VALUES (63, 60, 'BANNER_TYPE_SINGLE', '3', 'Одиночный', 3, 0, NULL);
INSERT INTO `system_key` VALUES (70, 0, 'SECTION_TYPE', '0', 'Тип секции', 0, 0, NULL);
INSERT INTO `system_key` VALUES (71, 70, 'SECTION_TYPE_SERVICE', 'service', 'Сервис', 1, 0, NULL);
INSERT INTO `system_key` VALUES (72, 70, 'SECTION_TYPE_GENDER', 'gender', 'Пол', 2, 0, NULL);
INSERT INTO `system_key` VALUES (73, 70, 'SECTION_TYPE_CATEGORY', 'category', 'Категория', 3, 0, NULL);
INSERT INTO `system_key` VALUES (74, 70, 'SECTION_TYPE_SPORT', 'sport', 'Вид спорта', 4, 0, NULL);
INSERT INTO `system_key` VALUES (80, 0, 'FILE_TYPE', '0', 'Тип файла', 0, 0, NULL);
INSERT INTO `system_key` VALUES (81, 80, 'FILE_TYPE_PNG', '.png', 'PNG', 1, 0, NULL);
INSERT INTO `system_key` VALUES (82, 80, 'FILE_TYPE_JPG', '.jpg', 'JPG', 2, 0, NULL);
INSERT INTO `system_key` VALUES (83, 80, 'FILE_TYPE_SVG', '.svg', 'SVG', 3, 0, NULL);
INSERT INTO `system_key` VALUES (90, 0, 'SORT_TYPE', '0', 'Сортировка', 0, 0, NULL);
INSERT INTO `system_key` VALUES (100, 0, 'QUICK_FILTER', '0', 'Быстрые фильтры', 0, 0, NULL);
INSERT INTO `system_key` VALUES (110, 0, 'MATERIAL', '0', 'Материал верха', 0, 0, NULL);
INSERT INTO `system_key` VALUES (120, 0, 'FASTENER', '0', 'Застежка', 0, 0, NULL);
INSERT INTO `system_key` VALUES (130, 0, 'PRONATION', '0', 'Тип пронации', 0, 0, NULL);
INSERT INTO `system_key` VALUES (140, 0, 'TRAINING', '0', 'Тип тренировки', 0, 0, NULL);
INSERT INTO `system_key` VALUES (144, 90, 'SORT_NEWEST', 'newest', 'По новизне', 1, 0, NULL);
INSERT INTO `system_key` VALUES (145, 90, 'SORT_PRICE_ASC', 'price_asc', 'Сначала дешевле', 2, 0, NULL);
INSERT INTO `system_key` VALUES (146, 90, 'SORT_PRICE_DESC', 'price_desc', 'Сначала дороже', 3, 0, NULL);
INSERT INTO `system_key` VALUES (147, 90, 'SORT_DISCOUNT', 'discount_desc', 'По размеру скидки', 4, 0, NULL);
INSERT INTO `system_key` VALUES (148, 90, 'SORT_NAME_ASC', 'name_asc', 'По названию (А-Я)', 5, 0, NULL);
INSERT INTO `system_key` VALUES (149, 100, 'QUICK_SALE', 'ONLY_SALE', 'Со скидкой', 1, 0, NULL);
INSERT INTO `system_key` VALUES (150, 100, 'QUICK_NEW', 'IS_NEW', 'Новинки', 2, 0, NULL);
INSERT INTO `system_key` VALUES (151, 100, 'QUICK_PRICE_5000', 'FILTER_PRICE', 'До 5 000 ₽', 3, 0, NULL);
INSERT INTO `system_key` VALUES (152, 100, 'QUICK_BEST_PRICE', 'BEST_PRICE', 'Лучшая цена', 4, 0, NULL);
INSERT INTO `system_key` VALUES (153, 300, 'sizes', '150', 'Размер', 1, 0, NULL);
INSERT INTO `system_key` VALUES (154, 300, 'sportType', '160', 'Вид спорта', 2, 0, NULL);
INSERT INTO `system_key` VALUES (155, 300, 'season', '170', 'Сезон', 3, 0, NULL);
INSERT INTO `system_key` VALUES (156, 300, 'fastener', '120', 'Застежка', 4, 0, NULL);
INSERT INTO `system_key` VALUES (157, 300, 'material', '110', 'Материал верха', 5, 0, NULL);
INSERT INTO `system_key` VALUES (158, 300, 'pronation', '130', 'Пронация', 6, 0, NULL);
INSERT INTO `system_key` VALUES (159, 300, 'training', '140', 'Тип тренировки', 7, 0, NULL);
INSERT INTO `system_key` VALUES (160, 300, 'waterProtection', '180', 'Защита от влаги', 8, 0, NULL);
INSERT INTO `system_key` VALUES (161, 300, 'insulation', '190', 'Утеплитель', 9, 0, NULL);
INSERT INTO `system_key` VALUES (162, 300, 'shoeWidth', '200', 'Полнота', 10, 0, NULL);
INSERT INTO `system_key` VALUES (163, 300, 'soleColor', '210', 'Цвет подошвы', 11, 0, NULL);
INSERT INTO `system_key` VALUES (164, 300, 'technologies', '220', 'Технологии', 12, 0, NULL);
INSERT INTO `system_key` VALUES (165, 310, 'FLAG_SALE', 'onlySale', 'Товары со скидкой', 1, 0, NULL);
INSERT INTO `system_key` VALUES (166, 310, 'FLAG_BEST_PRICE', 'isBestPrice', 'Лучшая цена', 2, 0, NULL);
INSERT INTO `system_key` VALUES (167, 310, 'FLAG_NEW', 'isNew', 'Новинка', 3, 0, NULL);
INSERT INTO `system_key` VALUES (168, 310, 'FLAG_COMING_SOON', 'isComingSoon', 'Скоро в продаже', 4, 0, NULL);
INSERT INTO `system_key` VALUES (169, 310, 'FLAG_EXCLUSIVE', 'isExclusive', 'Эксклюзив', 5, 0, NULL);
INSERT INTO `system_key` VALUES (170, 310, 'FLAG_PREMIUM', 'isPremium', 'Премиум', 6, 0, NULL);
INSERT INTO `system_key` VALUES (171, 310, 'FLAG_ECO', 'isEco', 'Эко-товары', 7, 0, NULL);
INSERT INTO `system_key` VALUES (172, 310, 'FLAG_BAREFOOT', 'isBarefoot', 'Босоногая обувь', 8, 0, NULL);
INSERT INTO `system_key` VALUES (173, 320, 'GENDER_MEN', '1', 'Мужчинам', 1, 0, NULL);
INSERT INTO `system_key` VALUES (174, 320, 'GENDER_WOMEN', '2', 'Женщинам', 2, 0, NULL);
INSERT INTO `system_key` VALUES (175, 320, 'GENDER_UNISEX', '3', 'Унисекс', 3, 0, NULL);
INSERT INTO `system_key` VALUES (176, 110, 'MAT_TEXTILE', 'Текстиль', 'Текстиль', 1, 0, NULL);
INSERT INTO `system_key` VALUES (177, 110, 'MAT_LEATHER', 'Натуральная кожа', 'Натуральная кожа', 2, 0, NULL);
INSERT INTO `system_key` VALUES (178, 110, 'MAT_SYNTHETIC', 'Синтетика', 'Синтетика', 3, 0, NULL);
INSERT INTO `system_key` VALUES (179, 110, 'MAT_MESH', 'Сетка', 'Сетка', 4, 0, NULL);
INSERT INTO `system_key` VALUES (180, 120, 'FAST_LACES', 'Шнурки', 'Шнурки', 1, 0, NULL);
INSERT INTO `system_key` VALUES (181, 120, 'FAST_VELCRO', 'Липучка', 'Липучка', 2, 0, NULL);
INSERT INTO `system_key` VALUES (182, 120, 'FAST_NONE', 'Без застежки', 'Без застежки', 3, 0, NULL);
INSERT INTO `system_key` VALUES (183, 120, 'FAST_ZIPPER', 'Молния', 'Молния', 4, 0, NULL);
INSERT INTO `system_key` VALUES (184, 130, 'PRON_NEUTRAL', 'Нейтральная', 'Нейтральная', 1, 0, NULL);
INSERT INTO `system_key` VALUES (185, 130, 'PRON_HYPER', 'Гиперпронация', 'Гиперпронация', 2, 0, NULL);
INSERT INTO `system_key` VALUES (186, 130, 'PRON_HYPO', 'Гипопронация', 'Гипопронация', 3, 0, NULL);
INSERT INTO `system_key` VALUES (187, 140, 'TRN_ROAD', 'Бег по асфальту', 'Бег по асфальту', 1, 0, NULL);
INSERT INTO `system_key` VALUES (188, 140, 'TRN_TRAIL', 'Бег по бездорожью', 'Бег по бездорожью', 2, 0, NULL);
INSERT INTO `system_key` VALUES (189, 140, 'TRN_GYM', 'Тренажерный зал', 'Тренажерный зал', 3, 0, NULL);
INSERT INTO `system_key` VALUES (190, 150, 'SIZE_38', '38', '38', 1, 0, NULL);
INSERT INTO `system_key` VALUES (191, 150, 'SIZE_39', '39', '39', 2, 0, NULL);
INSERT INTO `system_key` VALUES (192, 150, 'SIZE_40', '40', '40', 3, 0, NULL);
INSERT INTO `system_key` VALUES (193, 150, 'SIZE_41', '41', '41', 4, 0, NULL);
INSERT INTO `system_key` VALUES (194, 150, 'SIZE_42', '42', '42', 5, 0, NULL);
INSERT INTO `system_key` VALUES (195, 150, 'SIZE_43', '43', '43', 6, 0, NULL);
INSERT INTO `system_key` VALUES (196, 150, 'SIZE_44', '44', '44', 7, 0, NULL);
INSERT INTO `system_key` VALUES (197, 160, 'SPORT_RUN', 'Бег', 'Бег', 1, 0, NULL);
INSERT INTO `system_key` VALUES (198, 160, 'SPORT_FITNESS', 'Фитнес', 'Фитнес', 2, 0, NULL);
INSERT INTO `system_key` VALUES (199, 160, 'SPORT_FOOTBALL', 'Футбол', 'Футбол', 3, 0, NULL);
INSERT INTO `system_key` VALUES (200, 160, 'SPORT_OUTDOOR', 'Туризм', 'Туризм', 4, 0, NULL);
INSERT INTO `system_key` VALUES (201, 160, 'SPORT_CASUAL', 'Спортстиль', 'Спортстиль', 5, 0, NULL);
INSERT INTO `system_key` VALUES (202, 170, 'SEASON_SUMMER', 'Лето', 'Лето', 1, 0, NULL);
INSERT INTO `system_key` VALUES (203, 170, 'SEASON_DEMI', 'Демисезон', 'Демисезон', 2, 0, NULL);
INSERT INTO `system_key` VALUES (204, 170, 'SEASON_WINTER', 'Зима', 'Зима', 3, 0, NULL);
INSERT INTO `system_key` VALUES (205, 170, 'SEASON_ALL', 'Всесезонный', 'Всесезонный', 4, 0, NULL);
INSERT INTO `system_key` VALUES (206, 180, 'WP_MEMBRANE', 'Мембрана', 'Мембрана', 1, 0, NULL);
INSERT INTO `system_key` VALUES (207, 180, 'WP_REPEL', 'Водоотталкивающая пропитка', 'Водоотталкивающая пропитка', 2, 0, NULL);
INSERT INTO `system_key` VALUES (208, 180, 'WP_NONE', 'Отсутствует', 'Отсутствует', 3, 0, NULL);
INSERT INTO `system_key` VALUES (209, 190, 'INS_NONE', 'Без утеплителя', 'Без утеплителя', 1, 0, NULL);
INSERT INTO `system_key` VALUES (210, 190, 'INS_FLEECE', 'Флис', 'Флис', 2, 0, NULL);
INSERT INTO `system_key` VALUES (211, 190, 'INS_SYNTH', 'Синтепон', 'Синтепон', 3, 0, NULL);
INSERT INTO `system_key` VALUES (212, 200, 'WIDTH_STD', 'Стандартная', 'Стандартная', 1, 0, NULL);
INSERT INTO `system_key` VALUES (213, 200, 'WIDTH_WIDE', 'Широкая', 'Широкая', 2, 0, NULL);
INSERT INTO `system_key` VALUES (214, 210, 'SOLE_WHITE', 'Белый', 'Белый', 1, 0, NULL);
INSERT INTO `system_key` VALUES (215, 210, 'SOLE_BLACK', 'Черный', 'Черный', 2, 0, NULL);
INSERT INTO `system_key` VALUES (216, 210, 'SOLE_GUM', 'Бежевый', 'Бежевый', 3, 0, NULL);
INSERT INTO `system_key` VALUES (217, 220, 'TECH_GORETEX', 'GORE-TEX', 'GORE-TEX', 1, 0, NULL);
INSERT INTO `system_key` VALUES (218, 220, 'TECH_EVA', 'EVA', 'EVA', 2, 0, NULL);
INSERT INTO `system_key` VALUES (219, 220, 'TECH_ORTHO', 'OrthoLite', 'OrthoLite', 3, 0, NULL);

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `UserID` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `FullName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `UserName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `Password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Phone` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `BonusPoints` int NULL DEFAULT 0,
  `Address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `Sex` bit(1) NULL DEFAULT NULL COMMENT '0. Woman 1.Man',
  `UpdateDate` datetime NULL DEFAULT NULL,
  `CreatedDate` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `MembershipRank` tinyint NULL DEFAULT 1 COMMENT '1. normal 2. gold 3. Vip',
  PRIMARY KEY (`UserID`) USING BTREE,
  UNIQUE INDEX `Email`(`Email` ASC) USING BTREE,
  UNIQUE INDEX `Phone`(`Phone` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES ('1a696152-e03d-11f1-a297-002b67aa92f3', 'Linh Pham Updated', NULL, '$2b$10$kOyXiPsdENhlmFIhZHcZcO.gYvf7gSsrZ9CkVPT8ZmKBTAQ88IblG', 'test@sportmaster.com', '0999999999', 0, NULL, b'1', '2026-11-18 17:08:12', '2026-11-14 22:07:26', 1);
INSERT INTO `users` VALUES ('u1111111-1111-1111-1111-111111111111', 'ЛИНЬ', 'linhpham', '$2b$10$X8f.V.P4sT.k7z3g5y5yO.5p5z5y5y5y5y5y5y5y5y5y5y5y5y5y5', 'lpham342002@gmail.com', '+79099089012', 0, 'Томск, Буяновский переулок, 3А', b'0', NULL, '2026-11-14 21:35:41', 2);

-- ----------------------------
-- Procedure structure for usp_banners_GetByType
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_banners_GetByType`;
delimiter ;;
CREATE PROCEDURE `usp_banners_GetByType`(IN p_Type int)
BEGIN
  SELECT *
  FROM banners
  WHERE IsActive = 1
    AND (p_Type IS NULL OR `Type` = p_Type)   -- 1 = main, 2 = discount, 3 = single
  ORDER BY DisplayOrder, BannerID;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_banners_GetSingle
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_banners_GetSingle`;
delimiter ;;
CREATE PROCEDURE `usp_banners_GetSingle`()
BEGIN
  SELECT BannerID, Title, ImageUrl, LinkUrl
  FROM banners
  WHERE IsActive = 1 AND `Type` = 3
  ORDER BY DisplayOrder, BannerID
  LIMIT 1;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_brand_GetAll
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_brand_GetAll`;
delimiter ;;
CREATE PROCEDURE `usp_brand_GetAll`()
BEGIN
	SELECT* FROM brands ORDER BY Name;

END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_cartItems_Add
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_cartItems_Add`;
delimiter ;;
CREATE PROCEDURE `usp_cartItems_Add`(IN p_UserID    varchar(36),
  IN p_ProductID varchar(36),
  IN p_SizeID    varchar(36),
  IN p_ColorID   varchar(36),   -- NULL nếu sản phẩm không có màu
  IN p_Quantity  int)
BEGIN
  DECLARE v_Qty        INT;
  DECLARE v_Cnt        INT DEFAULT 0;
  DECLARE v_Stock      INT DEFAULT 0;
  DECLARE v_ExistingID varchar(36);
  DECLARE v_ExistingQty INT DEFAULT 0;
 
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;
 
  SET v_Qty = IFNULL(p_Quantity, 1);
  IF v_Qty <= 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'INVALID_QUANTITY';
  END IF;
 
  START TRANSACTION;
 
  -- Khóa dòng size để kiểm tra tồn kho an toàn
  SELECT COUNT(*), IFNULL(MAX(StockQuantity), 0) INTO v_Cnt, v_Stock
  FROM product_sizes
  WHERE ID = p_SizeID AND ProductID = p_ProductID
  FOR UPDATE;
 
  IF v_Cnt = 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'SIZE_NOT_FOUND';
  END IF;
 
  IF p_ColorID IS NOT NULL AND NOT EXISTS (
       SELECT 1 FROM product_colors WHERE ProductID = p_ProductID AND ColorID = p_ColorID) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'COLOR_NOT_FOUND';
  END IF;
 
  SELECT MAX(ID), IFNULL(SUM(Quantity), 0) INTO v_ExistingID, v_ExistingQty
  FROM cart_items
  WHERE UserID = p_UserID AND ProductID = p_ProductID AND SizeID = p_SizeID
    AND (ColorID <=> p_ColorID) AND IsDelete = 0;
 
  IF v_ExistingQty + v_Qty > v_Stock THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'OUT_OF_STOCK';
  END IF;
 
  IF v_ExistingID IS NULL THEN
    INSERT INTO cart_items (ID, UserID, ProductID, Quantity, SizeID, ColorID, IsDelete, CreateDate, UpdatedDate)
    VALUES (UUID(), p_UserID, p_ProductID, v_Qty, p_SizeID, p_ColorID, 0, NOW(), NOW());
  ELSE
    UPDATE cart_items
    SET Quantity = v_ExistingQty + v_Qty, UpdatedDate = NOW()
    WHERE ID = v_ExistingID;
  END IF;
 
  COMMIT;
 
  CALL usp_cartItems_GetByUserID(p_UserID);
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_cartItems_Clear
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_cartItems_Clear`;
delimiter ;;
CREATE PROCEDURE `usp_cartItems_Clear`(IN p_UserID varchar(36))
BEGIN
  UPDATE cart_items SET IsDelete = 1, UpdatedDate = NOW()
  WHERE UserID = p_UserID AND IsDelete = 0;
 
  SELECT 1 AS Success;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_cartItems_Count
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_cartItems_Count`;
delimiter ;;
CREATE PROCEDURE `usp_cartItems_Count`(IN p_UserID varchar(36))
BEGIN
  SELECT IFNULL(SUM(Quantity), 0) AS ItemCount
  FROM cart_items
  WHERE UserID = p_UserID AND IsDelete = 0;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_cartItems_GetByUserID
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_cartItems_GetByUserID`;
delimiter ;;
CREATE PROCEDURE `usp_cartItems_GetByUserID`(IN p_UserID varchar(36))
BEGIN
  SELECT
    ci.ID, ci.ProductID, ci.SizeID, ci.ColorID, ci.Quantity,
    p.ProductName, p.ImageUrl, p.Price, p.Discount,
    IF(IFNULL(p.IsSale, 0) = 1 AND IFNULL(p.Discount, 0) > 0,
       ROUND(p.Price * (100 - p.Discount) / 100, 2), p.Price) AS NewPrice,
    IF(IFNULL(p.IsSale, 0) = 1 AND IFNULL(p.Discount, 0) > 0,
       ROUND(p.Price * (100 - p.Discount) / 100, 2), p.Price) * ci.Quantity AS LineTotal,
    ps.Size                         AS SizeName,
    IFNULL(ps.StockQuantity, 0)     AS SizeStock,
    (ci.Quantity > IFNULL(ps.StockQuantity, 0)) AS IsOverStock,
    cl.ColorName
  FROM cart_items ci
  JOIN products p       ON p.ProductID = ci.ProductID
  JOIN product_sizes ps ON ps.ID = ci.SizeID
  LEFT JOIN colors cl   ON cl.ColorID = ci.ColorID
  WHERE ci.UserID = p_UserID AND ci.IsDelete = 0
  ORDER BY ci.CreateDate DESC, ci.ID;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_cartItems_Remove
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_cartItems_Remove`;
delimiter ;;
CREATE PROCEDURE `usp_cartItems_Remove`(IN p_UserID varchar(36), IN p_CartItemID varchar(36))
BEGIN
  IF NOT EXISTS (SELECT 1 FROM cart_items
                 WHERE ID = p_CartItemID AND UserID = p_UserID AND IsDelete = 0) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'CART_ITEM_NOT_FOUND';
  END IF;
 
  UPDATE cart_items SET IsDelete = 1, UpdatedDate = NOW()
  WHERE ID = p_CartItemID AND UserID = p_UserID;
 
  CALL usp_cartItems_GetByUserID(p_UserID);
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_cartItems_UpdateQuantity
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_cartItems_UpdateQuantity`;
delimiter ;;
CREATE PROCEDURE `usp_cartItems_UpdateQuantity`(IN p_UserID     varchar(36),
  IN p_CartItemID varchar(36),
  IN p_Quantity   int)
BEGIN
  DECLARE v_Cnt   INT DEFAULT 0;
  DECLARE v_Stock INT DEFAULT 0;
 
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;
 
  IF p_Quantity IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'INVALID_QUANTITY';
  END IF;
 
  START TRANSACTION;
 
  SELECT COUNT(*), IFNULL(MAX(ps.StockQuantity), 0) INTO v_Cnt, v_Stock
  FROM cart_items ci
  JOIN product_sizes ps ON ps.ID = ci.SizeID
  WHERE ci.ID = p_CartItemID AND ci.UserID = p_UserID AND ci.IsDelete = 0
  FOR UPDATE;
 
  IF v_Cnt = 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'CART_ITEM_NOT_FOUND';
  END IF;
 
  IF p_Quantity <= 0 THEN
    UPDATE cart_items SET IsDelete = 1, UpdatedDate = NOW()
    WHERE ID = p_CartItemID AND UserID = p_UserID;
  ELSE
    IF p_Quantity > v_Stock THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'OUT_OF_STOCK';
    END IF;
    UPDATE cart_items SET Quantity = p_Quantity, UpdatedDate = NOW()
    WHERE ID = p_CartItemID AND UserID = p_UserID;
  END IF;
 
  COMMIT;
 
  CALL usp_cartItems_GetByUserID(p_UserID);
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_catalog_GetSections
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_catalog_GetSections`;
delimiter ;;
CREATE PROCEDURE `usp_catalog_GetSections`()
BEGIN
  SELECT ItemID, SectionType, Title, ImageUrl, LinkUrl, SortOrder
  FROM catalog_sections
  WHERE IsActive = 1
  ORDER BY SortOrder, ItemID;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_categories_GetAll
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_categories_GetAll`;
delimiter ;;
CREATE PROCEDURE `usp_categories_GetAll`()
BEGIN
	SELECT * FROM categories WHERE IsActive = 1;

END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_categories_GetByParentID
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_categories_GetByParentID`;
delimiter ;;
CREATE PROCEDURE `usp_categories_GetByParentID`(p_ParentID VARCHAR(36))
BEGIN
SELECT *
  FROM categories
  WHERE IsActive = 1
    AND ((p_ParentID IS NULL AND ParentID IS NULL) OR ParentID = p_ParentID)
  ORDER BY Name;

END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_chat_GetMessages
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_chat_GetMessages`;
delimiter ;;
CREATE PROCEDURE `usp_chat_GetMessages`(IN p_UserID varchar(36),
  IN p_Limit int)
BEGIN
  DECLARE v_Limit INT;
  SET v_Limit = LEAST(GREATEST(IFNULL(p_Limit, 50), 1), 200);

  SELECT MessageID, UserID, Sender, Body, IsRead, CreateDate
  FROM chat_messages
  WHERE UserID = p_UserID
  ORDER BY CreateDate DESC, MessageID DESC
  LIMIT v_Limit;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_chat_GetUnreadCount
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_chat_GetUnreadCount`;
delimiter ;;
CREATE PROCEDURE `usp_chat_GetUnreadCount`(IN p_UserID varchar(36))
BEGIN
  SELECT COUNT(*) AS UnreadCount
  FROM chat_messages
  WHERE UserID = p_UserID AND IsRead = 0 AND Sender <> 'user';
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_chat_SendMessage
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_chat_SendMessage`;
delimiter ;;
CREATE PROCEDURE `usp_chat_SendMessage`(IN p_UserID varchar(36),
  IN p_Sender varchar(20),          -- 'user' | 'support'
  IN p_Body   text)
BEGIN
  DECLARE v_MessageID varchar(36);

  IF NOT EXISTS (SELECT 1 FROM users WHERE UserID = p_UserID) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'USER_NOT_FOUND';
  END IF;
  IF p_Sender NOT IN ('user', 'support') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'INVALID_SENDER';
  END IF;
  IF NULLIF(TRIM(IFNULL(p_Body, '')), '') IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BODY_REQUIRED';
  END IF;

  SET v_MessageID = UUID();

  INSERT INTO chat_messages (MessageID, UserID, Sender, Body, IsRead)
  VALUES (v_MessageID, p_UserID, p_Sender, TRIM(p_Body),
          IF(p_Sender = 'user', 0, 0));  -- mặc định chưa đọc

  SELECT MessageID, UserID, Sender, Body, IsRead, CreateDate
  FROM chat_messages WHERE MessageID = v_MessageID;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_collections_GetAll
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_collections_GetAll`;
delimiter ;;
CREATE PROCEDURE `usp_collections_GetAll`()
BEGIN
  SELECT * FROM collections ORDER BY CollectionName;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_colors_GetAll
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_colors_GetAll`;
delimiter ;;
CREATE PROCEDURE `usp_colors_GetAll`()
BEGIN
  SELECT * FROM colors ORDER BY ColorName;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_dailyDeals_GetActive
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_dailyDeals_GetActive`;
delimiter ;;
CREATE PROCEDURE `usp_dailyDeals_GetActive`(IN p_Limit int)
BEGIN
  DECLARE v_Limit INT;
  SET v_Limit = LEAST(GREATEST(IFNULL(p_Limit, 20), 1), 100);

  SELECT
    d.DealID, d.ProductID, d.StartAt, d.EndAt, d.SortOrder,
    p.ProductName, p.SKU, p.Price, p.Discount, p.ImageUrl,
    IF(IFNULL(p.IsSale, 0) = 1 AND IFNULL(p.Discount, 0) > 0,
       ROUND(p.Price * (100 - p.Discount) / 100, 2), p.Price) AS NewPrice
  FROM daily_deals d
  JOIN products p ON p.ProductID = d.ProductID
  WHERE d.IsActive = 1
    AND NOW() BETWEEN d.StartAt AND d.EndAt
  ORDER BY d.SortOrder, d.EndAt
  LIMIT v_Limit;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_orders_Cancel
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_orders_Cancel`;
delimiter ;;
CREATE PROCEDURE `usp_orders_Cancel`(IN p_OrderID varchar(36), IN p_UserID varchar(36))
BEGIN
  DECLARE v_Cnt INT DEFAULT 0;
  DECLARE v_Cur INT DEFAULT 0;
 
  SELECT COUNT(*), IFNULL(MAX(Status), 0) INTO v_Cnt, v_Cur
  FROM orders
  WHERE ID = p_OrderID AND UserID = p_UserID;
 
  IF v_Cnt = 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'ORDER_NOT_FOUND';
  END IF;
  IF v_Cur <> 1 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'CANNOT_CANCEL';
  END IF;
 
  CALL usp_orders_UpdateStatus(p_OrderID, 4);
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_orders_Create
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_orders_Create`;
delimiter ;;
CREATE PROCEDURE `usp_orders_Create`(IN p_UserID          varchar(36),
  IN p_DeliveryType    varchar(50),
  IN p_PickupID        varchar(36),   -- nhận tại điểm lấy hàng; NULL nếu giao tận nơi
  IN p_ShippingAddress varchar(500),  -- bắt buộc khi không có p_PickupID
  IN p_ShippingPhone   varchar(50),   -- NULL = dùng số điện thoại của tài khoản
  IN p_PaymentType     varchar(50),
  IN p_ShippingFee     decimal(12,2),
  IN p_DiscountAmount  decimal(12,2))
BEGIN
  DECLARE v_OrderID     varchar(36);
  DECLARE v_OrderNumber varchar(50);
  DECLARE v_Cnt         INT DEFAULT 0;
  DECLARE v_Bad         INT DEFAULT 0;
  DECLARE v_Subtotal    decimal(12,2) DEFAULT 0;
  DECLARE v_Fee         decimal(12,2);
  DECLARE v_Disc        decimal(12,2);
  DECLARE v_Total       decimal(12,2);
  DECLARE v_Phone       varchar(50);
 
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;
 
  IF TRIM(IFNULL(p_DeliveryType, '')) = '' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'DELIVERY_TYPE_REQUIRED';
  END IF;
  IF TRIM(IFNULL(p_PaymentType, '')) = '' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'PAYMENT_REQUIRED';
  END IF;
 
  IF p_PickupID IS NOT NULL THEN
    IF NOT EXISTS (SELECT 1 FROM pickup_points
                   WHERE PickupID = p_PickupID AND IFNULL(IsActive, 1) = 1) THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'PICKUP_NOT_FOUND';
    END IF;
  ELSEIF TRIM(IFNULL(p_ShippingAddress, '')) = '' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'ADDRESS_REQUIRED';
  END IF;
 
  SET v_Fee  = GREATEST(IFNULL(p_ShippingFee, 0), 0);
  SET v_Disc = GREATEST(IFNULL(p_DiscountAmount, 0), 0);
 
  START TRANSACTION;
 
  -- Giỏ hàng có dòng nào không?
  SELECT COUNT(*) INTO v_Cnt
  FROM cart_items
  WHERE UserID = p_UserID AND IsDelete = 0;
 
  IF v_Cnt = 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'CART_EMPTY';
  END IF;
 
  -- Khóa các dòng size liên quan để không bị bán vượt tồn kho khi nhiều người đặt cùng lúc
  SELECT COUNT(*) INTO v_Cnt
  FROM product_sizes
  WHERE ID IN (SELECT SizeID FROM cart_items WHERE UserID = p_UserID AND IsDelete = 0)
  FOR UPDATE;
 
  -- Dòng giỏ hàng trỏ tới sản phẩm/size không còn tồn tại hoặc không khớp nhau
  SELECT COUNT(*) INTO v_Bad
  FROM cart_items ci
  LEFT JOIN product_sizes ps ON ps.ID = ci.SizeID AND ps.ProductID = ci.ProductID
  LEFT JOIN products p       ON p.ProductID = ci.ProductID
  WHERE ci.UserID = p_UserID AND ci.IsDelete = 0
    AND (ps.ID IS NULL OR p.ProductID IS NULL);
 
  IF v_Bad > 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'CART_INVALID';
  END IF;
 
  -- Tổng số lượng theo từng size có vượt tồn kho không?
  SELECT COUNT(*) INTO v_Bad
  FROM (SELECT SizeID, SUM(Quantity) AS Qty
        FROM cart_items
        WHERE UserID = p_UserID AND IsDelete = 0
        GROUP BY SizeID) x
  JOIN product_sizes ps ON ps.ID = x.SizeID
  WHERE x.Qty > IFNULL(ps.StockQuantity, 0);
 
  IF v_Bad > 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'OUT_OF_STOCK';
  END IF;
 
  -- Tạm tính theo giá hiện tại (đã tính giảm giá)
  SELECT IFNULL(SUM(
           IF(IFNULL(p.IsSale, 0) = 1 AND IFNULL(p.Discount, 0) > 0,
              ROUND(p.Price * (100 - p.Discount) / 100, 2), p.Price) * ci.Quantity), 0)
    INTO v_Subtotal
  FROM cart_items ci
  JOIN products p ON p.ProductID = ci.ProductID
  WHERE ci.UserID = p_UserID AND ci.IsDelete = 0;
 
  SET v_Total = GREATEST(v_Subtotal + v_Fee - v_Disc, 0);
 
  SELECT Phone INTO v_Phone FROM users WHERE UserID = p_UserID;
  SET v_Phone = IFNULL(NULLIF(TRIM(IFNULL(p_ShippingPhone, '')), ''), v_Phone);
 
  SET v_OrderID     = UUID();
  SET v_OrderNumber = CONCAT('SM', DATE_FORMAT(NOW(), '%y%m%d'),
                             UPPER(SUBSTRING(REPLACE(UUID(), '-', ''), 1, 6)));
 
  INSERT INTO orders (ID, OrderNumber, UserID, PickupID, ShippingAddress, ShippingPhone,
                      DeliveryType, ShippingFee, Subtotal, PaymentType, TotalAmount,
                      DiscountAmount, Status)
  VALUES (v_OrderID, v_OrderNumber, p_UserID, p_PickupID,
          NULLIF(TRIM(IFNULL(p_ShippingAddress, '')), ''), v_Phone,
          TRIM(p_DeliveryType), v_Fee, v_Subtotal, TRIM(p_PaymentType), v_Total,
          v_Disc, 1);
 
  -- Chốt đơn giá tại thời điểm mua vào order_items
  INSERT INTO order_items (ID, OrderID, ProductID, ColorID, SizeID, UnitPrice, Quantity, LineTotal)
  SELECT
    UUID(), v_OrderID, ci.ProductID, ci.ColorID, ci.SizeID,
    IF(IFNULL(p.IsSale, 0) = 1 AND IFNULL(p.Discount, 0) > 0,
       ROUND(p.Price * (100 - p.Discount) / 100, 2), p.Price),
    ci.Quantity,
    IF(IFNULL(p.IsSale, 0) = 1 AND IFNULL(p.Discount, 0) > 0,
       ROUND(p.Price * (100 - p.Discount) / 100, 2), p.Price) * ci.Quantity
  FROM cart_items ci
  JOIN products p ON p.ProductID = ci.ProductID
  WHERE ci.UserID = p_UserID AND ci.IsDelete = 0;
 
  -- Trừ tồn kho (phải làm trước khi xóa giỏ)
  UPDATE product_sizes ps
  JOIN (SELECT SizeID, SUM(Quantity) AS Qty
        FROM cart_items
        WHERE UserID = p_UserID AND IsDelete = 0
        GROUP BY SizeID) x ON x.SizeID = ps.ID
  SET ps.StockQuantity = IFNULL(ps.StockQuantity, 0) - x.Qty;
 
  -- Xóa giỏ hàng
  UPDATE cart_items SET IsDelete = 1, UpdatedDate = NOW()
  WHERE UserID = p_UserID AND IsDelete = 0;
 
  COMMIT;
 
  CALL usp_orders_GetDetail(v_OrderID, p_UserID);
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_orders_GetByUserID
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_orders_GetByUserID`;
delimiter ;;
CREATE PROCEDURE `usp_orders_GetByUserID`(IN p_UserID   varchar(36),
  IN p_Status   int,
  IN p_Page     int,
  IN p_PageSize int)
BEGIN
  DECLARE v_PageSize INT;
  DECLARE v_Offset   INT;

  SET v_PageSize = LEAST(GREATEST(IFNULL(p_PageSize, 10), 1), 50);
  SET v_Offset   = (GREATEST(IFNULL(p_Page, 1), 1) - 1) * v_PageSize;

  SELECT
    o.ID, o.OrderNumber, o.Status, o.DeliveryType, o.PaymentType,
    o.Subtotal, o.ShippingFee, o.DiscountAmount, o.TotalAmount,
    o.CreateDate,                          -- ✅ đã fix: CreateDate (không d)
    (SELECT IFNULL(SUM(oi.Quantity), 0) FROM order_items oi WHERE oi.OrderID = o.ID) AS ItemCount,
    (SELECT p.ImageUrl
       FROM order_items oi JOIN products p ON p.ProductID = oi.ProductID
       WHERE oi.OrderID = o.ID
       ORDER BY oi.ID LIMIT 1) AS FirstImageUrl,
    COUNT(*) OVER () AS TotalCount
  FROM orders o
  WHERE o.UserID = p_UserID
    AND (p_Status IS NULL OR o.Status = p_Status)
  ORDER BY o.CreateDate DESC, o.ID
  LIMIT v_PageSize OFFSET v_Offset;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_orders_GetConfirmation
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_orders_GetConfirmation`;
delimiter ;;
CREATE PROCEDURE `usp_orders_GetConfirmation`(IN p_OrderID varchar(36), IN p_UserID varchar(36))
BEGIN
  DECLARE v_EtaDays    INT DEFAULT 0;
  DECLARE v_PayMinutes INT DEFAULT 60;
  DECLARE v_Created    datetime;

  IF NOT EXISTS (SELECT 1 FROM orders
                 WHERE ID = p_OrderID AND (p_UserID IS NULL OR UserID = p_UserID)) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'ORDER_NOT_FOUND';
  END IF;

  SELECT o.CreateDate,                     -- ✅ đã fix: CreateDate (không d)
         IFNULL(pp.EtaDaysMin,
                IFNULL((SELECT MIN(d.EtaDaysMin) FROM delivery_options d
                         WHERE d.OptionCode = 'courier' AND d.IsActive = 1), 0))
    INTO v_Created, v_EtaDays
  FROM orders o
  LEFT JOIN pickup_points pp ON pp.PickupID = o.PickupID
  WHERE o.ID = p_OrderID;

  SET v_PayMinutes = IFNULL(
    (SELECT MAX(CAST(SettingValue AS SIGNED)) FROM app_settings
      WHERE SettingKey = 'order.pay_window_minutes'), 60);

  SELECT
    o.ID AS OrderID, o.OrderNumber, o.Status,
    CASE o.Status WHEN 1 THEN 'Создан' WHEN 2 THEN 'В пути'
                  WHEN 3 THEN 'Выполнен' WHEN 4 THEN 'Отменён' ELSE '' END AS StatusText,
    o.TotalAmount, o.PaymentType, o.DeliveryType,
    o.CreateDate,                          -- ✅ đã fix: CreateDate (không d)
    pp.Name AS PickupName,
    IFNULL(pp.Address, o.ShippingAddress) AS PickupAddress,
    DATE_ADD(DATE(v_Created), INTERVAL v_EtaDays DAY) AS AvailableFrom,
    CONCAT(DAY(DATE_ADD(DATE(v_Created), INTERVAL v_EtaDays DAY)), ' ',
           ELT(MONTH(DATE_ADD(DATE(v_Created), INTERVAL v_EtaDays DAY)),
               'января','февраля','марта','апреля','мая','июня',
               'июля','августа','сентября','октября','ноября','декабря')) AS AvailableFromText,
    DATE_ADD(v_Created, INTERVAL v_PayMinutes MINUTE) AS PayBefore
  FROM orders o
  LEFT JOIN pickup_points pp ON pp.PickupID = o.PickupID
  WHERE o.ID = p_OrderID;

  SELECT oi.ProductID, p.ProductName, p.ImageUrl, oi.Quantity
  FROM order_items oi
  LEFT JOIN products p ON p.ProductID = oi.ProductID
  WHERE oi.OrderID = p_OrderID
  ORDER BY oi.ID;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_orders_GetDetail
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_orders_GetDetail`;
delimiter ;;
CREATE PROCEDURE `usp_orders_GetDetail`(IN p_OrderID varchar(36), IN p_UserID varchar(36))
BEGIN
  IF NOT EXISTS (SELECT 1 FROM orders
                 WHERE ID = p_OrderID AND (p_UserID IS NULL OR UserID = p_UserID)) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'ORDER_NOT_FOUND';
  END IF;
 
  SELECT
    o.*,
    pp.Name         AS PickupName,
    pp.Address      AS PickupAddress,
    pp.WorkingHours AS PickupWorkingHours
  FROM orders o
  LEFT JOIN pickup_points pp ON pp.PickupID = o.PickupID
  WHERE o.ID = p_OrderID;
 
  SELECT
    oi.ID, oi.ProductID, p.ProductName, p.ImageUrl,
    oi.SizeID, ps.Size AS SizeName,
    oi.ColorID, cl.ColorName,
    oi.UnitPrice, oi.Quantity, oi.LineTotal
  FROM order_items oi
  LEFT JOIN products p       ON p.ProductID = oi.ProductID
  LEFT JOIN product_sizes ps ON ps.ID = oi.SizeID
  LEFT JOIN colors cl        ON cl.ColorID = oi.ColorID
  WHERE oi.OrderID = p_OrderID
  ORDER BY oi.ID;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_orders_UpdateStatus
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_orders_UpdateStatus`;
delimiter ;;
CREATE PROCEDURE `usp_orders_UpdateStatus`(IN p_OrderID varchar(36), IN p_NewStatus int)
BEGIN
  DECLARE v_Cnt INT DEFAULT 0;
  DECLARE v_Cur INT DEFAULT 0;
 
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;
 
  IF p_NewStatus IS NULL OR p_NewStatus NOT BETWEEN 1 AND 4 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'INVALID_STATUS';
  END IF;
 
  START TRANSACTION;
 
  SELECT COUNT(*), IFNULL(MAX(Status), 0) INTO v_Cnt, v_Cur
  FROM orders
  WHERE ID = p_OrderID
  FOR UPDATE;
 
  IF v_Cnt = 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'ORDER_NOT_FOUND';
  END IF;
  IF v_Cur IN (3, 4) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'ORDER_FINALIZED';
  END IF;
  IF p_NewStatus < v_Cur THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'INVALID_TRANSITION';
  END IF;
 
  IF p_NewStatus = 4 THEN
    UPDATE product_sizes ps
    JOIN (SELECT SizeID, SUM(Quantity) AS Qty
          FROM order_items
          WHERE OrderID = p_OrderID
          GROUP BY SizeID) x ON x.SizeID = ps.ID
    SET ps.StockQuantity = IFNULL(ps.StockQuantity, 0) + x.Qty;
  END IF;
 
  UPDATE orders SET Status = p_NewStatus WHERE ID = p_OrderID;
 
  COMMIT;
 
  SELECT ID, OrderNumber, Status, TotalAmount FROM orders WHERE ID = p_OrderID;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_pickupPoints_GetAll
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_pickupPoints_GetAll`;
delimiter ;;
CREATE PROCEDURE `usp_pickupPoints_GetAll`(IN p_PointType varchar(30))
BEGIN
  SELECT *
  FROM pickup_points
  WHERE IFNULL(IsActive, 1) = 1
    AND (p_PointType IS NULL OR PointType = p_PointType)
  ORDER BY IsInstant DESC, Name;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_pickupPoints_GetByID
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_pickupPoints_GetByID`;
delimiter ;;
CREATE PROCEDURE `usp_pickupPoints_GetByID`(IN p_PickupID varchar(36))
BEGIN
  SELECT * FROM pickup_points WHERE PickupID = p_PickupID;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_products_GetAllProduct
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_products_GetAllProduct`;
delimiter ;;
CREATE PROCEDURE `usp_products_GetAllProduct`(IN p_CategoryID      varchar(36),
  IN p_BrandIDs        varchar(500),
  IN p_Gender          tinyint,
  IN p_SportType       varchar(500),
  IN p_Season          varchar(500),
  IN p_Sizes           varchar(500),
  IN p_ColorIDs        varchar(500),
  IN p_MinPrice        decimal(12,2),
  IN p_MaxPrice        decimal(12,2),
  IN p_OnlySale        tinyint,
  IN p_Keyword         varchar(100),
  IN p_SortBy          varchar(20),
  IN p_Page            int,
  IN p_PageSize        int,
  -- 5 tham số thuộc tính cũ
  IN p_Fastener        varchar(500),
  IN p_Material        varchar(500),
  IN p_Pronation       varchar(500),
  IN p_Training        varchar(500),
  IN p_IsBarefoot      tinyint,
  -- 12 tham số mới khớp với productRepository.js
  IN p_SoleColor       varchar(500),
  IN p_ShoeWidth       varchar(500),
  IN p_WaterProtection varchar(500),
  IN p_Insulation      varchar(500),
  IN p_Technologies    varchar(500),
  IN p_CollectionIDs   varchar(500),
  IN p_IsBestPrice     tinyint,
  IN p_IsNew           tinyint,
  IN p_IsComingSoon    tinyint,
  IN p_IsExclusive     tinyint,
  IN p_IsPremium       tinyint,
  IN p_IsEco           tinyint)
BEGIN
  DECLARE v_PageSize INT;
  DECLARE v_Offset   INT;
  DECLARE v_Sort     VARCHAR(20);
  DECLARE v_Keyword  VARCHAR(102);

  SET v_PageSize = LEAST(GREATEST(IFNULL(p_PageSize, 20), 1), 100);
  SET v_Offset   = (GREATEST(IFNULL(p_Page, 1), 1) - 1) * v_PageSize;
  SET v_Sort     = IFNULL(NULLIF(TRIM(p_SortBy), ''), 'newest');
  SET v_Keyword  = IF(NULLIF(TRIM(p_Keyword), '') IS NULL, NULL, CONCAT('%', TRIM(p_Keyword), '%'));

  WITH RECURSIVE
  cat_tree AS (
    SELECT CategoryID AS ID FROM categories WHERE CategoryID = p_CategoryID
    UNION ALL
    SELECT c.CategoryID FROM categories c JOIN cat_tree ct ON c.ParentID = ct.ID
  ),
  filtered AS (
    SELECT
      p0.ProductID,
      p0.CreatedDate,
      p0.ProductName,
      IF(IFNULL(p0.IsSale, 0) = 1 AND IFNULL(p0.Discount, 0) > 0, p0.Discount, 0) AS EffDiscount,
      IF(IFNULL(p0.IsSale, 0) = 1 AND IFNULL(p0.Discount, 0) > 0,
         ROUND(p0.Price * (100 - p0.Discount) / 100, 2), p0.Price) AS EffPrice
    FROM products p0
    LEFT JOIN categories c0 ON c0.CategoryID = p0.CategoryID
    WHERE (
        IFNULL(p_IsComingSoon, 0) = 1
        OR EXISTS (
          SELECT 1 FROM product_sizes s
          WHERE s.ProductID = p0.ProductID AND IFNULL(s.StockQuantity, 0) > 0
        )
      )
      AND (NULLIF(TRIM(p_CategoryID), '') IS NULL OR p0.CategoryID IN (SELECT ID FROM cat_tree))
      AND (NULLIF(TRIM(p_BrandIDs), '')   IS NULL OR FIND_IN_SET(p0.BrandID, p_BrandIDs) > 0)
      AND (p_Gender                       IS NULL OR p0.Gender = p_Gender OR (p0.Gender = 3 AND p_Gender IN (1, 2)))
      AND (NULLIF(TRIM(p_SportType), '')  IS NULL OR FIND_IN_SET(p0.SportType, p_SportType) > 0)
      AND (NULLIF(TRIM(p_Season), '')     IS NULL OR FIND_IN_SET(p0.Season, p_Season) > 0)
      AND (NULLIF(TRIM(p_Sizes), '')      IS NULL OR EXISTS (
            SELECT 1 FROM product_sizes s2
            WHERE s2.ProductID = p0.ProductID
              AND FIND_IN_SET(s2.Size, p_Sizes) > 0
              AND IFNULL(s2.StockQuantity, 0) > 0
          ))
      AND (NULLIF(TRIM(p_ColorIDs), '')   IS NULL OR EXISTS (
            SELECT 1 FROM product_colors pc0
            WHERE pc0.ProductID = p0.ProductID
              AND FIND_IN_SET(pc0.ColorID, p_ColorIDs) > 0
          ))
      AND (v_Keyword IS NULL OR p0.ProductName LIKE v_Keyword OR p0.SKU LIKE v_Keyword OR c0.Name LIKE v_Keyword)

      -- Các thuộc tính mở rộng (hỗ trợ chọn nhiều giá trị phân cách bởi dấu phẩy)
      AND (NULLIF(TRIM(p_Fastener), '')        IS NULL OR FIND_IN_SET(p0.Fastener, p_Fastener) > 0)
      AND (NULLIF(TRIM(p_Material), '')        IS NULL OR FIND_IN_SET(p0.UpperMaterial, p_Material) > 0)
      AND (NULLIF(TRIM(p_Pronation), '')       IS NULL OR FIND_IN_SET(p0.Pronation, p_Pronation) > 0)
      AND (NULLIF(TRIM(p_Training), '')        IS NULL OR FIND_IN_SET(p0.TrainingType, p_Training) > 0)
      AND (NULLIF(TRIM(p_SoleColor), '')       IS NULL OR FIND_IN_SET(p0.SoleColor, p_SoleColor) > 0)
      AND (NULLIF(TRIM(p_ShoeWidth), '')       IS NULL OR FIND_IN_SET(p0.ShoeWidth, p_ShoeWidth) > 0)
      AND (NULLIF(TRIM(p_WaterProtection), '') IS NULL OR FIND_IN_SET(p0.WaterProtection, p_WaterProtection) > 0)
      AND (NULLIF(TRIM(p_Insulation), '')      IS NULL OR FIND_IN_SET(p0.Insulation, p_Insulation) > 0)
      AND (NULLIF(TRIM(p_Technologies), '')    IS NULL OR EXISTS (
            SELECT 1 FROM product_technologies pt0
            WHERE pt0.ProductID = p0.ProductID
              AND FIND_IN_SET(pt0.Technology, p_Technologies) > 0
          ))
      AND (NULLIF(TRIM(p_CollectionIDs), '')   IS NULL OR EXISTS (
            SELECT 1 FROM product_collections pcol0
            WHERE pcol0.ProductID = p0.ProductID
              AND FIND_IN_SET(pcol0.CollectionID, p_CollectionIDs) > 0
          ))

      -- Các cờ boolean (Checkbox)
      AND (IFNULL(p_OnlySale, 0)     = 0 OR (IFNULL(p0.IsSale, 0) = 1 AND IFNULL(p0.Discount, 0) > 0))
      AND (IFNULL(p_IsBarefoot, 0)   = 0 OR IFNULL(p0.IsBarefoot, 0)      = 1)
      AND (IFNULL(p_IsBestPrice, 0)  = 0 OR IFNULL(p0.IsBestPrice, 0)     = 1)
      AND (IFNULL(p_IsNew, 0)        = 0 OR IFNULL(p0.IsNewCollection, 0) = 1)
      AND (IFNULL(p_IsComingSoon, 0) = 0 OR IFNULL(p0.IsComingSoon, 0)    = 1)
      AND (IFNULL(p_IsExclusive, 0)  = 0 OR IFNULL(p0.IsExclusive, 0)     = 1)
      AND (IFNULL(p_IsPremium, 0)    = 0 OR IFNULL(p0.IsPremium, 0)       = 1)
      AND (IFNULL(p_IsEco, 0)        = 0 OR IFNULL(p0.IsEco, 0)           = 1)
  ),
  ranked AS (
    SELECT
      ProductID,
      COUNT(*) OVER () AS TotalCount,
      ROW_NUMBER() OVER (ORDER BY
        CASE WHEN v_Sort = 'price_asc'     THEN EffPrice    END ASC,
        CASE WHEN v_Sort = 'price_desc'    THEN EffPrice    END DESC,
        CASE WHEN v_Sort = 'discount_desc' THEN EffDiscount END DESC,
        CASE WHEN v_Sort = 'name_asc'      THEN ProductName END ASC,
        CreatedDate DESC, ProductID
      ) AS rn
    FROM filtered
    WHERE (p_MinPrice IS NULL OR EffPrice >= p_MinPrice)
      AND (p_MaxPrice IS NULL OR EffPrice <= p_MaxPrice)
  )
  SELECT
    p.*,
    IF(IFNULL(p.IsSale, 0) = 1 AND IFNULL(p.Discount, 0) > 0,
       ROUND(p.Price * (100 - p.Discount) / 100, 2), p.Price) AS NewPrice,
    b.Name AS BrandName,
    c.Name AS CategoryName,
    (SELECT IFNULL(SUM(ps.StockQuantity), 0)
       FROM product_sizes ps WHERE ps.ProductID = p.ProductID) AS TotalStock,
    (SELECT IFNULL(JSON_ARRAYAGG(JSON_OBJECT('sizeID', ps.ID, 'size', ps.Size, 'stock', IFNULL(ps.StockQuantity, 0))), JSON_ARRAY())
       FROM product_sizes ps WHERE ps.ProductID = p.ProductID) AS SizesJson,
    (SELECT IFNULL(JSON_ARRAYAGG(JSON_OBJECT('colorID', cl.ColorID, 'name', cl.ColorName, 'type', cl.ColorType)), JSON_ARRAY())
       FROM product_colors pc JOIN colors cl ON cl.ColorID = pc.ColorID WHERE pc.ProductID = p.ProductID) AS ColorsJson,
    r.TotalCount,
    CEIL(r.TotalCount / v_PageSize) AS TotalPages,
    GREATEST(IFNULL(p_Page, 1), 1) AS CurrentPage,
    v_PageSize AS PageSize
  FROM ranked r
  JOIN products p        ON p.ProductID  = r.ProductID
  LEFT JOIN brands b     ON b.BrandID    = p.BrandID
  LEFT JOIN categories c ON c.CategoryID = p.CategoryID
  WHERE r.rn > v_Offset AND r.rn <= v_Offset + v_PageSize
  ORDER BY r.rn;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_products_GetByFlag
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_products_GetByFlag`;
delimiter ;;
CREATE PROCEDURE `usp_products_GetByFlag`(IN p_Flag varchar(30), IN p_Limit int)
BEGIN
  DECLARE v_Limit INT;
  SET v_Limit = LEAST(GREATEST(IFNULL(p_Limit, 10), 1), 50);
 
  SELECT
    p.*,
    IF(IFNULL(p.IsSale, 0) = 1 AND IFNULL(p.Discount, 0) > 0,
       ROUND(p.Price * (100 - p.Discount) / 100, 2), p.Price) AS NewPrice,
    b.Name AS BrandName,
    (SELECT IFNULL(SUM(ps.StockQuantity), 0)
       FROM product_sizes ps WHERE ps.ProductID = p.ProductID) AS TotalStock
  FROM products p
  JOIN brands b ON b.BrandID = p.BrandID
  WHERE (   (p_Flag = 'best_price'     AND p.IsBestPrice     = 1)
         OR (p_Flag = 'new_collection' AND p.IsNewCollection = 1)
         OR (p_Flag = 'coming_soon'    AND p.IsComingSoon    = 1)
         OR (p_Flag = 'exclusive'      AND p.IsExclusive     = 1)
         OR (p_Flag = 'premium'        AND p.IsPremium       = 1)
         OR (p_Flag = 'eco'            AND p.IsEco           = 1)
         OR (p_Flag = 'sale'           AND p.IsSale = 1 AND IFNULL(p.Discount, 0) > 0))
    AND (p_Flag = 'coming_soon'
         OR EXISTS (SELECT 1 FROM product_sizes s
                    WHERE s.ProductID = p.ProductID AND IFNULL(s.StockQuantity, 0) > 0))
  ORDER BY p.CreatedDate DESC, p.ProductID
  LIMIT v_Limit;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_products_GetDetailByID
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_products_GetDetailByID`;
delimiter ;;
CREATE PROCEDURE `usp_products_GetDetailByID`(IN p_ProductID varchar(36))
BEGIN
  SELECT
    p.*,
    IF(IFNULL(p.IsSale, 0) = 1 AND IFNULL(p.Discount, 0) > 0,
       ROUND(p.Price * (100 - p.Discount) / 100, 2), p.Price) AS NewPrice,
    -- "Начислим от N бонусов": theo tỉ lệ của hạng thấp nhất
    FLOOR(IF(IFNULL(p.IsSale, 0) = 1 AND IFNULL(p.Discount, 0) > 0,
             ROUND(p.Price * (100 - p.Discount) / 100, 2), p.Price)
          * IFNULL((SELECT MAX(CAST(SettingValue AS DECIMAL(8,2))) FROM app_settings WHERE SettingKey = 'bonus.earn_percent.1'), 0) / 100) AS BonusAmount,
    b.Name AS BrandName,
    c.Name AS CategoryName,
    (SELECT IFNULL(SUM(ps.StockQuantity), 0)
       FROM product_sizes ps WHERE ps.ProductID = p.ProductID) AS TotalStock,
    (SELECT IFNULL(JSON_ARRAYAGG(JSON_OBJECT(
              'sizeID', ps.ID, 'size', ps.Size, 'stock', IFNULL(ps.StockQuantity, 0),
              'cm', ps.FootLengthCm)), JSON_ARRAY())
       FROM product_sizes ps WHERE ps.ProductID = p.ProductID) AS SizesJson,
    (SELECT IFNULL(JSON_ARRAYAGG(JSON_OBJECT(
              'colorID', cl.ColorID, 'name', cl.ColorName, 'type', cl.ColorType)), JSON_ARRAY())
       FROM product_colors pc JOIN colors cl ON cl.ColorID = pc.ColorID
       WHERE pc.ProductID = p.ProductID) AS ColorsJson,
    (SELECT IFNULL(JSON_ARRAYAGG(pt.Technology), JSON_ARRAY())
       FROM product_technologies pt WHERE pt.ProductID = p.ProductID) AS TechnologiesJson,
    (SELECT IFNULL(JSON_ARRAYAGG(JSON_OBJECT(
              'key', pch.CharKey, 'value', pch.CharValue)), JSON_ARRAY())
       FROM product_characteristics pch WHERE pch.ProductID = p.ProductID) AS CharacteristicsJson,
    (SELECT IFNULL(JSON_ARRAYAGG(co.CollectionName), JSON_ARRAY())
       FROM product_collections pcol JOIN collections co ON co.CollectionID = pcol.CollectionID
       WHERE pcol.ProductID = p.ProductID) AS CollectionsJson,
    (SELECT ROUND(AVG(r.Rating), 1) FROM product_reviews r WHERE r.ProductID = p.ProductID) AS AvgRating,
    (SELECT COUNT(*)                FROM product_reviews r WHERE r.ProductID = p.ProductID) AS ReviewCount
  FROM products p
  JOIN brands b     ON b.BrandID    = p.BrandID
  JOIN categories c ON c.CategoryID = p.CategoryID
  WHERE p.ProductID = p_ProductID;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_products_GetFrequentlyBought
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_products_GetFrequentlyBought`;
delimiter ;;
CREATE PROCEDURE `usp_products_GetFrequentlyBought`(IN p_ProductID varchar(36), IN p_Limit int)
BEGIN
  DECLARE v_Limit INT;
  SET v_Limit = LEAST(GREATEST(IFNULL(p_Limit, 10), 1), 50);

  SELECT
    p.*,
    IF(IFNULL(p.IsSale, 0) = 1 AND IFNULL(p.Discount, 0) > 0,
       ROUND(p.Price * (100 - p.Discount) / 100, 2), p.Price) AS NewPrice,
    b.Name AS BrandName,
    (SELECT IFNULL(SUM(ps.StockQuantity), 0)
       FROM product_sizes ps WHERE ps.ProductID = p.ProductID) AS TotalStock,
    (SELECT ROUND(AVG(r.Rating), 1) FROM product_reviews r WHERE r.ProductID = p.ProductID) AS AvgRating,
    (SELECT COUNT(*) FROM product_reviews r WHERE r.ProductID = p.ProductID) AS ReviewCount
  FROM (
    SELECT u.ProductID, MIN(u.Pri) AS Pri, MAX(u.Score) AS Score
    FROM (
      -- 1) sản phẩm cùng xuất hiện trong đơn hàng (bỏ đơn đã hủy), nhiều lần nhất trước
      SELECT oi2.ProductID AS ProductID, 1 AS Pri, COUNT(*) AS Score
      FROM order_items oi1
      JOIN orders o ON o.ID = oi1.OrderID AND IFNULL(o.Status, 0) <> 4
      JOIN order_items oi2 ON oi2.OrderID = oi1.OrderID AND oi2.ProductID <> oi1.ProductID
      WHERE oi1.ProductID = p_ProductID
      GROUP BY oi2.ProductID
      UNION ALL
      -- 2) chưa đủ dữ liệu mua kèm -> bổ sung sản phẩm cùng danh mục (giống usp_products_GetRelated)
      SELECT p2.ProductID, 2, 0
      FROM products base
      JOIN products p2 ON p2.CategoryID = base.CategoryID AND p2.ProductID <> base.ProductID
      WHERE base.ProductID = p_ProductID
    ) u
    GROUP BY u.ProductID
  ) k
  JOIN products p ON p.ProductID = k.ProductID
  JOIN brands b   ON b.BrandID   = p.BrandID
  WHERE EXISTS (SELECT 1 FROM product_sizes z
                WHERE z.ProductID = p.ProductID AND IFNULL(z.StockQuantity, 0) > 0)
  ORDER BY k.Pri, k.Score DESC, p.CreatedDate DESC, p.ProductID
  LIMIT v_Limit;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_products_GetRelated
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_products_GetRelated`;
delimiter ;;
CREATE PROCEDURE `usp_products_GetRelated`(IN p_ProductID varchar(36), IN p_Limit int)
BEGIN
  DECLARE v_Limit INT;
  SET v_Limit = LEAST(GREATEST(IFNULL(p_Limit, 10), 1), 50);
 
  SELECT
    p.*,
    IF(IFNULL(p.IsSale, 0) = 1 AND IFNULL(p.Discount, 0) > 0,
       ROUND(p.Price * (100 - p.Discount) / 100, 2), p.Price) AS NewPrice,
    b.Name AS BrandName
  FROM products base
  JOIN products p ON p.CategoryID = base.CategoryID AND p.ProductID <> base.ProductID
  JOIN brands b   ON b.BrandID = p.BrandID
  WHERE base.ProductID = p_ProductID
    AND EXISTS (SELECT 1 FROM product_sizes s
                WHERE s.ProductID = p.ProductID AND IFNULL(s.StockQuantity, 0) > 0)
  ORDER BY (p.BrandID = base.BrandID) DESC, p.CreatedDate DESC, p.ProductID
  LIMIT v_Limit;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_products_GetSections
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_products_GetSections`;
delimiter ;;
CREATE PROCEDURE `usp_products_GetSections`(IN p_ProductID varchar(36))
BEGIN
  SELECT s.SectionKey, s.Title, s.Body
  FROM (
    -- nội dung biên tập riêng cho từng sản phẩm (vd amortization)
    SELECT ps.SectionKey AS SectionKey, ps.Title AS Title, ps.Body AS Body, ps.SortOrder AS SortOrder
    FROM product_sections ps
    WHERE ps.ProductID = p_ProductID
    UNION ALL
    -- "Технологии": gom từ product_technologies nếu chưa có bản biên tập
    SELECT 'technology', 'Технологии',
           GROUP_CONCAT(pt.Technology ORDER BY pt.Technology SEPARATOR ', '), 40
    FROM product_technologies pt
    WHERE pt.ProductID = p_ProductID
      AND NOT EXISTS (SELECT 1 FROM product_sections x
                      WHERE x.ProductID = p_ProductID AND x.SectionKey = 'technology')
    HAVING COUNT(*) > 0
    UNION ALL
    -- "Отзывы": đánh giá tốt nhất, mới nhất có bình luận
    SELECT 'reviews', 'Отзывы',
           (SELECT r.`comment` FROM product_reviews r
             WHERE r.ProductID = p_ProductID AND NULLIF(TRIM(IFNULL(r.`comment`, '')), '') IS NOT NULL
             ORDER BY r.Rating DESC, r.CreateDate DESC LIMIT 1), 50
    FROM DUAL
    WHERE EXISTS (SELECT 1 FROM product_reviews r2
                  WHERE r2.ProductID = p_ProductID AND NULLIF(TRIM(IFNULL(r2.`comment`, '')), '') IS NOT NULL)
      AND NOT EXISTS (SELECT 1 FROM product_sections y
                      WHERE y.ProductID = p_ProductID AND y.SectionKey = 'reviews')
  ) s
  ORDER BY s.SortOrder, s.SectionKey;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_products_GetSpecs
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_products_GetSpecs`;
delimiter ;;
CREATE PROCEDURE `usp_products_GetSpecs`(IN p_ProductID varchar(36))
BEGIN
  SELECT x.GroupTitle, x.Label, x.SpecValue, x.SortOrder
  FROM (
    SELECT 'Конструктивные особенности' AS GroupTitle, 'Материал верха' AS Label, p.UpperMaterial AS SpecValue, 10 AS SortOrder
    FROM products p WHERE p.ProductID = p_ProductID AND NULLIF(TRIM(IFNULL(p.UpperMaterial, '')), '') IS NOT NULL
    UNION ALL
    SELECT 'Конструктивные особенности', 'Застежка', p.Fastener, 11
    FROM products p WHERE p.ProductID = p_ProductID AND NULLIF(TRIM(IFNULL(p.Fastener, '')), '') IS NOT NULL
    UNION ALL
    SELECT 'Функциональные особенности', 'Защита от влаги', p.WaterProtection, 20
    FROM products p WHERE p.ProductID = p_ProductID AND NULLIF(TRIM(IFNULL(p.WaterProtection, '')), '') IS NOT NULL
    UNION ALL
    SELECT 'Функциональные особенности', 'Утеплитель', p.Insulation, 21
    FROM products p WHERE p.ProductID = p_ProductID AND NULLIF(TRIM(IFNULL(p.Insulation, '')), '') IS NOT NULL
    UNION ALL
    -- đặc tính tự do trong product_characteristics
    SELECT IFNULL(c.GroupTitle, 'Характеристики'), c.CharKey, c.CharValue, 100 + IFNULL(c.SortOrder, 0)
    FROM product_characteristics c WHERE c.ProductID = p_ProductID
  ) x
  ORDER BY x.SortOrder, x.Label;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_productViews_Record
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_productViews_Record`;
delimiter ;;
CREATE PROCEDURE `usp_productViews_Record`(IN p_UserID varchar(36), IN p_ProductID varchar(36))
BEGIN
  IF NOT EXISTS (SELECT 1 FROM products WHERE ProductID = p_ProductID) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'PRODUCT_NOT_FOUND';
  END IF;

  INSERT INTO product_views (UserID, ProductID, ViewedAt)
  VALUES (p_UserID, p_ProductID, NOW())
  ON DUPLICATE KEY UPDATE ViewedAt = NOW();

  SELECT 1 AS Success;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_profile_GetMenu
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_profile_GetMenu`;
delimiter ;;
CREATE PROCEDURE `usp_profile_GetMenu`(IN p_UserID varchar(36))
BEGIN
  SELECT MenuID, Title, Icon, BadgeText, IsNew, SortOrder
  FROM profile_menu_items
  WHERE IsActive = 1
  ORDER BY SortOrder, MenuID;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_reviews_Delete
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_reviews_Delete`;
delimiter ;;
CREATE PROCEDURE `usp_reviews_Delete`(IN p_ReviewID varchar(36), IN p_UserID varchar(36))
BEGIN
  IF NOT EXISTS (SELECT 1 FROM product_reviews WHERE ReviewID = p_ReviewID AND UserID = p_UserID) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'REVIEW_NOT_FOUND';
  END IF;
 
  DELETE FROM product_reviews WHERE ReviewID = p_ReviewID AND UserID = p_UserID;
  SELECT 1 AS Success;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_reviews_GetByProduct
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_reviews_GetByProduct`;
delimiter ;;
CREATE PROCEDURE `usp_reviews_GetByProduct`(IN p_ProductID varchar(36),
  IN p_Page      int,
  IN p_PageSize  int)
BEGIN
  DECLARE v_PageSize INT;
  DECLARE v_Offset   INT;
 
  SET v_PageSize = LEAST(GREATEST(IFNULL(p_PageSize, 10), 1), 50);
  SET v_Offset   = (GREATEST(IFNULL(p_Page, 1), 1) - 1) * v_PageSize;
 
  SELECT
    r.ReviewID, r.ProductID, r.UserID, u.FullName,
    r.Rating, r.`comment` AS Comment, r.CreateDate,
    COUNT(*) OVER () AS TotalCount
  FROM product_reviews r
  LEFT JOIN users u ON u.UserID = r.UserID
  WHERE r.ProductID = p_ProductID
  ORDER BY r.CreateDate DESC, r.ReviewID
  LIMIT v_PageSize OFFSET v_Offset;
 
  SELECT Rating, COUNT(*) AS Total
  FROM product_reviews
  WHERE ProductID = p_ProductID
  GROUP BY Rating
  ORDER BY Rating DESC;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_reviews_Upsert
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_reviews_Upsert`;
delimiter ;;
CREATE PROCEDURE `usp_reviews_Upsert`(IN p_ProductID varchar(36),
  IN p_UserID    varchar(36),
  IN p_Rating    int,
  IN p_Comment   text)
BEGIN
  DECLARE v_ReviewID varchar(36);
 
  IF p_Rating IS NULL OR p_Rating NOT BETWEEN 1 AND 5 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'INVALID_RATING';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM products WHERE ProductID = p_ProductID) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'PRODUCT_NOT_FOUND';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM users WHERE UserID = p_UserID) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'USER_NOT_FOUND';
  END IF;
 
  SELECT MAX(ReviewID) INTO v_ReviewID
  FROM product_reviews
  WHERE ProductID = p_ProductID AND UserID = p_UserID;
 
  IF v_ReviewID IS NULL THEN
    SET v_ReviewID = UUID();
    INSERT INTO product_reviews (ReviewID, ProductID, UserID, Rating, `comment`)
    VALUES (v_ReviewID, p_ProductID, p_UserID, p_Rating, NULLIF(TRIM(IFNULL(p_Comment, '')), ''));
  ELSE
    UPDATE product_reviews
    SET Rating = p_Rating,
        `comment` = NULLIF(TRIM(IFNULL(p_Comment, '')), ''),
        CreateDate = NOW()
    WHERE ReviewID = v_ReviewID;
  END IF;
 
  SELECT ReviewID, ProductID, UserID, Rating, `comment` AS Comment, CreateDate
  FROM product_reviews
  WHERE ReviewID = v_ReviewID;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_systemKey_GetAllGroups
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_systemKey_GetAllGroups`;
delimiter ;;
CREATE PROCEDURE `usp_systemKey_GetAllGroups`()
BEGIN
  SELECT ID, ParentID, CodeKey, CodeValue, Description, SortOrder
  FROM system_key
  WHERE IsDelete = 0
  ORDER BY ParentID, SortOrder, ID;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_systemKey_GetByParentID
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_systemKey_GetByParentID`;
delimiter ;;
CREATE PROCEDURE `usp_systemKey_GetByParentID`(IN p_ParentID int)
BEGIN
  SELECT ID, ParentID, CodeKey, CodeValue, Description, SortOrder
  FROM system_key
  WHERE ParentID = p_ParentID AND IsDelete = 0
  ORDER BY SortOrder, ID;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_users_ChangePassword
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_users_ChangePassword`;
delimiter ;;
CREATE PROCEDURE `usp_users_ChangePassword`(IN p_UserID varchar(36), IN p_NewPassword varchar(255))
BEGIN
  IF NOT EXISTS (SELECT 1 FROM users WHERE UserID = p_UserID) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'USER_NOT_FOUND';
  END IF;
  IF IFNULL(p_NewPassword, '') = '' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'PASSWORD_REQUIRED';
  END IF;
 
  UPDATE users SET Password = p_NewPassword, UpdateDate = NOW() WHERE UserID = p_UserID;
  SELECT 1 AS Success;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_users_GetByID
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_users_GetByID`;
delimiter ;;
CREATE PROCEDURE `usp_users_GetByID`(IN p_UserID varchar(36))
BEGIN
  SELECT
    UserID, FullName, UserName, Email, Phone, Address,
    (Sex + 0) AS Sex,            -- 0 = Nữ, 1 = Nam
    BonusPoints, MembershipRank, -- 1 = Thường, 2 = Vàng, 3 = VIP
    CreatedDate, UpdateDate
  FROM users
  WHERE UserID = p_UserID;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_users_Login
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_users_Login`;
delimiter ;;
CREATE PROCEDURE `usp_users_Login`(IN p_Email varchar(255))
BEGIN
  SELECT UserID, FullName, UserName, Email, Password, Phone, Address,
         (Sex + 0) AS Sex, BonusPoints, MembershipRank, CreatedDate
  FROM users
  WHERE Email = LOWER(TRIM(p_Email))
  LIMIT 1;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_users_Register
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_users_Register`;
delimiter ;;
CREATE PROCEDURE `usp_users_Register`(IN p_FullName varchar(255),
  IN p_UserName varchar(255),
  IN p_Password varchar(255),
  IN p_Email    varchar(255),
  IN p_Phone    varchar(50),
  IN p_Address  varchar(255),
  IN p_Sex      tinyint)
BEGIN
  DECLARE v_UserID varchar(36);
  DECLARE v_Email  varchar(255);
  DECLARE v_Phone  varchar(50);
  DECLARE v_User   varchar(255);
 
  SET v_Email = LOWER(TRIM(IFNULL(p_Email, '')));
  SET v_Phone = NULLIF(TRIM(IFNULL(p_Phone, '')), '');
  SET v_User  = NULLIF(TRIM(IFNULL(p_UserName, '')), '');
 
  IF v_Email = '' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'EMAIL_REQUIRED';
  END IF;
  IF TRIM(IFNULL(p_FullName, '')) = '' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'FULLNAME_REQUIRED';
  END IF;
  IF IFNULL(p_Password, '') = '' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'PASSWORD_REQUIRED';
  END IF;
  IF p_Sex IS NOT NULL AND p_Sex NOT IN (0, 1) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'INVALID_SEX';
  END IF;
 
  IF EXISTS (SELECT 1 FROM users WHERE Email = v_Email) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'EMAIL_EXISTS';
  END IF;
  IF v_Phone IS NOT NULL AND EXISTS (SELECT 1 FROM users WHERE Phone = v_Phone) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'PHONE_EXISTS';
  END IF;
  IF v_User IS NOT NULL AND EXISTS (SELECT 1 FROM users WHERE UserName = v_User) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'USERNAME_EXISTS';
  END IF;
 
  SET v_UserID = UUID();
 
  INSERT INTO users (UserID, FullName, UserName, Password, Email, Phone, Address, Sex)
  VALUES (v_UserID, TRIM(p_FullName), v_User, p_Password, v_Email, v_Phone,
          NULLIF(TRIM(IFNULL(p_Address, '')), ''), p_Sex);
 
  CALL usp_users_GetByID(v_UserID);
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for usp_users_UpdateProfile
-- ----------------------------
DROP PROCEDURE IF EXISTS `usp_users_UpdateProfile`;
delimiter ;;
CREATE PROCEDURE `usp_users_UpdateProfile`(IN p_UserID   varchar(36),
  IN p_FullName varchar(255),
  IN p_UserName varchar(255),
  IN p_Phone    varchar(50),
  IN p_Address  varchar(255),
  IN p_Sex      tinyint)
BEGIN
  DECLARE v_Phone varchar(50);
  DECLARE v_User  varchar(255);
 
  SET v_Phone = NULLIF(TRIM(IFNULL(p_Phone, '')), '');
  SET v_User  = NULLIF(TRIM(IFNULL(p_UserName, '')), '');
 
  IF NOT EXISTS (SELECT 1 FROM users WHERE UserID = p_UserID) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'USER_NOT_FOUND';
  END IF;
  IF p_Sex IS NOT NULL AND p_Sex NOT IN (0, 1) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'INVALID_SEX';
  END IF;
  IF v_Phone IS NOT NULL AND EXISTS (SELECT 1 FROM users WHERE Phone = v_Phone AND UserID <> p_UserID) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'PHONE_EXISTS';
  END IF;
  IF v_User IS NOT NULL AND EXISTS (SELECT 1 FROM users WHERE UserName = v_User AND UserID <> p_UserID) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'USERNAME_EXISTS';
  END IF;
 
  UPDATE users
  SET FullName   = IFNULL(NULLIF(TRIM(IFNULL(p_FullName, '')), ''), FullName),
      UserName   = IFNULL(v_User, UserName),
      Phone      = IFNULL(v_Phone, Phone),
      Address    = IFNULL(NULLIF(TRIM(IFNULL(p_Address, '')), ''), Address),
      Sex        = IFNULL(p_Sex, Sex),
      UpdateDate = NOW()
  WHERE UserID = p_UserID;
 
  CALL usp_users_GetByID(p_UserID);
END
;;
delimiter ;

SET FOREIGN_KEY_CHECKS = 1;
