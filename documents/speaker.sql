-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.30 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.1.0.6537
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for speaker
DROP DATABASE IF EXISTS `speaker`;
CREATE DATABASE IF NOT EXISTS `speaker` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `speaker`;

-- Dumping structure for table speaker.announce_attach_file
DROP TABLE IF EXISTS `announce_attach_file`;
CREATE TABLE IF NOT EXISTS `announce_attach_file` (
  `announceId` int unsigned NOT NULL COMMENT 'pk attachTitle tbl',
  `attachFilePath` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'ไฟล์ที่แนบประกาศ',
  PRIMARY KEY (`announceId`,`attachFilePath`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speaker.announce_attach_file: ~2 rows (approximately)
DELETE FROM `announce_attach_file`;
INSERT INTO `announce_attach_file` (`announceId`, `attachFilePath`) VALUES
	(1, 'images/announce_attach_file/f_6a55bf10afbb75.09429812.pdf'),
	(2, 'images/announce_attach_file/f_6a55bf4aab92b4.80924077.pdf');

-- Dumping structure for table speaker.announce_status
DROP TABLE IF EXISTS `announce_status`;
CREATE TABLE IF NOT EXISTS `announce_status` (
  `announceStatusId` tinyint unsigned NOT NULL COMMENT 'Id',
  `announceStatusDescription` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Description',
  PRIMARY KEY (`announceStatusId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speaker.announce_status: ~2 rows (approximately)
DELETE FROM `announce_status`;
INSERT INTO `announce_status` (`announceStatusId`, `announceStatusDescription`) VALUES
	(0, 'ยกเลิกประกาศ'),
	(1, 'ประกาศ');

-- Dumping structure for table speaker.announce_title
DROP TABLE IF EXISTS `announce_title`;
CREATE TABLE IF NOT EXISTS `announce_title` (
  `announceId` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'auto run Id',
  `announceTitle` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'ชื่อเรื่อง',
  `phone` char(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'ผู้ประกาศ pk of staff table with phone field',
  `announceContents` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'เนื้อหา',
  `announceCratedDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันประกาศ',
  `announceStatusId` tinyint unsigned NOT NULL DEFAULT '1' COMMENT 'สถานะ 0= ยกเลิก 1=ประกาศ online',
  PRIMARY KEY (`announceId`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speaker.announce_title: ~6 rows (approximately)
DELETE FROM `announce_title`;
INSERT INTO `announce_title` (`announceId`, `announceTitle`, `phone`, `announceContents`, `announceCratedDate`, `announceStatusId`) VALUES
	(1, 'ปูติน ส่งสารถึง ร.10 เสียใจเหตุเพลิงไหม้โรงเบียร์ หวังคนเจ็บฟื้นตัวโดยเร็ว... อ่านข่าวต้นฉบับได้ที่ : https://www.matichon.co.th/foreign/news_5806566', '0801745564', 'ปูติน ส่งสารถึง ร.10 เสียใจเหตุเพลิงไหม้โรงเบียร์ หวังคนเจ็บฟื้นตัวโดยเร็ว\nสถานเอกอัครราชทูตรัสเซียประจำประเทศไทย โพสต์เฟซบุ๊กในวันที่ 15 กรกฎาคม ว่า นายวลาดีมีร์ ปูติน ประธานาธิบดีแห่งสหพันธรัฐรัสเซีย ได้ส่งสารแสดงความเสียใจต่อเหตุการณ์เพลิงไหม้ถึงพระบาทสมเด็จพระวชิรเกล้าเจ้าอยู่หัว เมื่อวันที่ 13 กรกฎาคม 2569  ความว่า... อ่านข่าวต้นฉบับได้ที่ : https://www.matichon.co.th/foreign/news_5806566', '2026-07-14 11:46:08', 1),
	(2, 'ทดสอบประกาศ ....', '0801745564', 'เนื้อหาทดสอบสำหรับ Postman เนื้อหาทดสอบสำหรับ Postman', '2026-07-14 11:47:06', 0),
	(3, 'testtest', '0801745564', 'contentssssssfdfdfasf  fdfdsafafasfda', '2026-07-15 12:09:08', 0),
	(4, 'สำนักงาน', '0801745564', 'สถานที่หน่วยงาน >>> เครือข่ายวิสาหกิจชุมชนเกษตรกรรมยั่งยืนน้ำอ้อม 82 หมู่ 10 บ้านศิริพัฒนา ตำบลน้ำอ้อม อำเภอค้อวัง จังหวัดยโสธร 35160.โทรศัพท์ : 045-756980, มือถือ : 0862644031, 0924626955,', '2026-07-16 11:24:42', 1),
	(5, 'ยอดเหยื่อเซ่นดินไหวเวเนฯ พุ่งเฉียด 5 พัน กู้ภัย-ญาติลุยค้นหาร่างต่อ อีกกว่า 2 หมื่นยังไร้บ้าน... อ่านข่าวต้นฉบับได้ที่', '0801745564', 'จำนวนผู้เสียชีวิตจากเหตุแผ่นดินไหวรุนแรงสองครั้งซ้อนเขย่าประเทศเวเนซุเอลาเมื่อ 3 สัปดาห์ก่อน เพิ่มขึ้นเป็น 4,829 รายแล้ว จากการเปิดเผยความคืบหน้าของภัยพิบัติร้ายแรงดังกล่าวโดยนายฮอร์เก โรดริเกซ ประธานสภาแห่งชาติเวเนซุเอลา เมื่อวันที่ 15 กรกฎาคม ซึ่งระบุเพิ่มเติมว่าสำหรับผู้ได้รับบาดเจ็บจากเหตุแผ่นดินไหวครั้งนี้มีรวม 16,740 ราย แต่ส่วนใหญ่ได้รับอนุญาตให้กลับบ้านได้แล้ว... ธรณีพิบัติภัยครั้งนี้ยังส่งผลให้ชาวเวเนซุเอลาอย่างน้อย 20,857 คน ต้องไร้ที่อยู่อาศัย โดยพวกเขาเหล่านี้ยังต้องอาศัยกันอยู่อย่างแออัดในค่ายพักพิง หลายแห่งขาดแคลน้ำและระบบสุขาภิบาลที่เหมาะสม\n\nด้านเจ้าหน้าที่กู้ภัยและญาติของผู้เสียชีวิตในรัฐลาไกวรา ตั้งอยู่ทางตอนเหนือของกรุงการากัส ซึ่งเป็นพื้นที่ที่ได้รับผลกระทบหนักที่สุด ยังคงเร่งค้นหาร่างของผู้ที่ถูกฝังอยู่ใต้ซากปรักหักพังของอาคารต่างๆ ที่กองทับถมกันอยู่ต่อไป แม้จะผ่านมา 3 สัปดาห์แล้วนับตั้งแต่เกิดแผ่นดินไหวขนาด 7.2 และ 7.5 แมกนิจูด สั่นสะเทือนประเทศเมื่อวันที่ 24 มิถุนายน... อ่านข่าวต้นฉบับได้ที่', '2026-07-16 13:05:04', 1),
	(6, 'แคนาดา เผชิญไฟป่า ดันโตรอนโต ผงาดเมืองคุณภาพอากาศแย่สุดโลก เตือนเสี่ยงด้านสุขภาพ... อ่านข่าวต้นฉบับได้ที่', '0801745564', 'แคนาดา เผชิญไฟป่า ดันโตรอนโต ผงาดเมืองคุณภาพอากาศแย่สุดโลก เตือนเสี่ยงด้านสุขภาพ\nคุณภาพอากาศของเมืองโตรอนโต เมืองใหญ่ที่สุดของแคนาดา ติดอันดับแย่ที่สุดในบรรดาเมืองใหญ่ของโลกในวันพุธ(15 ก.ค.) จากการจัดอันดับของ IQAir บริษัทเทคโนโลยีด้านคุณภาพอากาศจากสวิตเซอร์แลนด์ เนื่องจากควันไฟจากเหตุไฟป่าทางตะวันตกเฉียงเหนือของรัฐออนแทรีโอ แผ่ปกคลุมท้องฟ้าและลุกลามไปยังทางตะวันออกเฉียงเหนือของสหรัฐอเมริกา จนเป็นผลให้มีการออกคำเตือนด้านสุขภาพและให้ประชาชนจำกัดกิจกรรมกลางแจ้ง... อ่านข่าวต้นฉบับได้ที่ : https://www.matichon.co.th/foreign/news_5808200', '2026-07-16 13:06:20', 1);

-- Dumping structure for table speaker.details
DROP TABLE IF EXISTS `details`;
CREATE TABLE IF NOT EXISTS `details` (
  `autId` int unsigned NOT NULL AUTO_INCREMENT,
  `transactId` int unsigned NOT NULL,
  `goodsId` char(5) COLLATE utf8mb4_unicode_ci NOT NULL,
  `goodsName` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `goodsDescript` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `unitId` tinyint unsigned NOT NULL DEFAULT '1',
  `unitName` varchar(250) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ppu` decimal(20,2) unsigned NOT NULL DEFAULT '0.00',
  `amt` tinyint unsigned NOT NULL DEFAULT '1',
  `total` decimal(20,6) unsigned NOT NULL DEFAULT '0.000000',
  PRIMARY KEY (`autId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speaker.details: ~0 rows (approximately)
DELETE FROM `details`;

-- Dumping structure for table speaker.goods
DROP TABLE IF EXISTS `goods`;
CREATE TABLE IF NOT EXISTS `goods` (
  `goodsId` char(5) COLLATE utf8mb4_unicode_ci NOT NULL,
  `goodsName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `goodsDescript` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `unitId` tinyint unsigned NOT NULL DEFAULT '1',
  `ppu` decimal(20,2) unsigned NOT NULL DEFAULT '0.00',
  `statusId` tinyint unsigned NOT NULL DEFAULT '1',
  `createdDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updaedDate` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`goodsId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speaker.goods: ~0 rows (approximately)
DELETE FROM `goods`;

-- Dumping structure for table speaker.goods_image
DROP TABLE IF EXISTS `goods_image`;
CREATE TABLE IF NOT EXISTS `goods_image` (
  `goodsId` char(5) COLLATE utf8mb4_unicode_ci NOT NULL,
  `goodsImageFile` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`goodsId`,`goodsImageFile`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speaker.goods_image: ~0 rows (approximately)
DELETE FROM `goods_image`;

-- Dumping structure for table speaker.header
DROP TABLE IF EXISTS `header`;
CREATE TABLE IF NOT EXISTS `header` (
  `transactId` int unsigned NOT NULL AUTO_INCREMENT,
  `createdDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `shopName` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'KWANNAMOM',
  `staffPhone` char(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0801745564',
  `customerName` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `totalRecord` int unsigned NOT NULL DEFAULT '1',
  `totalItem` int unsigned NOT NULL DEFAULT '0',
  `totalPrice` decimal(20,2) unsigned NOT NULL DEFAULT '0.00',
  `totalDiscount` decimal(20,2) unsigned NOT NULL DEFAULT '0.00',
  `notes` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `statusId` tinyint NOT NULL DEFAULT '1' COMMENT '1=Normal, 2=Cancel',
  PRIMARY KEY (`transactId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speaker.header: ~0 rows (approximately)
DELETE FROM `header`;

-- Dumping structure for table speaker.staff
DROP TABLE IF EXISTS `staff`;
CREATE TABLE IF NOT EXISTS `staff` (
  `phone` char(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'pk ด้วยเบอร์โทรศัพท์',
  `firstName` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'ชื่อ',
  `lastName` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'สกุล',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'รหัสผ่าน',
  `createdDateAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedDateAt` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `staffStatusId` tinyint unsigned NOT NULL DEFAULT '1' COMMENT 'สถานะ 0=ยกเลิก, 1=ปกติ',
  `imageFilePath` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`phone`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speaker.staff: ~0 rows (approximately)
DELETE FROM `staff`;
INSERT INTO `staff` (`phone`, `firstName`, `lastName`, `password`, `createdDateAt`, `updatedDateAt`, `staffStatusId`, `imageFilePath`) VALUES
	('0801745564', 'สุบิน', 'จันทะสิงห์', '$2y$10$qtXz9eRH0GkIaZUfRxiowuswfODGRppWOntU7vpT2iSb/nr7p10wy', '2026-07-14 10:34:16', '2026-07-16 14:28:46', 1, 'images/staff_image_file_path/f_6a55bd0f8e2599.00259478.jpg');

-- Dumping structure for table speaker.staff_status
DROP TABLE IF EXISTS `staff_status`;
CREATE TABLE IF NOT EXISTS `staff_status` (
  `staffStatusId` tinyint unsigned NOT NULL,
  `staffStatusDescription` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`staffStatusId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speaker.staff_status: ~2 rows (approximately)
DELETE FROM `staff_status`;
INSERT INTO `staff_status` (`staffStatusId`, `staffStatusDescription`) VALUES
	(0, 'ยกเลิก'),
	(1, 'ปกติ');

-- Dumping structure for table speaker.units
DROP TABLE IF EXISTS `units`;
CREATE TABLE IF NOT EXISTS `units` (
  `unitId` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `unitName` varchar(250) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`unitId`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table speaker.units: ~0 rows (approximately)
DELETE FROM `units`;
INSERT INTO `units` (`unitId`, `unitName`) VALUES
	(1, 'PCK/KG'),
	(2, 'PCK/2KG'),
	(3, 'PCK/5KG'),
	(4, 'BAG20'),
	(5, 'BAG50');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
