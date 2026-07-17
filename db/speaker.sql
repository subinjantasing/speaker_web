/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

DROP DATABASE IF EXISTS `speaker`;
CREATE DATABASE IF NOT EXISTS `speaker` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `speaker`;

DROP TABLE IF EXISTS `announce_attach_file`;
CREATE TABLE IF NOT EXISTS `announce_attach_file` (
  `announceId` int unsigned NOT NULL COMMENT 'pk attachTitle tbl',
  `attachFilePath` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'ไฟล์ที่แนบประกาศ',
  PRIMARY KEY (`announceId`,`attachFilePath`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DELETE FROM `announce_attach_file`;

DROP TABLE IF EXISTS `announce_status`;
CREATE TABLE IF NOT EXISTS `announce_status` (
  `announceStatusId` tinyint unsigned NOT NULL COMMENT 'Id',
  `announceStatusDescription` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Description',
  PRIMARY KEY (`announceStatusId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DELETE FROM `announce_status`;
INSERT INTO `announce_status` (`announceStatusId`, `announceStatusDescription`) VALUES
	(0, 'ยกเลิกประกาศ'),
	(1, 'ประกาศ');

DROP TABLE IF EXISTS `announce_title`;
CREATE TABLE IF NOT EXISTS `announce_title` (
  `announceId` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'auto run Id',
  `announceTitle` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'ชื่อเรื่อง',
  `phone` char(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'ผู้ประกาศ pk of staff table with phone field',
  `announceContents` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'เนื้อหา',
  `announceCratedDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'วันประกาศ',
  `announceStatusId` tinyint unsigned NOT NULL DEFAULT '1' COMMENT 'สถานะ 0= ยกเลิก 1=ประกาศ online',
  PRIMARY KEY (`announceId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DELETE FROM `announce_title`;

DROP TABLE IF EXISTS `staff`;
CREATE TABLE IF NOT EXISTS `staff` (
  `phone` char(10) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'pk ด้วยเบอร์โทรศัพท์',
  `firstName` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'ชื่อ',
  `lastName` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'สกุล',
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'รหัสผ่าน',
  `createdDateAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedDateAt` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `staffStatusId` tinyint unsigned NOT NULL DEFAULT '1' COMMENT 'สถานะ 0=ยกเลิก, 1=ปกติ',
  `imageFilePath` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`phone`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DELETE FROM `staff`;

DROP TABLE IF EXISTS `staff_status`;
CREATE TABLE IF NOT EXISTS `staff_status` (
  `staffStatusId` tinyint unsigned NOT NULL,
  `staffStatusDescription` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`staffStatusId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DELETE FROM `staff_status`;
INSERT INTO `staff_status` (`staffStatusId`, `staffStatusDescription`) VALUES
	(0, 'ยกเลิก'),
	(1, 'ปกติ');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
