/*
SQLyog Enterprise - MySQL GUI v8.02 RC
MySQL - 5.5.5-10.4.17-MariaDB : Database - mybook
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;

CREATE DATABASE /*!32312 IF NOT EXISTS*/`mybook` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `mybook`;

/*Table structure for table `admindata` */

DROP TABLE IF EXISTS `admindata`;

CREATE TABLE `admindata` (
  `name` varchar(100) DEFAULT NULL,
  `contact` varchar(100) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `address` varchar(100) DEFAULT NULL,
  `photo` varchar(300) DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

/*Data for the table `admindata` */

insert  into `admindata`(`name`,`contact`,`email`,`address`,`photo`) values ('Tanvi singhal','9312429575','t@gmail.com','Mahaveer Nagar','t@gmail.com_book_dsa.jpg'),('yash','9876543210','yashshrmamitcse@gmail.com','keshavpura','nophoto');

/*Table structure for table `bookorders` */

DROP TABLE IF EXISTS `bookorders`;

CREATE TABLE `bookorders` (
  `orderid` int(11) NOT NULL AUTO_INCREMENT,
  `bookid` int(11) DEFAULT NULL,
  `cartid` int(11) DEFAULT NULL,
  `amount` int(11) DEFAULT NULL,
  `order_date` date DEFAULT NULL,
  `del_date` date DEFAULT NULL,
  `del_status` int(11) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`orderid`)
) ENGINE=InnoDB AUTO_INCREMENT=148 DEFAULT CHARSET=utf8mb4;

/*Data for the table `bookorders` */

insert  into `bookorders`(`orderid`,`bookid`,`cartid`,`amount`,`order_date`,`del_date`,`del_status`,`email`) values (138,12,42,2313,'2025-02-05','2025-02-05',1,'q@gmail.com'),(139,13,50,456,'2025-02-05','2025-02-05',1,'q@gmail.com'),(140,13,50,456,'2025-02-05','2025-02-05',1,'q@gmail.com'),(141,NULL,NULL,NULL,'2025-02-05','2025-02-05',0,'q@gmail.com'),(142,NULL,NULL,NULL,'2025-02-05','2025-02-05',0,'q@gmail.com'),(143,NULL,NULL,NULL,'2025-02-05','2025-02-05',0,'q@gmail.com'),(144,NULL,NULL,NULL,'2025-02-05','2025-02-05',0,'q@gmail.com'),(145,NULL,NULL,NULL,'2025-02-05','2025-02-05',0,'q@gmail.com'),(146,NULL,NULL,NULL,'2025-02-17','2025-02-17',0,'q@gmail.com'),(147,12,42,2313,'2025-03-05','2025-03-05',0,'q@gmail.com');

/*Table structure for table `books` */

DROP TABLE IF EXISTS `books`;

CREATE TABLE `books` (
  `bookid` int(11) NOT NULL AUTO_INCREMENT,
  `book_name` varchar(200) DEFAULT NULL,
  `author` varchar(200) DEFAULT NULL,
  `book_subject` varchar(200) DEFAULT NULL,
  `publisher` varchar(100) DEFAULT NULL,
  `isbn` varchar(100) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `book_desc` text DEFAULT NULL,
  `qty` int(11) DEFAULT NULL,
  `photo` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`bookid`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4;

/*Data for the table `books` */

insert  into `books`(`bookid`,`book_name`,`author`,`book_subject`,`publisher`,`isbn`,`price`,`book_desc`,`qty`,`photo`) values (12,'Springdales','JK Rowling','English','Neelkanth','4567',2313,'good ',41,'12_ad1.jpg'),(13,'C','yash','tfhtgf','dfvbdf','6867',456,'good',11,'13_book_dsa.jpg');

/*Table structure for table `image` */

DROP TABLE IF EXISTS `image`;

CREATE TABLE `image` (
  `photo` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

/*Data for the table `image` */

insert  into `image`(`photo`) values (NULL),(NULL);

/*Table structure for table `logindata` */

DROP TABLE IF EXISTS `logindata`;

CREATE TABLE `logindata` (
  `username` varchar(100) NOT NULL,
  `passwd` varchar(100) DEFAULT NULL,
  `usertype` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

/*Data for the table `logindata` */

insert  into `logindata`(`username`,`passwd`,`usertype`) values ('q@gmail.com','11','user'),('t@gmail.com','11','admin'),('yashshrmamitcse@gmail.com','11','admin');

/*Table structure for table `mycart` */

DROP TABLE IF EXISTS `mycart`;

CREATE TABLE `mycart` (
  `cartid` int(11) NOT NULL AUTO_INCREMENT,
  `bookid` int(11) DEFAULT NULL,
  `booking_date` date DEFAULT NULL,
  `order_status` int(11) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`cartid`)
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8mb4;

/*Data for the table `mycart` */

insert  into `mycart`(`cartid`,`bookid`,`booking_date`,`order_status`,`email`) values (42,12,'2025-02-05',0,'q@gmail.com'),(43,13,'2025-02-05',0,'q@gmail.com'),(45,12,'2025-02-05',0,'q@gmail.com'),(46,12,'2025-02-05',0,'q@gmail.com'),(47,12,'2025-02-05',0,'q@gmail.com'),(48,12,'2025-02-05',0,'q@gmail.com'),(49,12,'2025-02-05',0,'q@gmail.com'),(50,13,'2025-02-05',0,'q@gmail.com'),(51,12,'2025-02-05',0,'q@gmail.com'),(52,12,'2025-02-05',0,'q@gmail.com'),(53,12,'2025-02-17',0,'q@gmail.com'),(54,12,'2025-02-17',0,'q@gmail.com'),(55,12,'2025-03-05',0,'q@gmail.com'),(56,12,'2025-03-05',0,'q@gmail.com'),(57,12,'2025-03-05',0,'q@gmail.com');

/*Table structure for table `userdata` */

DROP TABLE IF EXISTS `userdata`;

CREATE TABLE `userdata` (
  `name` varchar(100) DEFAULT NULL,
  `address` varchar(200) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `state` varchar(100) DEFAULT NULL,
  `pin` varchar(100) DEFAULT NULL,
  `mobile_no` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `photo` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

/*Data for the table `userdata` */

insert  into `userdata`(`name`,`address`,`city`,`state`,`pin`,`mobile_no`,`email`,`photo`) values ('s','dadbahri','rajsthan','kota','324009','9087654321','q@gmail.com','q@gmail.com_ad1.jpg');

/*Table structure for table `cart` */

DROP TABLE IF EXISTS `cart`;

/*!50001 DROP VIEW IF EXISTS `cart` */;
/*!50001 DROP TABLE IF EXISTS `cart` */;

/*!50001 CREATE TABLE `cart` (
  `bookid` int(11) NOT NULL,
  `book_name` varchar(200) DEFAULT NULL,
  `author` varchar(200) DEFAULT NULL,
  `book_subject` varchar(200) DEFAULT NULL,
  `publisher` varchar(100) DEFAULT NULL,
  `isbn` varchar(100) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `cartid` int(11) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `booking_date` date DEFAULT NULL,
  `order_status` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 */;

/*Table structure for table `myorders` */

DROP TABLE IF EXISTS `myorders`;

/*!50001 DROP VIEW IF EXISTS `myorders` */;
/*!50001 DROP TABLE IF EXISTS `myorders` */;

/*!50001 CREATE TABLE `myorders` (
  `bookid` int(11) NOT NULL,
  `book_name` varchar(200) DEFAULT NULL,
  `author` varchar(200) DEFAULT NULL,
  `book_subject` varchar(200) DEFAULT NULL,
  `publisher` varchar(100) DEFAULT NULL,
  `isbn` varchar(100) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `book_desc` text DEFAULT NULL,
  `orderid` int(11) NOT NULL,
  `order_date` date DEFAULT NULL,
  `del_date` date DEFAULT NULL,
  `del_status` int(11) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 */;

/*View structure for view cart */

/*!50001 DROP TABLE IF EXISTS `cart` */;
/*!50001 DROP VIEW IF EXISTS `cart` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `cart` AS (select `books`.`bookid` AS `bookid`,`books`.`book_name` AS `book_name`,`books`.`author` AS `author`,`books`.`book_subject` AS `book_subject`,`books`.`publisher` AS `publisher`,`books`.`isbn` AS `isbn`,`books`.`price` AS `price`,`mycart`.`cartid` AS `cartid`,`mycart`.`email` AS `email`,`mycart`.`booking_date` AS `booking_date`,`mycart`.`order_status` AS `order_status` from (`books` join `mycart` on(`books`.`bookid` = `mycart`.`bookid`))) */;

/*View structure for view myorders */

/*!50001 DROP TABLE IF EXISTS `myorders` */;
/*!50001 DROP VIEW IF EXISTS `myorders` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `myorders` AS (select `books`.`bookid` AS `bookid`,`books`.`book_name` AS `book_name`,`books`.`author` AS `author`,`books`.`book_subject` AS `book_subject`,`books`.`publisher` AS `publisher`,`books`.`isbn` AS `isbn`,`books`.`price` AS `price`,`books`.`book_desc` AS `book_desc`,`bookorders`.`orderid` AS `orderid`,`bookorders`.`order_date` AS `order_date`,`bookorders`.`del_date` AS `del_date`,`bookorders`.`del_status` AS `del_status`,`bookorders`.`email` AS `email` from (`books` join `bookorders` on(`books`.`bookid` = `bookorders`.`bookid`))) */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
