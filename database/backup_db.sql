CREATE DATABASE  IF NOT EXISTS `techgaming` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `techgaming`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: techgaming
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `chitiethoadon`
--

DROP TABLE IF EXISTS `chitiethoadon`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chitiethoadon` (
  `maHD` varchar(20) NOT NULL,
  `maSP` varchar(20) NOT NULL,
  `soLuong` int(11) NOT NULL CHECK (`soLuong` > 0),
  `donGia` decimal(15,0) NOT NULL CHECK (`donGia` >= 0),
  `thanhTien` decimal(15,0) NOT NULL CHECK (`thanhTien` >= 0),
  PRIMARY KEY (`maHD`,`maSP`),
  KEY `maSP` (`maSP`),
  CONSTRAINT `chitiethoadon_ibfk_1` FOREIGN KEY (`maHD`) REFERENCES `hoadon` (`maHD`) ON DELETE CASCADE,
  CONSTRAINT `chitiethoadon_ibfk_2` FOREIGN KEY (`maSP`) REFERENCES `sanpham` (`maSP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chitiethoadon`
--

LOCK TABLES `chitiethoadon` WRITE;
/*!40000 ALTER TABLE `chitiethoadon` DISABLE KEYS */;
INSERT INTO `chitiethoadon` VALUES ('HD001','SP001',2,20000000,40000000),('HD001','SP003',2,100000,200000),('HD002','SP001',1,20000000,20000000),('HD003','SP001',1,20000000,20000000),('HD1794822713665','SP005',1,200000,200000),('HD1794822730440','SP005',1,200000,200000),('HD1794822748881','SP003',1,100000,100000),('HD1794822748881','SP005',2,200000,400000),('HD1796020102090','SP003',1,100000,100000),('HD1796020102090','SP004',1,1500000,1500000),('HD1796020908165','SP003',1,100000,100000),('HD1796020908165','SP004',1,1500000,1500000),('HD1796020911293','SP003',1,100000,100000),('HD1796020911293','SP004',1,1500000,1500000),('HD1796020919239','SP003',1,100000,100000),('HD1796020919239','SP004',1,1500000,1500000),('HD1796020935698','SP003',4,100000,400000),('HD1796020935698','SP004',4,1500000,6000000),('HD1796020995189','SP003',4,100000,400000),('HD1796020995189','SP004',4,1500000,6000000),('HD1796021041245','SP003',4,100000,400000),('HD1796021041245','SP004',4,1500000,6000000),('HD1796021043117','SP003',4,100000,400000),('HD1796021043117','SP004',4,1500000,6000000),('HD1796021204417','SP003',2,100000,200000),('HD1796021204417','SP005',1,200000,200000),('HD1796021468484','SP003',2,100000,200000),('HD1796021468484','SP005',1,200000,200000),('HD1796021483780','SP003',1,100000,100000),('HD1796021483780','SP005',1,200000,200000),('HD1796021494712','SP003',3,100000,300000),('HD1796021743702','SP003',1,100000,100000),('HD1796021743702','SP005',1,200000,200000),('HD1796021992304','SP003',1,100000,100000),('HD1796021992304','SP005',1,200000,200000),('HD1796022085539','SP003',1,100000,100000),('HD1796022085539','SP005',1,200000,200000),('HD1796022194947','SP003',1,100000,100000),('HD1796022194947','SP005',1,200000,200000),('HD1796022301614','SP003',1,100000,100000),('HD1796022301614','SP005',1,200000,200000),('HD1796022427686','SP003',1,100000,100000),('HD1796022427686','SP005',1,200000,200000),('HD1796022548108','SP003',1,100000,100000),('HD1796022548108','SP005',1,200000,200000),('HD1796022571461','SP002',1,500000,500000),('HD1796022571461','SP003',1,100000,100000),('HD1796022584000','SP002',1,500000,500000),('HD1796022584000','SP003',1,100000,100000),('HD1796023066447','SP002',1,500000,500000),('HD1796023066447','SP003',1,100000,100000),('HD1796023101138','SP003',3,100000,300000),('HD1796023101138','SP005',3,200000,600000),('HD1796023431941','SP003',1,100000,100000),('HD1796023431941','SP005',1,200000,200000),('HD1796024847364','SP004',1,1500000,1500000),('HD1796624929402','SP004',1,1500000,1500000);
/*!40000 ALTER TABLE `chitiethoadon` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hoadon`
--

DROP TABLE IF EXISTS `hoadon`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hoadon` (
  `maHD` varchar(20) NOT NULL,
  `ngayLap` datetime NOT NULL,
  `tongTien` decimal(15,0) NOT NULL CHECK (`tongTien` >= 0),
  `chietKhau` decimal(15,0) DEFAULT 0 CHECK (`chietKhau` >= 0 and `chietKhau` <= `tongTien`),
  `maKH` varchar(20) DEFAULT NULL,
  `maND` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`maHD`),
  KEY `maKH` (`maKH`),
  KEY `maND` (`maND`),
  CONSTRAINT `hoadon_ibfk_1` FOREIGN KEY (`maKH`) REFERENCES `khachhang` (`maKH`),
  CONSTRAINT `hoadon_ibfk_2` FOREIGN KEY (`maND`) REFERENCES `nguoidung` (`maND`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hoadon`
--

LOCK TABLES `hoadon` WRITE;
/*!40000 ALTER TABLE `hoadon` DISABLE KEYS */;
INSERT INTO `hoadon` VALUES ('HD001','2026-10-19 00:38:00',40200000,2010000,'KH002','NV001'),('HD002','2026-10-19 00:38:25',20000000,4000000,'KH002','NV001'),('HD003','2026-10-19 00:38:40',20000000,4000000,'KH002','NV001'),('HD1794822713665','2026-11-16 16:51:53',200000,0,NULL,'NV001'),('HD1794822730440','2026-11-16 16:52:10',200000,0,NULL,'NV001'),('HD1794822748881','2026-11-16 16:52:28',500000,25000,'KH001','NV001'),('HD1796020102090','2026-11-30 13:28:22',1600000,0,NULL,'NV001'),('HD1796020908165','2026-11-30 13:41:48',1600000,0,NULL,'NV001'),('HD1796020911293','2026-11-30 13:41:51',1600000,0,NULL,'NV001'),('HD1796020919239','2026-11-30 13:41:59',1600000,0,NULL,'NV001'),('HD1796020935698','2026-11-30 13:42:15',6400000,0,NULL,'AD001'),('HD1796020995189','2026-11-30 13:43:15',6400000,0,NULL,'AD001'),('HD1796021041245','2026-11-30 13:44:01',6400000,0,NULL,'AD001'),('HD1796021043117','2026-11-30 13:44:03',6400000,0,NULL,'AD001'),('HD1796021204417','2026-11-30 13:46:44',400000,0,NULL,'AD001'),('HD1796021468484','2026-11-30 13:51:08',400000,0,NULL,'AD001'),('HD1796021483780','2026-11-30 13:51:23',300000,0,NULL,'AD001'),('HD1796021494712','2026-11-30 13:51:34',300000,0,NULL,'AD001'),('HD1796021743702','2026-11-30 13:55:43',300000,0,NULL,'AD001'),('HD1796021992304','2026-11-30 13:59:52',300000,0,NULL,'AD001'),('HD1796022085539','2026-11-30 14:01:25',300000,0,NULL,'AD001'),('HD1796022194947','2026-11-30 14:03:14',300000,0,NULL,'AD001'),('HD1796022301614','2026-11-30 14:05:01',300000,0,NULL,'AD001'),('HD1796022427686','2026-11-30 14:07:07',300000,0,NULL,'AD001'),('HD1796022548108','2026-11-30 14:09:08',300000,0,NULL,'AD001'),('HD1796022571461','2026-11-30 14:09:31',600000,0,NULL,'AD001'),('HD1796022584000','2026-11-30 14:09:44',600000,0,NULL,'AD001'),('HD1796023066447','2026-11-30 14:17:46',600000,0,NULL,'AD001'),('HD1796023101138','2026-11-30 14:18:21',900000,0,NULL,'AD001'),('HD1796023431941','2026-11-30 14:23:51',300000,60000,'KH003','AD001'),('HD1796024847364','2026-11-30 14:47:27',1500000,0,NULL,'AD001'),('HD1796624929402','2026-12-07 13:28:49',1500000,0,NULL,'AD001');
/*!40000 ALTER TABLE `hoadon` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `khachhang`
--

DROP TABLE IF EXISTS `khachhang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `khachhang` (
  `maKH` varchar(20) NOT NULL,
  `tenKH` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `sdt` varchar(15) NOT NULL,
  `diemTichLuy` int(11) DEFAULT 0 CHECK (`diemTichLuy` >= 0),
  `hangThe` varchar(20) DEFAULT 'Superstring' CHECK (`hangThe` in ('Superstring','Singularity')),
  `ngayDangKy` date NOT NULL,
  PRIMARY KEY (`maKH`),
  UNIQUE KEY `sdt` (`sdt`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `khachhang`
--

LOCK TABLES `khachhang` WRITE;
/*!40000 ALTER TABLE `khachhang` DISABLE KEYS */;
INSERT INTO `khachhang` VALUES ('KH001','Lê Văn Cao','0901234567',10475,'Superstring','2024-01-01'),('KH002','Phạm Thị Dung','0912345678',115190,'Singularity','2024-02-01'),('KH003','Hoàng Văn Phúc','0923456789',100240,'Singularity','2024-03-01');
/*!40000 ALTER TABLE `khachhang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nguoidung`
--

DROP TABLE IF EXISTS `nguoidung`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nguoidung` (
  `maND` varchar(20) NOT NULL,
  `ten` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `matKhau` varchar(255) NOT NULL,
  `vaiTro` varchar(20) NOT NULL CHECK (`vaiTro` in ('Admin','BanHang','KyThuat')),
  PRIMARY KEY (`maND`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nguoidung`
--

LOCK TABLES `nguoidung` WRITE;
/*!40000 ALTER TABLE `nguoidung` DISABLE KEYS */;
INSERT INTO `nguoidung` VALUES ('AD001','Quản trị viên','123456','Admin'),('NV001','Nguyễn Văn Lâm','123456','BanHang'),('NV002','Trần Thị Thùy','123456','KyThuat');
/*!40000 ALTER TABLE `nguoidung` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `phieubaohanh`
--

DROP TABLE IF EXISTS `phieubaohanh`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `phieubaohanh` (
  `maPhieu` varchar(20) NOT NULL,
  `ngayTiepNhan` datetime NOT NULL,
  `moTaLoi` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `trangThai` varchar(30) NOT NULL CHECK (`trangThai` in ('ChoXuLy','DangSua','DaXong','TuChoi')),
  `maSP` varchar(20) DEFAULT NULL,
  `maNVKT` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`maPhieu`),
  KEY `maSP` (`maSP`),
  KEY `maNVKT` (`maNVKT`),
  CONSTRAINT `phieubaohanh_ibfk_1` FOREIGN KEY (`maSP`) REFERENCES `sanphamvatly` (`maSP`),
  CONSTRAINT `phieubaohanh_ibfk_2` FOREIGN KEY (`maNVKT`) REFERENCES `nguoidung` (`maND`),
  CONSTRAINT `CONSTRAINT_1` CHECK (`trangThai` <> 'TuChoi' or `moTaLoi` is not null)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phieubaohanh`
--

LOCK TABLES `phieubaohanh` WRITE;
/*!40000 ALTER TABLE `phieubaohanh` DISABLE KEYS */;
/*!40000 ALTER TABLE `phieubaohanh` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sanpham`
--

DROP TABLE IF EXISTS `sanpham`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sanpham` (
  `maSP` varchar(20) NOT NULL,
  `tenSP` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `loaiSP` varchar(20) NOT NULL CHECK (`loaiSP` in ('VatLy','So')),
  `gia` decimal(15,0) NOT NULL CHECK (`gia` >= 0),
  `soLuongTon` int(11) DEFAULT 0 CHECK (`soLuongTon` >= 0),
  `hinhAnh` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`maSP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sanpham`
--

LOCK TABLES `sanpham` WRITE;
/*!40000 ALTER TABLE `sanpham` DISABLE KEYS */;
INSERT INTO `sanpham` VALUES ('SP001','Laptop Acer Nitro 5','VatLy',20000000,6,'/uploads/acer_nitro_5.jpg'),('SP002','Chuột Logitech G102','VatLy',500000,47,'/uploads/chuot_logitech.jpg'),('SP003','Thẻ Garena 100K','So',100000,55,'/uploads/the_garena.png'),('SP004','Tai nghe HyperX','VatLy',1500000,48,'/uploads/tainghe_hyperx.jpg'),('SP005','Thẻ Steam 200K','So',200000,62,'/uploads/thesteam_200k.jpg'),('SP006','Laptop Lenovo LOQ 2026','VatLy',25000000,10,'/uploads/Lenovo_LOQ.jpg');
/*!40000 ALTER TABLE `sanpham` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sanphamso`
--

DROP TABLE IF EXISTS `sanphamso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sanphamso` (
  `maSP` varchar(20) NOT NULL,
  `maThe` varchar(50) NOT NULL,
  `nhaPhatHanh` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `ngayHetHan` date DEFAULT NULL,
  PRIMARY KEY (`maSP`),
  UNIQUE KEY `maThe` (`maThe`),
  CONSTRAINT `sanphamso_ibfk_1` FOREIGN KEY (`maSP`) REFERENCES `sanpham` (`maSP`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sanphamso`
--

LOCK TABLES `sanphamso` WRITE;
/*!40000 ALTER TABLE `sanphamso` DISABLE KEYS */;
/*!40000 ALTER TABLE `sanphamso` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sanphamvatly`
--

DROP TABLE IF EXISTS `sanphamvatly`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sanphamvatly` (
  `maSP` varchar(20) NOT NULL,
  `imei` varchar(30) NOT NULL,
  `thoiHanBH` int(11) DEFAULT NULL CHECK (`thoiHanBH` > 0),
  `hangSX` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  PRIMARY KEY (`maSP`),
  UNIQUE KEY `imei` (`imei`),
  CONSTRAINT `sanphamvatly_ibfk_1` FOREIGN KEY (`maSP`) REFERENCES `sanpham` (`maSP`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sanphamvatly`
--

LOCK TABLES `sanphamvatly` WRITE;
/*!40000 ALTER TABLE `sanphamvatly` DISABLE KEYS */;
INSERT INTO `sanphamvatly` VALUES ('SP001','IMEI-ACER-001',24,'Acer'),('SP002','IMEI-LOGI-001',12,'Logitech'),('SP004','IMEI-HYPX-001',12,'HyperX');
/*!40000 ALTER TABLE `sanphamvatly` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-07 13:42:30
CREATE DATABASE  IF NOT EXISTS `qldt` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `qldt`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: qldt
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `dienthoai`
--

DROP TABLE IF EXISTS `dienthoai`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dienthoai` (
  `Ma` varchar(15) NOT NULL,
  `Ten` varchar(100) NOT NULL,
  `Soluong` int(11) NOT NULL,
  `Dongia` double NOT NULL,
  PRIMARY KEY (`Ma`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dienthoai`
--

LOCK TABLES `dienthoai` WRITE;
/*!40000 ALTER TABLE `dienthoai` DISABLE KEYS */;
INSERT INTO `dienthoai` VALUES ('DT01','Redmi Turbo 4',10,7000000),('DT03','Xiaomi 14',20,18000000),('DT04','REDMI TURBO 5 MAX',20,10000000),('DT05','REDMI TURBO 5 MAX',20,10000000);
/*!40000 ALTER TABLE `dienthoai` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-07 13:42:30
