/*
 Navicat Premium Dump SQL

 Source Server         : local
 Source Server Type    : MySQL
 Source Server Version : 80039 (8.0.39)
 Source Host           : localhost:3306
 Source Schema         : dims

 Target Server Type    : MySQL
 Target Server Version : 80039 (8.0.39)
 File Encoding         : 65001

 Date: 24/02/2025 16:47:21
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for admin
-- ----------------------------
DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin`  (
  `Ano` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Aname` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Asex` bit(1) NOT NULL DEFAULT b'1',
  `Aage` smallint NOT NULL,
  `Apwd` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '00000000',
  PRIMARY KEY (`Ano`) USING BTREE,
  CONSTRAINT `admin_chk_1` CHECK (`Aage` >= 0)
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin
-- ----------------------------
INSERT INTO `admin` VALUES ('admin0001', '李勇', b'1', 25, 'admin0001');
INSERT INTO `admin` VALUES ('admin0002', '刘晨', b'0', 28, 'admin0002');
INSERT INTO `admin` VALUES ('admin0003', '王敏', b'0', 24, 'admin0003');
INSERT INTO `admin` VALUES ('admin0004', '张立', b'1', 27, 'admin0004');
INSERT INTO `admin` VALUES ('admin0005', '张三', b'1', 32, 'admin0005');

-- ----------------------------
-- Table structure for destroyeddrug
-- ----------------------------
DROP TABLE IF EXISTS `destroyeddrug`;
CREATE TABLE `destroyeddrug`  (
  `PDno` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `PDbatch` date NOT NULL,
  `PDnum` smallint NOT NULL,
  `Sno` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `SAno` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Stime` datetime NOT NULL,
  `DAno` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Dtime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`PDno`, `PDbatch`) USING BTREE,
  INDEX `Sno`(`Sno` ASC) USING BTREE,
  INDEX `SAno`(`SAno` ASC) USING BTREE,
  INDEX `DAno`(`DAno` ASC) USING BTREE,
  CONSTRAINT `destroyeddrug_ibfk_1` FOREIGN KEY (`PDno`) REFERENCES `drug` (`PDno`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `destroyeddrug_ibfk_2` FOREIGN KEY (`Sno`) REFERENCES `supplier` (`Sno`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `destroyeddrug_ibfk_3` FOREIGN KEY (`SAno`) REFERENCES `admin` (`Ano`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `destroyeddrug_ibfk_4` FOREIGN KEY (`DAno`) REFERENCES `admin` (`Ano`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `destroyeddrug_chk_1` CHECK (`PDnum` >= 0),
  CONSTRAINT `destroyeddrug_chk_2` CHECK ((timestampdiff(DAY,`PDbatch`,`Stime`) >= 0) and (timestampdiff(DAY,`Stime`,`Dtime`) >= 0))
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of destroyeddrug
-- ----------------------------
INSERT INTO `destroyeddrug` VALUES ('H10910034', '2018-09-30', 8, 'SGYKG0001', 'admin0004', '2018-10-10 15:05:26', 'admin0001', '2018-12-24 09:16:55');
INSERT INTO `destroyeddrug` VALUES ('H10910034', '2018-12-13', 63, 'SGT0001', 'admin0005', '2018-12-15 15:26:30', 'admin0003', '2019-03-03 14:36:05');
INSERT INTO `destroyeddrug` VALUES ('H10910034', '2019-05-22', 15, 'SKYQD0001', 'admin0002', '2019-05-24 16:04:06', 'admin0003', '2019-08-14 09:56:50');
INSERT INTO `destroyeddrug` VALUES ('H10910034', '2019-09-23', 29, 'SKYQD0001', 'admin0001', '2019-09-26 10:53:26', 'admin0001', '2019-12-17 08:56:08');
INSERT INTO `destroyeddrug` VALUES ('H19993751', '2018-06-01', 3, 'SFT0001', 'admin0004', '2018-06-10 10:30:22', 'admin0002', '2019-05-10 16:17:05');
INSERT INTO `destroyeddrug` VALUES ('H19993751', '2018-11-13', 51, 'STJ0001', 'admin0003', '2018-11-16 10:16:03', 'admin0002', '2019-10-15 14:27:35');
INSERT INTO `destroyeddrug` VALUES ('H20023788', '2018-06-10', 5, 'SYC0001', 'admin0005', '2018-06-12 10:37:30', 'admin0001', '2019-09-23 15:22:16');
INSERT INTO `destroyeddrug` VALUES ('H20043730', '2018-11-05', 26, 'SDS0001', 'admin0002', '2018-11-09 14:29:16', 'admin0003', '2019-02-23 10:59:05');
INSERT INTO `destroyeddrug` VALUES ('H20043730', '2019-02-03', 17, 'SDS0001', 'admin0004', '2019-02-05 09:16:44', 'admin0001', '2019-05-17 14:52:17');
INSERT INTO `destroyeddrug` VALUES ('H20043730', '2019-05-07', 16, 'SDS0001', 'admin0001', '2019-05-11 15:13:29', 'admin0005', '2019-08-23 17:09:22');
INSERT INTO `destroyeddrug` VALUES ('H20140802', '2018-11-30', 42, 'SYT0001', 'admin0001', '2018-12-01 15:34:20', 'admin0001', '2019-05-20 17:09:32');
INSERT INTO `destroyeddrug` VALUES ('H20153143', '2018-08-18', 27, 'SXZT0001', 'admin0005', '2018-08-25 10:28:23', 'admin0002', '2019-02-06 16:13:43');
INSERT INTO `destroyeddrug` VALUES ('H20153143', '2018-12-27', 6, 'SKYQD0001', 'admin0001', '2018-12-28 09:54:06', 'admin0002', '2019-06-13 15:13:47');
INSERT INTO `destroyeddrug` VALUES ('H20160144', '2018-11-03', 7, 'STJ0001', 'admin0004', '2018-11-04 10:53:38', 'admin0002', '2019-10-17 11:18:27');
INSERT INTO `destroyeddrug` VALUES ('H20160144', '2018-12-28', 8, 'SYC0001', 'admin0005', '2018-12-29 13:56:24', 'admin0001', '2019-12-12 16:13:42');
INSERT INTO `destroyeddrug` VALUES ('H20160566', '2018-02-17', 35, 'SHY0001', 'admin0002', '2018-02-21 14:05:26', 'admin0001', '2019-08-02 16:27:06');
INSERT INTO `destroyeddrug` VALUES ('H20160566', '2018-08-03', 3, 'SYT0001', 'admin0003', '2018-08-10 16:17:03', 'admin0002', '2019-01-19 10:48:23');
INSERT INTO `destroyeddrug` VALUES ('H20160566', '2018-12-29', 9, 'SXZT0001', 'admin0002', '2018-12-30 12:13:04', 'admin0003', '2019-06-05 13:09:56');
INSERT INTO `destroyeddrug` VALUES ('H20160566', '2019-05-07', 51, 'SYC0001', 'admin0002', '2019-05-09 12:03:29', 'admin0005', '2019-10-22 16:19:26');
INSERT INTO `destroyeddrug` VALUES ('H20171253', '2018-09-29', 1, 'SXZT0001', 'admin0004', '2018-09-30 13:58:28', 'admin0003', '2019-03-13 09:53:36');
INSERT INTO `destroyeddrug` VALUES ('H20171253', '2018-12-13', 22, 'SXZT0001', 'admin0001', '2018-12-14 17:09:04', 'admin0005', '2019-05-26 08:16:18');
INSERT INTO `destroyeddrug` VALUES ('H20171255', '2018-12-05', 7, 'SDS0001', 'admin0001', '2018-12-07 12:09:34', 'admin0003', '2019-05-21 10:29:06');
INSERT INTO `destroyeddrug` VALUES ('H20171255', '2019-05-27', 27, 'SYC0001', 'admin0004', '2019-05-29 15:03:24', 'admin0003', '2019-11-13 10:29:06');
INSERT INTO `destroyeddrug` VALUES ('H20181082', '2018-03-15', 15, 'SKYQD0001', 'admin0003', '2018-03-25 09:16:30', 'admin0004', '2018-12-05 11:05:06');
INSERT INTO `destroyeddrug` VALUES ('H20181082', '2019-01-07', 39, 'SHY0001', 'admin0003', '2019-01-13 11:37:43', 'admin0005', '2019-09-28 13:47:09');
INSERT INTO `destroyeddrug` VALUES ('H20181082', '2019-03-09', 27, 'SKYQD0001', 'admin0003', '2019-03-15 16:13:10', 'admin0005', '2019-11-21 15:08:15');
INSERT INTO `destroyeddrug` VALUES ('H31020838', '2018-11-21', 17, 'SYT0001', 'admin0001', '2018-11-25 11:53:45', 'admin0002', '2019-05-05 15:15:29');
INSERT INTO `destroyeddrug` VALUES ('H31020838', '2019-04-17', 13, 'SYT0001', 'admin0003', '2019-04-19 13:15:23', 'admin0005', '2019-09-29 10:53:14');
INSERT INTO `destroyeddrug` VALUES ('H31020892', '2018-06-01', 9, 'SGT0001', 'admin0004', '2018-06-10 16:45:39', 'admin0004', '2018-09-24 13:59:15');
INSERT INTO `destroyeddrug` VALUES ('H31020892', '2018-09-11', 16, 'SGT0001', 'admin0001', '2018-09-13 10:03:19', 'admin0003', '2018-12-31 09:29:53');
INSERT INTO `destroyeddrug` VALUES ('H31020892', '2018-12-23', 21, 'SDS0001', 'admin0005', '2018-12-27 15:34:09', 'admin0001', '2019-04-14 13:36:05');
INSERT INTO `destroyeddrug` VALUES ('H31020892', '2019-04-05', 3, 'SYT0001', 'admin0001', '2019-04-08 16:06:37', 'admin0005', '2019-09-29 10:35:37');
INSERT INTO `destroyeddrug` VALUES ('H32021306', '2018-01-08', 25, 'SGT0001', 'admin0002', '2018-01-11 10:36:55', 'admin0005', '2018-04-01 12:05:53');
INSERT INTO `destroyeddrug` VALUES ('H32021306', '2018-03-28', 17, 'SGT0001', 'admin0002', '2018-03-31 12:03:05', 'admin0005', '2018-06-19 15:53:01');
INSERT INTO `destroyeddrug` VALUES ('H32021306', '2018-05-31', 8, 'SGYKG0001', 'admin0003', '2018-06-03 17:06:57', 'admin0001', '2018-08-22 13:07:35');
INSERT INTO `destroyeddrug` VALUES ('H32021306', '2018-08-09', 5, 'SXZT0001', 'admin0004', '2018-08-12 16:21:05', 'admin0004', '2018-11-01 12:36:19');
INSERT INTO `destroyeddrug` VALUES ('H32021306', '2018-10-28', 25, 'SGYKG0001', 'admin0002', '2018-10-31 10:29:50', 'admin0003', '2019-01-19 13:54:56');
INSERT INTO `destroyeddrug` VALUES ('H32021306', '2019-01-07', 19, 'SFT0001', 'admin0002', '2019-01-11 13:36:56', 'admin0005', '2019-03-27 12:13:15');
INSERT INTO `destroyeddrug` VALUES ('H41024386', '2017-11-03', 6, 'SYT0001', 'admin0004', '2017-11-05 11:36:03', 'admin0005', '2019-04-04 13:36:18');
INSERT INTO `destroyeddrug` VALUES ('H41024386', '2018-03-13', 20, 'SGT0001', 'admin0005', '2018-03-14 10:32:11', 'admin0002', '2019-08-16 13:11:58');
INSERT INTO `destroyeddrug` VALUES ('HC20160010', '2018-12-10', 10, 'STY0001', 'admin0004', '2018-12-11 15:44:30', 'admin0002', '2019-11-23 10:29:26');
INSERT INTO `destroyeddrug` VALUES ('HC20160015', '2018-12-15', 35, 'STY0001', 'admin0003', '2018-12-16 11:03:44', 'admin0002', '2019-11-23 13:49:07');
INSERT INTO `destroyeddrug` VALUES ('HC20160033', '2019-06-12', 82, 'SGT0001', 'admin0001', '2019-06-16 13:48:35', 'admin0002', '2019-12-02 10:06:13');
INSERT INTO `destroyeddrug` VALUES ('J20030013', '2018-03-17', 7, 'SHY0001', 'admin0005', '2018-03-19 15:03:24', 'admin0003', '2018-09-08 10:29:06');
INSERT INTO `destroyeddrug` VALUES ('J20030013', '2018-06-12', 33, 'SDS0001', 'admin0001', '2018-06-16 16:37:34', 'admin0005', '2018-12-03 15:20:16');
INSERT INTO `destroyeddrug` VALUES ('J20030013', '2018-09-26', 25, 'SYC0001', 'admin0005', '2018-09-28 15:08:24', 'admin0003', '2019-03-10 09:53:36');
INSERT INTO `destroyeddrug` VALUES ('J20160051', '2018-07-05', 5, 'SHY0001', 'admin0002', '2018-07-08 10:03:21', 'admin0005', '2019-06-18 15:09:25');
INSERT INTO `destroyeddrug` VALUES ('J20160051', '2018-12-24', 10, 'SYT0001', 'admin0005', '2018-12-25 13:53:28', 'admin0002', '2019-12-02 16:19:27');
INSERT INTO `destroyeddrug` VALUES ('J20160100', '2018-08-17', 5, 'SZX0001', 'admin0002', '2018-08-18 17:06:36', 'admin0001', '2019-02-05 13:57:46');
INSERT INTO `destroyeddrug` VALUES ('J20160100', '2019-06-03', 38, 'SYT0001', 'admin0005', '2019-06-04 15:09:34', 'admin0002', '2019-11-21 12:08:53');
INSERT INTO `destroyeddrug` VALUES ('J20171070', '2018-12-17', 2, 'SZX0001', 'admin0001', '2018-12-18 16:19:54', 'admin0004', '2019-11-21 09:53:08');
INSERT INTO `destroyeddrug` VALUES ('J20180016', '2018-04-11', 3, 'SKYQD0001', 'admin0001', '2018-04-13 16:37:34', 'admin0003', '2019-03-14 15:20:16');
INSERT INTO `destroyeddrug` VALUES ('J20180016', '2018-08-06', 21, 'SYC0001', 'admin0005', '2018-08-08 15:08:24', 'admin0003', '2019-07-12 09:53:36');
INSERT INTO `destroyeddrug` VALUES ('Z20054523', '2018-06-13', 7, 'SYC0001', 'admin0002', '2018-06-15 10:49:32', 'admin0003', '2019-12-03 08:53:19');
INSERT INTO `destroyeddrug` VALUES ('Z20054523', '2018-12-01', 23, 'STJ0001', 'admin0001', '2018-12-04 16:22:10', 'admin0005', '2019-05-21 10:11:06');
INSERT INTO `destroyeddrug` VALUES ('Z20083397', '2018-06-10', 8, 'SGT0001', 'admin0002', '2018-06-11 09:32:46', 'admin0002', '2019-05-24 08:52:36');
INSERT INTO `destroyeddrug` VALUES ('Z20120003', '2017-12-31', 45, 'SZX0001', 'admin0003', '2018-01-02 13:59:04', 'admin0005', '2019-11-25 08:56:16');
INSERT INTO `destroyeddrug` VALUES ('Z34020775', '2018-08-23', 32, 'STY0001', 'admin0002', '2018-08-25 15:03:11', 'admin0003', '2019-08-03 14:23:38');
INSERT INTO `destroyeddrug` VALUES ('Z51020341', '2018-03-17', 39, 'STY0001', 'admin0003', '2018-03-20 11:39:43', 'admin0004', '2019-03-02 15:02:14');
INSERT INTO `destroyeddrug` VALUES ('Z63020270', '2017-11-23', 24, 'SYT0001', 'admin0004', '2017-11-29 14:16:23', 'admin0002', '2019-10-24 11:47:13');

-- ----------------------------
-- Table structure for doctor
-- ----------------------------
DROP TABLE IF EXISTS `doctor`;
CREATE TABLE `doctor`  (
  `Dno` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Dname` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Dsex` bit(1) NOT NULL DEFAULT b'1',
  `Dage` smallint NOT NULL,
  `Dpwd` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '00000000',
  PRIMARY KEY (`Dno`) USING BTREE,
  CONSTRAINT `doctor_chk_1` CHECK (`Dage` >= 0)
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of doctor
-- ----------------------------
INSERT INTO `doctor` VALUES ('doctor0001', '李四', b'1', 39, 'doctor0001');
INSERT INTO `doctor` VALUES ('doctor0002', '王红', b'0', 35, 'doctor0002');
INSERT INTO `doctor` VALUES ('doctor0003', '何琳', b'0', 29, 'doctor0003');
INSERT INTO `doctor` VALUES ('doctor0004', '李敏', b'0', 38, 'doctor0004');
INSERT INTO `doctor` VALUES ('doctor0005', '张辉', b'1', 41, 'doctor0005');

-- ----------------------------
-- Table structure for drug
-- ----------------------------
DROP TABLE IF EXISTS `drug`;
CREATE TABLE `drug`  (
  `PDno` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `PDname` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `PDlife` smallint NOT NULL,
  PRIMARY KEY (`PDno`) USING BTREE,
  CONSTRAINT `drug_chk_1` CHECK (`PDlife` >= 0)
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of drug
-- ----------------------------
INSERT INTO `drug` VALUES ('H10910034', '头孢曲松钠', 90);
INSERT INTO `drug` VALUES ('H19993751', '磷霉素钠', 360);
INSERT INTO `drug` VALUES ('H20023788', '头孢噻肟钠', 480);
INSERT INTO `drug` VALUES ('H20043730', '氨苄西林钠', 120);
INSERT INTO `drug` VALUES ('H20140802', '复合维生素片', 180);
INSERT INTO `drug` VALUES ('H20153143', '头孢吡肟', 180);
INSERT INTO `drug` VALUES ('H20160144', '草木犀流浸液片', 360);
INSERT INTO `drug` VALUES ('H20160566', '伏格列波糖', 180);
INSERT INTO `drug` VALUES ('H20171253', '利血平', 180);
INSERT INTO `drug` VALUES ('H20171255', '地高辛', 180);
INSERT INTO `drug` VALUES ('H20181082', '利伐沙班片', 270);
INSERT INTO `drug` VALUES ('H31020838', '阿莫西林胶囊', 180);
INSERT INTO `drug` VALUES ('H31020892', '头孢拉定胶囊', 120);
INSERT INTO `drug` VALUES ('H32021306', '青霉素钠', 90);
INSERT INTO `drug` VALUES ('H41024386', '氯芬黄敏片', 540);
INSERT INTO `drug` VALUES ('HC20160010', '舍雷肽酶肠溶片', 360);
INSERT INTO `drug` VALUES ('HC20160015', '莫匹罗星软膏', 360);
INSERT INTO `drug` VALUES ('HC20160033', '愈创罂粟待因片', 180);
INSERT INTO `drug` VALUES ('J20030013', '噻奈普汀片', 180);
INSERT INTO `drug` VALUES ('J20160051', '氧氟沙星眼膏', 360);
INSERT INTO `drug` VALUES ('J20160100', '复方消化酶片', 180);
INSERT INTO `drug` VALUES ('J20171070', '克拉霉素片', 360);
INSERT INTO `drug` VALUES ('J20180016', '替米沙坦片', 360);
INSERT INTO `drug` VALUES ('Z20025728', '痫愈胶囊', 360);
INSERT INTO `drug` VALUES ('Z20054523', '骨筋丸胶囊', 180);
INSERT INTO `drug` VALUES ('Z20083397', '四季感冒片', 360);
INSERT INTO `drug` VALUES ('Z20120003', '复方樟薄软膏', 720);
INSERT INTO `drug` VALUES ('Z34020775', '午时茶颗粒', 360);
INSERT INTO `drug` VALUES ('Z51020341', '复方穿心莲片', 360);
INSERT INTO `drug` VALUES ('Z63020270', '十三味马钱子丸', 720);

-- ----------------------------
-- Table structure for inventorydrug
-- ----------------------------
DROP TABLE IF EXISTS `inventorydrug`;
CREATE TABLE `inventorydrug`  (
  `PDno` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `PDbatch` date NOT NULL,
  `PDnum` smallint NOT NULL,
  `Sno` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `SAno` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Stime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`PDno`, `PDbatch`) USING BTREE,
  INDEX `Sno`(`Sno` ASC) USING BTREE,
  INDEX `SAno`(`SAno` ASC) USING BTREE,
  CONSTRAINT `inventorydrug_ibfk_1` FOREIGN KEY (`PDno`) REFERENCES `drug` (`PDno`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `inventorydrug_ibfk_2` FOREIGN KEY (`Sno`) REFERENCES `supplier` (`Sno`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `inventorydrug_ibfk_3` FOREIGN KEY (`SAno`) REFERENCES `admin` (`Ano`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `inventorydrug_chk_1` CHECK (`PDnum` >= 0),
  CONSTRAINT `inventorydrug_chk_2` CHECK (timestampdiff(DAY,`PDbatch`,`Stime`) >= 0)
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of inventorydrug
-- ----------------------------
INSERT INTO `inventorydrug` VALUES ('H10910034', '2019-10-05', 36, 'SGYKG0001', 'admin0004', '2019-10-06 10:36:55');
INSERT INTO `inventorydrug` VALUES ('H10910034', '2019-12-16', 205, 'STY0001', 'admin0005', '2019-12-17 09:35:19');
INSERT INTO `inventorydrug` VALUES ('H19993751', '2019-06-01', 89, 'SFT0001', 'admin0002', '2019-06-03 16:45:39');
INSERT INTO `inventorydrug` VALUES ('H19993751', '2019-10-15', 371, 'SHY0001', 'admin0003', '2019-10-17 09:51:13');
INSERT INTO `inventorydrug` VALUES ('H20023788', '2018-09-22', 13, 'SYC0001', 'admin0004', '2018-09-23 14:06:45');
INSERT INTO `inventorydrug` VALUES ('H20023788', '2019-11-21', 165, 'SYC0001', 'admin0005', '2019-11-25 11:53:51');
INSERT INTO `inventorydrug` VALUES ('H20043730', '2019-09-18', 32, 'SDS0001', 'admin0001', '2019-09-21 10:28:23');
INSERT INTO `inventorydrug` VALUES ('H20043730', '2019-11-27', 524, 'SFT0001', 'admin0003', '2019-11-30 15:25:22');
INSERT INTO `inventorydrug` VALUES ('H20140802', '2019-08-03', 49, 'STY0001', 'admin0005', '2019-08-07 10:45:56');
INSERT INTO `inventorydrug` VALUES ('H20140802', '2019-09-05', 93, 'SFT0001', 'admin0003', '2019-09-09 10:03:46');
INSERT INTO `inventorydrug` VALUES ('H20140802', '2019-12-14', 109, 'STY0001', 'admin0005', '2019-12-16 16:40:46');
INSERT INTO `inventorydrug` VALUES ('H20153143', '2019-08-03', 3, 'SXZT0001', 'admin0004', '2019-08-05 10:23:16');
INSERT INTO `inventorydrug` VALUES ('H20153143', '2019-11-05', 405, 'SZX0001', 'admin0003', '2019-11-09 14:09:17');
INSERT INTO `inventorydrug` VALUES ('H20160144', '2019-02-03', 6, 'SDS0001', 'admin0002', '2019-02-05 10:16:45');
INSERT INTO `inventorydrug` VALUES ('H20160144', '2019-09-16', 36, 'SDS0001', 'admin0001', '2019-09-17 16:51:15');
INSERT INTO `inventorydrug` VALUES ('H20160566', '2019-07-13', 5, 'SKYQD0001', 'admin0001', '2019-07-14 16:05:06');
INSERT INTO `inventorydrug` VALUES ('H20160566', '2019-09-16', 28, 'SXZT0001', 'admin0002', '2019-09-18 14:04:06');
INSERT INTO `inventorydrug` VALUES ('H20171253', '2019-07-15', 3, 'SHY0001', 'admin0002', '2019-07-17 16:03:46');
INSERT INTO `inventorydrug` VALUES ('H20171253', '2019-12-13', 85, 'SGYKG0001', 'admin0001', '2019-12-15 15:05:50');
INSERT INTO `inventorydrug` VALUES ('H20171255', '2019-08-11', 5, 'SGYKG0001', 'admin0001', '2019-08-13 11:16:22');
INSERT INTO `inventorydrug` VALUES ('H20171255', '2019-11-05', 279, 'STJ0001', 'admin0001', '2019-11-06 08:43:04');
INSERT INTO `inventorydrug` VALUES ('H20181082', '2019-04-06', 16, 'STJ0001', 'admin0005', '2019-04-08 16:05:38');
INSERT INTO `inventorydrug` VALUES ('H20181082', '2019-06-29', 305, 'SKYQD0001', 'admin0001', '2019-07-03 15:41:37');
INSERT INTO `inventorydrug` VALUES ('H31020838', '2019-07-20', 15, 'SYT0001', 'admin0001', '2019-07-23 10:13:34');
INSERT INTO `inventorydrug` VALUES ('H31020838', '2019-11-25', 273, 'SKYQD0001', 'admin0002', '2019-11-27 13:59:53');
INSERT INTO `inventorydrug` VALUES ('H31020892', '2019-09-07', 27, 'SZX0001', 'admin0003', '2019-09-10 10:30:30');
INSERT INTO `inventorydrug` VALUES ('H31020892', '2019-09-27', 412, 'STY0001', 'admin0001', '2019-09-29 11:43:54');
INSERT INTO `inventorydrug` VALUES ('H31020892', '2019-12-07', 357, 'SFT0001', 'admin0002', '2019-12-09 11:20:54');
INSERT INTO `inventorydrug` VALUES ('H32021306', '2019-10-17', 9, 'SFT0001', 'admin0003', '2019-10-19 16:45:21');
INSERT INTO `inventorydrug` VALUES ('H32021306', '2019-11-23', 27, 'SKYQD0001', 'admin0002', '2019-11-27 10:34:26');
INSERT INTO `inventorydrug` VALUES ('H41024386', '2019-05-07', 35, 'SHY0001', 'admin0003', '2019-05-08 09:22:55');
INSERT INTO `inventorydrug` VALUES ('H41024386', '2019-12-02', 313, 'SGT0001', 'admin0005', '2019-12-05 15:56:22');
INSERT INTO `inventorydrug` VALUES ('HC20160010', '2019-01-27', 19, 'STJ0001', 'admin0005', '2019-01-29 13:49:56');
INSERT INTO `inventorydrug` VALUES ('HC20160010', '2019-12-15', 210, 'STJ0001', 'admin0001', '2019-12-19 08:42:16');
INSERT INTO `inventorydrug` VALUES ('HC20160015', '2019-03-14', 36, 'SFT0001', 'admin0001', '2019-03-19 13:45:30');
INSERT INTO `inventorydrug` VALUES ('HC20160015', '2019-12-01', 109, 'SHY0001', 'admin0004', '2019-12-03 11:15:36');
INSERT INTO `inventorydrug` VALUES ('HC20160033', '2019-08-31', 76, 'STY0001', 'admin0005', '2019-09-03 13:53:12');
INSERT INTO `inventorydrug` VALUES ('HC20160033', '2019-12-05', 109, 'SDS0001', 'admin0004', '2019-12-11 15:03:24');
INSERT INTO `inventorydrug` VALUES ('J20030013', '2019-08-16', 19, 'STY0001', 'admin0003', '2019-08-19 12:36:59');
INSERT INTO `inventorydrug` VALUES ('J20030013', '2019-12-13', 234, 'SXZT0001', 'admin0004', '2019-12-14 09:31:09');
INSERT INTO `inventorydrug` VALUES ('J20160051', '2019-02-03', 23, 'SZX0001', 'admin0005', '2019-02-04 13:17:36');
INSERT INTO `inventorydrug` VALUES ('J20160051', '2019-10-13', 160, 'SXZT0001', 'admin0003', '2019-10-24 08:06:13');
INSERT INTO `inventorydrug` VALUES ('J20160100', '2019-09-13', 39, 'SGYKG0001', 'admin0002', '2019-09-15 14:55:34');
INSERT INTO `inventorydrug` VALUES ('J20171070', '2019-04-05', 13, 'SXZT0001', 'admin0003', '2019-04-06 16:11:18');
INSERT INTO `inventorydrug` VALUES ('J20171070', '2019-10-05', 418, 'SZX0001', 'admin0001', '2019-10-06 09:04:36');
INSERT INTO `inventorydrug` VALUES ('J20180016', '2019-03-05', 16, 'STY0001', 'admin0004', '2019-03-06 13:56:17');
INSERT INTO `inventorydrug` VALUES ('J20180016', '2019-09-29', 230, 'SYC0001', 'admin0005', '2019-10-12 15:03:14');
INSERT INTO `inventorydrug` VALUES ('Z20025728', '2019-05-03', 10, 'SGYKG0001', 'admin0004', '2019-05-04 15:19:01');
INSERT INTO `inventorydrug` VALUES ('Z20025728', '2019-10-05', 109, 'STJ0001', 'admin0002', '2019-10-09 10:45:06');
INSERT INTO `inventorydrug` VALUES ('Z20054523', '2019-07-02', 5, 'SFT0001', 'admin0003', '2019-07-03 15:29:42');
INSERT INTO `inventorydrug` VALUES ('Z20054523', '2019-09-21', 15, 'SZX0001', 'admin0005', '2019-09-25 17:35:23');
INSERT INTO `inventorydrug` VALUES ('Z20054523', '2019-11-06', 517, 'SZX0001', 'admin0002', '2019-11-08 14:25:12');
INSERT INTO `inventorydrug` VALUES ('Z20083397', '2019-11-25', 513, 'SHY0001', 'admin0001', '2019-11-30 14:35:02');
INSERT INTO `inventorydrug` VALUES ('Z20120003', '2018-02-15', 3, 'SHY0001', 'admin0004', '2018-02-18 11:07:57');
INSERT INTO `inventorydrug` VALUES ('Z20120003', '2019-05-03', 5, 'SDS0001', 'admin0002', '2019-05-06 16:39:18');
INSERT INTO `inventorydrug` VALUES ('Z20120003', '2019-11-13', 32, 'SYT0001', 'admin0001', '2019-11-18 15:22:07');
INSERT INTO `inventorydrug` VALUES ('Z34020775', '2019-07-12', 4, 'SGYKG0001', 'admin0004', '2019-07-13 09:11:35');
INSERT INTO `inventorydrug` VALUES ('Z34020775', '2019-11-25', 25, 'SZX0001', 'admin0003', '2019-12-01 15:46:02');
INSERT INTO `inventorydrug` VALUES ('Z51020341', '2019-01-15', 14, 'SGT0001', 'admin0005', '2019-01-18 08:25:22');
INSERT INTO `inventorydrug` VALUES ('Z51020341', '2019-11-10', 306, 'SFT0001', 'admin0001', '2019-11-15 15:16:29');
INSERT INTO `inventorydrug` VALUES ('Z63020270', '2019-03-29', 3, 'SHY0001', 'admin0004', '2019-04-02 16:47:32');
INSERT INTO `inventorydrug` VALUES ('Z63020270', '2019-12-01', 224, 'STJ0001', 'admin0004', '2019-12-04 08:25:32');

-- ----------------------------
-- Table structure for nurse
-- ----------------------------
DROP TABLE IF EXISTS `nurse`;
CREATE TABLE `nurse`  (
  `Nno` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Nname` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Nsex` bit(1) NOT NULL DEFAULT b'1',
  `Nage` smallint NOT NULL,
  `Npwd` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL DEFAULT '00000000',
  PRIMARY KEY (`Nno`) USING BTREE,
  CONSTRAINT `nurse_chk_1` CHECK (`Nage` >= 0)
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of nurse
-- ----------------------------
INSERT INTO `nurse` VALUES ('nurse0001', '白磊', b'1', 29, 'nurse0001');
INSERT INTO `nurse` VALUES ('nurse0002', '杜鹃', b'0', 35, 'nurse0002');
INSERT INTO `nurse` VALUES ('nurse0003', '李强', b'1', 32, 'nurse0003');
INSERT INTO `nurse` VALUES ('nurse0004', '张飞', b'1', 44, 'nurse0004');
INSERT INTO `nurse` VALUES ('nurse0005', '黎敏', b'0', 25, 'nurse0005');

-- ----------------------------
-- Table structure for pid
-- ----------------------------
DROP TABLE IF EXISTS `pid`;
CREATE TABLE `pid`  (
  `Pno` int NOT NULL,
  `PDno` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `PDnum` smallint NOT NULL,
  PRIMARY KEY (`Pno`, `PDno`) USING BTREE,
  INDEX `PDno`(`PDno` ASC) USING BTREE,
  CONSTRAINT `pid_ibfk_1` FOREIGN KEY (`Pno`) REFERENCES `prescription` (`Pno`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `pid_ibfk_2` FOREIGN KEY (`PDno`) REFERENCES `drug` (`PDno`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `pid_chk_1` CHECK (`PDnum` >= 0)
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pid
-- ----------------------------
INSERT INTO `pid` VALUES (1, 'H20160566', 5);
INSERT INTO `pid` VALUES (1, 'J20160051', 1);
INSERT INTO `pid` VALUES (1, 'Z20025728', 7);
INSERT INTO `pid` VALUES (1, 'Z51020341', 4);
INSERT INTO `pid` VALUES (2, 'J20160051', 1);
INSERT INTO `pid` VALUES (2, 'J20180016', 3);
INSERT INTO `pid` VALUES (2, 'Z34020775', 3);
INSERT INTO `pid` VALUES (3, 'H10910034', 2);
INSERT INTO `pid` VALUES (3, 'H20023788', 3);
INSERT INTO `pid` VALUES (3, 'H20153143', 2);
INSERT INTO `pid` VALUES (4, 'H20043730', 5);
INSERT INTO `pid` VALUES (4, 'H32021306', 4);
INSERT INTO `pid` VALUES (4, 'HC20160015', 7);
INSERT INTO `pid` VALUES (5, 'H20181082', 3);
INSERT INTO `pid` VALUES (5, 'H32021306', 3);
INSERT INTO `pid` VALUES (5, 'HC20160033', 2);
INSERT INTO `pid` VALUES (5, 'J20160051', 2);
INSERT INTO `pid` VALUES (6, 'H20140802', 7);
INSERT INTO `pid` VALUES (6, 'HC20160010', 7);
INSERT INTO `pid` VALUES (6, 'J20180016', 3);
INSERT INTO `pid` VALUES (7, 'HC20160010', 4);
INSERT INTO `pid` VALUES (7, 'Z20054523', 3);
INSERT INTO `pid` VALUES (7, 'Z51020341', 2);
INSERT INTO `pid` VALUES (7, 'Z63020270', 4);
INSERT INTO `pid` VALUES (8, 'H20023788', 2);
INSERT INTO `pid` VALUES (8, 'H20153143', 3);
INSERT INTO `pid` VALUES (8, 'H31020892', 3);
INSERT INTO `pid` VALUES (9, 'H31020838', 1);
INSERT INTO `pid` VALUES (9, 'H41024386', 7);
INSERT INTO `pid` VALUES (9, 'J20180016', 4);
INSERT INTO `pid` VALUES (9, 'Z51020341', 1);
INSERT INTO `pid` VALUES (10, 'H20160144', 2);
INSERT INTO `pid` VALUES (10, 'H20160566', 2);
INSERT INTO `pid` VALUES (10, 'H20171255', 2);
INSERT INTO `pid` VALUES (10, 'J20030013', 4);
INSERT INTO `pid` VALUES (11, 'H20160144', 1);
INSERT INTO `pid` VALUES (11, 'H20171255', 3);
INSERT INTO `pid` VALUES (11, 'J20180016', 7);
INSERT INTO `pid` VALUES (12, 'H20160144', 4);
INSERT INTO `pid` VALUES (12, 'J20030013', 4);
INSERT INTO `pid` VALUES (12, 'Z20120003', 6);
INSERT INTO `pid` VALUES (13, 'H20171253', 7);
INSERT INTO `pid` VALUES (13, 'J20030013', 3);
INSERT INTO `pid` VALUES (13, 'Z20120003', 7);
INSERT INTO `pid` VALUES (14, 'J20160100', 7);
INSERT INTO `pid` VALUES (14, 'J20171070', 7);
INSERT INTO `pid` VALUES (14, 'Z20083397', 7);
INSERT INTO `pid` VALUES (15, 'H20023788', 2);
INSERT INTO `pid` VALUES (15, 'J20160100', 4);
INSERT INTO `pid` VALUES (15, 'J20171070', 4);
INSERT INTO `pid` VALUES (15, 'Z20054523', 7);
INSERT INTO `pid` VALUES (16, 'HC20160033', 3);
INSERT INTO `pid` VALUES (16, 'J20171070', 3);
INSERT INTO `pid` VALUES (17, 'H20160566', 5);
INSERT INTO `pid` VALUES (17, 'J20160051', 1);
INSERT INTO `pid` VALUES (17, 'J20160100', 3);
INSERT INTO `pid` VALUES (18, 'H10910034', 7);
INSERT INTO `pid` VALUES (18, 'HC20160033', 1);
INSERT INTO `pid` VALUES (18, 'Z20025728', 3);
INSERT INTO `pid` VALUES (19, 'H20160566', 4);
INSERT INTO `pid` VALUES (19, 'H31020838', 2);
INSERT INTO `pid` VALUES (19, 'H32021306', 2);
INSERT INTO `pid` VALUES (19, 'Z20025728', 5);
INSERT INTO `pid` VALUES (20, 'H20043730', 4);
INSERT INTO `pid` VALUES (20, 'H20181082', 3);
INSERT INTO `pid` VALUES (20, 'HC20160015', 7);
INSERT INTO `pid` VALUES (21, 'H20140802', 1);
INSERT INTO `pid` VALUES (21, 'H20181082', 4);
INSERT INTO `pid` VALUES (21, 'H41024386', 3);
INSERT INTO `pid` VALUES (21, 'J20030013', 1);
INSERT INTO `pid` VALUES (21, 'Z20054523', 5);
INSERT INTO `pid` VALUES (22, 'H20153143', 2);
INSERT INTO `pid` VALUES (22, 'Z20054523', 3);
INSERT INTO `pid` VALUES (23, 'H19993751', 5);
INSERT INTO `pid` VALUES (23, 'H31020838', 4);
INSERT INTO `pid` VALUES (24, 'H31020892', 7);
INSERT INTO `pid` VALUES (24, 'J20160051', 4);
INSERT INTO `pid` VALUES (24, 'Z63020270', 4);
INSERT INTO `pid` VALUES (25, 'H20181082', 2);
INSERT INTO `pid` VALUES (25, 'Z20025728', 3);
INSERT INTO `pid` VALUES (26, 'H20160144', 5);
INSERT INTO `pid` VALUES (26, 'J20030013', 2);
INSERT INTO `pid` VALUES (26, 'J20160051', 1);
INSERT INTO `pid` VALUES (26, 'J20180016', 2);
INSERT INTO `pid` VALUES (27, 'H20043730', 5);
INSERT INTO `pid` VALUES (27, 'H20171253', 4);
INSERT INTO `pid` VALUES (27, 'H41024386', 7);
INSERT INTO `pid` VALUES (28, 'H10910034', 7);
INSERT INTO `pid` VALUES (28, 'H20171253', 3);
INSERT INTO `pid` VALUES (29, 'H20160144', 3);
INSERT INTO `pid` VALUES (29, 'H20171253', 3);
INSERT INTO `pid` VALUES (29, 'HC20160015', 4);
INSERT INTO `pid` VALUES (30, 'H20140802', 7);
INSERT INTO `pid` VALUES (30, 'HC20160010', 1);

-- ----------------------------
-- Table structure for prescription
-- ----------------------------
DROP TABLE IF EXISTS `prescription`;
CREATE TABLE `prescription`  (
  `Pno` int NOT NULL AUTO_INCREMENT,
  `Pid` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Dno` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Ptime` datetime NOT NULL,
  `Nno` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `Htime` datetime NULL DEFAULT NULL,
  `Pstate` bit(1) NOT NULL DEFAULT b'0',
  PRIMARY KEY (`Pno`) USING BTREE,
  INDEX `Dno`(`Dno` ASC) USING BTREE,
  INDEX `Nno`(`Nno` ASC) USING BTREE,
  CONSTRAINT `prescription_ibfk_1` FOREIGN KEY (`Dno`) REFERENCES `doctor` (`Dno`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `prescription_ibfk_2` FOREIGN KEY (`Nno`) REFERENCES `nurse` (`Nno`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `prescription_chk_1` CHECK (timestampdiff(DAY,`Ptime`,`Htime`) >= 0)
) ENGINE = InnoDB AUTO_INCREMENT = 35 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of prescription
-- ----------------------------
INSERT INTO `prescription` VALUES (1, '44068419901023', 'doctor0001', '2019-12-19 08:37:10', 'nurse0002', '2019-12-19 08:43:13', b'1');
INSERT INTO `prescription` VALUES (2, '44068419981102', 'doctor0002', '2019-12-19 09:22:19', 'nurse0003', '2019-12-19 09:28:33', b'1');
INSERT INTO `prescription` VALUES (3, '44068419971206', 'doctor0003', '2019-12-19 10:35:17', 'nurse0005', '2019-12-19 10:45:19', b'1');
INSERT INTO `prescription` VALUES (4, '44068419880516', 'doctor0004', '2019-12-19 11:42:10', 'nurse0004', '2019-12-19 11:51:52', b'1');
INSERT INTO `prescription` VALUES (5, '44068419760215', 'doctor0005', '2019-12-19 14:05:59', 'nurse0001', '2019-12-19 14:25:33', b'1');
INSERT INTO `prescription` VALUES (6, '44068419950916', 'doctor0001', '2019-12-19 15:43:18', 'nurse0005', '2019-12-19 15:52:46', b'1');
INSERT INTO `prescription` VALUES (7, '44068419910416', 'doctor0002', '2019-12-19 16:19:35', 'nurse0003', '2019-12-19 16:27:46', b'1');
INSERT INTO `prescription` VALUES (8, '44068419960730', 'doctor0003', '2019-12-19 17:27:45', 'nurse0004', '2019-12-19 17:36:32', b'1');
INSERT INTO `prescription` VALUES (9, '44068419921016', 'doctor0004', '2019-12-20 08:35:16', 'nurse0002', '2019-12-20 08:47:55', b'1');
INSERT INTO `prescription` VALUES (10, '44068419941016', 'doctor0005', '2019-12-20 09:35:16', 'nurse0001', '2019-12-20 09:49:13', b'1');
INSERT INTO `prescription` VALUES (11, '44068419871220', 'doctor0001', '2019-12-20 10:35:17', 'nurse0003', '2019-12-20 10:45:19', b'1');
INSERT INTO `prescription` VALUES (12, '44068419820517', 'doctor0002', '2019-12-20 11:36:10', 'nurse0002', '2019-12-20 11:42:52', b'1');
INSERT INTO `prescription` VALUES (13, '44068419750215', 'doctor0003', '2019-12-20 14:05:59', 'nurse0005', '2019-12-20 14:25:33', b'1');
INSERT INTO `prescription` VALUES (14, '44068419800919', 'doctor0004', '2019-12-20 15:28:18', 'nurse0001', '2019-12-20 15:46:46', b'1');
INSERT INTO `prescription` VALUES (15, '44068419860413', 'doctor0005', '2019-12-20 16:19:35', 'nurse0004', '2019-12-20 16:25:46', b'1');
INSERT INTO `prescription` VALUES (16, '44068419830730', 'doctor0001', '2019-12-20 17:27:45', 'nurse0004', '2019-12-20 17:39:32', b'1');
INSERT INTO `prescription` VALUES (17, '44068419841016', 'doctor0002', '2019-12-21 08:35:16', 'nurse0005', '2019-12-21 08:47:55', b'1');
INSERT INTO `prescription` VALUES (18, '44068419721115', 'doctor0003', '2019-12-21 09:35:16', 'nurse0003', '2019-12-21 09:49:13', b'1');
INSERT INTO `prescription` VALUES (19, '44068419731208', 'doctor0004', '2019-12-21 10:35:17', 'nurse0001', '2019-12-21 10:45:19', b'1');
INSERT INTO `prescription` VALUES (20, '44068419850516', 'doctor0005', '2019-12-21 11:03:10', 'nurse0002', '2019-12-21 11:08:52', b'1');
INSERT INTO `prescription` VALUES (21, '44068419730215', 'doctor0001', '2019-12-21 14:05:59', 'nurse0003', '2019-12-21 14:25:33', b'1');
INSERT INTO `prescription` VALUES (22, '44068419690917', 'doctor0002', '2019-12-21 15:16:18', 'nurse0004', '2019-12-21 15:29:46', b'1');
INSERT INTO `prescription` VALUES (23, '44068419670419', 'doctor0003', '2019-12-21 16:19:35', 'nurse0005', '2019-12-21 16:35:46', b'1');
INSERT INTO `prescription` VALUES (24, '44068419660630', 'doctor0004', '2019-12-21 17:27:45', 'nurse0004', '2019-12-21 17:40:32', b'1');
INSERT INTO `prescription` VALUES (25, '44068419680109', 'doctor0005', '2019-12-22 08:03:09', NULL, NULL, b'0');
INSERT INTO `prescription` VALUES (26, '44068419700928', 'doctor0001', '2019-12-22 08:05:25', NULL, NULL, b'0');
INSERT INTO `prescription` VALUES (27, '44068419880821', 'doctor0002', '2019-12-22 08:07:06', NULL, NULL, b'0');
INSERT INTO `prescription` VALUES (28, '44068419740413', 'doctor0003', '2019-12-22 08:09:35', NULL, NULL, b'0');
INSERT INTO `prescription` VALUES (29, '44068419770516', 'doctor0004', '2019-12-22 08:13:14', NULL, NULL, b'0');
INSERT INTO `prescription` VALUES (30, '44068420011204', 'doctor0005', '2019-12-22 08:15:11', NULL, NULL, b'0');
INSERT INTO `prescription` VALUES (31, '44068420021106', 'doctor0001', '2019-12-22 08:17:57', NULL, NULL, b'0');
INSERT INTO `prescription` VALUES (32, '44068420030227', 'doctor0002', '2019-12-22 08:19:36', NULL, NULL, b'0');
INSERT INTO `prescription` VALUES (33, '44068420040316', 'doctor0003', '2019-12-22 08:21:22', NULL, NULL, b'0');
INSERT INTO `prescription` VALUES (34, '44068420051025', 'doctor0004', '2019-12-22 08:23:16', NULL, NULL, b'0');

-- ----------------------------
-- Table structure for supplier
-- ----------------------------
DROP TABLE IF EXISTS `supplier`;
CREATE TABLE `supplier`  (
  `Sno` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Sname` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Saddr` varchar(60) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Sphone` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`Sno`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of supplier
-- ----------------------------
INSERT INTO `supplier` VALUES ('SDS0001', '贵州鼎圣药业有限公司', '遵义市红花岗区沙河路B号楼2楼', '17822557252');
INSERT INTO `supplier` VALUES ('SFT0001', '铜仁梵天药业有限公司', '铜仁市梵净山大道绿福宫小区', '17845457475');
INSERT INTO `supplier` VALUES ('SGT0001', '贵州国泰医药有限公司', '贵阳市富源北路35号', '17833553673');
INSERT INTO `supplier` VALUES ('SGYKG0001', '国药控股贵州有限公司', '贵阳国家高新技术产业开发区金阳科技产业园', '17837785477');
INSERT INTO `supplier` VALUES ('SHY0001', '贵州弘一医药有限责任公司', '贵阳市青年路70号', '17816037460');
INSERT INTO `supplier` VALUES ('SKYQD0001', '贵州科渝奇鼎医药有限公司', '贵阳市园林路1号', '17855257965');
INSERT INTO `supplier` VALUES ('STJ0001', '江阴天江药业有限公司', '江阴市经济开发区秦望山路8号', '17829486254');
INSERT INTO `supplier` VALUES ('STY0001', '石阡县天佑中西药有限公司', '石阡县汤山镇河西农贸市场', '17815309574');
INSERT INTO `supplier` VALUES ('SXZT0001', '铜仁新中太药业有限公司', '铜仁市文笔路25号', '17880257080');
INSERT INTO `supplier` VALUES ('SYC0001', '贵州省药材公司', '贵阳市富源北路22号A区', '17859030598');
INSERT INTO `supplier` VALUES ('SYT0001', '遵义市意通医药有限责任公司', '遵义市沙河小区华南C2栋', '17811941621');
INSERT INTO `supplier` VALUES ('SZX0001', '贵州振兴医药有限公司贵阳分公司', '贵阳市舒家寨富源中路261号', '17867568686');

-- ----------------------------
-- View structure for allpdbatchview
-- ----------------------------
DROP VIEW IF EXISTS `allpdbatchview`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `allpdbatchview` AS select `inventorydrugview`.`PDno` AS `PDno`,`inventorydrugview`.`PDname` AS `PDname`,`inventorydrugview`.`PDlife` AS `PDlife`,`inventorydrugview`.`PDbatch` AS `PDbatch`,`inventorydrugview`.`PDnum` AS `PDnum`,`inventorydrugview`.`Sno` AS `Sno`,`inventorydrugview`.`SAno` AS `SAno`,`inventorydrugview`.`Stime` AS `Stime`,NULL AS `DAno`,NULL AS `Dtime`,`inventorydrugview`.`Rdays` AS `Rdays` from `inventorydrugview` union select `destroyeddrugview`.`PDno` AS `PDno`,`destroyeddrugview`.`PDname` AS `PDname`,`destroyeddrugview`.`PDlife` AS `PDlife`,`destroyeddrugview`.`PDbatch` AS `PDbatch`,`destroyeddrugview`.`PDnum` AS `PDnum`,`destroyeddrugview`.`Sno` AS `Sno`,`destroyeddrugview`.`SAno` AS `SAno`,`destroyeddrugview`.`Stime` AS `Stime`,`destroyeddrugview`.`DAno` AS `DAno`,`destroyeddrugview`.`Dtime` AS `Dtime`,NULL AS `Rdays` from `destroyeddrugview`;

-- ----------------------------
-- View structure for destroyeddrugview
-- ----------------------------
DROP VIEW IF EXISTS `destroyeddrugview`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `destroyeddrugview` AS select `d`.`PDno` AS `PDno`,`d`.`PDname` AS `PDname`,`d`.`PDlife` AS `PDlife`,`dd`.`PDbatch` AS `PDbatch`,`dd`.`PDnum` AS `PDnum`,`dd`.`Sno` AS `Sno`,`dd`.`SAno` AS `SAno`,`dd`.`Stime` AS `Stime`,`dd`.`DAno` AS `DAno`,`dd`.`Dtime` AS `Dtime` from (`drug` `d` join `destroyeddrug` `dd` on((`d`.`PDno` = `dd`.`PDno`)));

-- ----------------------------
-- View structure for drugdoctorview
-- ----------------------------
DROP VIEW IF EXISTS `drugdoctorview`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `drugdoctorview` AS select `d`.`PDno` AS `PDno`,`d`.`PDname` AS `PDname`,`d`.`PDlife` AS `PDlife`,(`d`.`PDnum` - (select coalesce(sum(`p`.`PDnum`),0) from (`pid` `p` join `prescription` `pr` on((`p`.`Pno` = `pr`.`Pno`))) where ((`pr`.`Pstate` = 0) and (`p`.`PDno` = `d`.`PDno`)))) AS `PDnum` from `drugview` `d`;

-- ----------------------------
-- View structure for drugview
-- ----------------------------
DROP VIEW IF EXISTS `drugview`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `drugview` AS select `d`.`PDno` AS `PDno`,`d`.`PDname` AS `PDname`,`d`.`PDlife` AS `PDlife`,coalesce(sum(`i`.`PDnum`),0) AS `PDnum` from (`drug` `d` left join `inventorydrug` `i` on((`d`.`PDno` = `i`.`PDno`))) group by `d`.`PDno`,`d`.`PDname`,`d`.`PDlife`;

-- ----------------------------
-- View structure for inventorydrugview
-- ----------------------------
DROP VIEW IF EXISTS `inventorydrugview`;
CREATE ALGORITHM = UNDEFINED SQL SECURITY DEFINER VIEW `inventorydrugview` AS select `d`.`PDno` AS `PDno`,`d`.`PDname` AS `PDname`,`d`.`PDlife` AS `PDlife`,`i`.`PDbatch` AS `PDbatch`,`i`.`PDnum` AS `PDnum`,`i`.`Sno` AS `Sno`,`i`.`SAno` AS `SAno`,`i`.`Stime` AS `Stime`,(`d`.`PDlife` - timestampdiff(DAY,`i`.`PDbatch`,curdate())) AS `Rdays` from (`drug` `d` join `inventorydrug` `i` on((`d`.`PDno` = `i`.`PDno`)));

-- ----------------------------
-- Procedure structure for DestroyInventoryDrug
-- ----------------------------
DROP PROCEDURE IF EXISTS `DestroyInventoryDrug`;
delimiter ;;
CREATE PROCEDURE `DestroyInventoryDrug`(IN PDno VARCHAR(20), IN PDbatch DATE, IN DAno VARCHAR(20), IN Dtime DATETIME, OUT returnValue SMALLINT)
BEGIN
    DECLARE PDnum SMALLINT;
    DECLARE Sno VARCHAR(20);
    DECLARE SAno VARCHAR(20);
    DECLARE Stime DATETIME;
    DECLARE error SMALLINT DEFAULT 0;

    SET returnValue = 0;

    -- 获取库存药品信息
    SELECT PDnum, Sno, SAno, Stime INTO PDnum, Sno, SAno, Stime
    FROM InventoryDrug
    WHERE PDno = PDno AND PDbatch = PDbatch;

    -- 插入到销毁表
    INSERT INTO DestroyedDrug(PDno, PDbatch, PDnum, Sno, SAno, Stime, DAno, Dtime)
    VALUES (PDno, PDbatch, PDnum, Sno, SAno, Stime, DAno, Dtime);

    -- 删除库存药品记录
    DELETE FROM InventoryDrug
    WHERE PDno = PDno AND PDbatch = PDbatch;

    -- 检查错误
    SET error = ROW_COUNT();
    IF error < 0 THEN
        SET returnValue = -1;
    END IF;
END
;;
delimiter ;

-- ----------------------------
-- Procedure structure for HandleRx
-- ----------------------------
DROP PROCEDURE IF EXISTS `HandleRx`;
delimiter ;;
CREATE PROCEDURE `HandleRx`(IN Pno INT, IN Nno VARCHAR(20), IN Htime DATETIME, OUT returnValue SMALLINT)
BEGIN
    DECLARE RxDrugPDno VARCHAR(20);
    DECLARE RxDrugPDnum SMALLINT;
    DECLARE BatchPDbatch DATE;
    DECLARE BatchPDnum SMALLINT;
    DECLARE done INT DEFAULT 0;

    DECLARE curRxDrugs CURSOR FOR
        SELECT PDno, PDnum FROM PID WHERE Pno = Pno;

    DECLARE curBatches CURSOR FOR
        SELECT PDbatch, PDnum FROM InventoryDrug WHERE PDno = RxDrugPDno ORDER BY PDbatch ASC;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    SET returnValue = 0;

    -- 打开处方药品游标
    OPEN curRxDrugs;

    fetch_loop:
    LOOP
        FETCH curRxDrugs INTO RxDrugPDno, RxDrugPDnum;
        IF done THEN
            LEAVE fetch_loop;
        END IF;

        SET done = 0;
        OPEN curBatches;

        batch_loop:
        LOOP
            FETCH curBatches INTO BatchPDbatch, BatchPDnum;
            IF done THEN
                LEAVE batch_loop;
            END IF;

            IF BatchPDnum >= RxDrugPDnum THEN
                UPDATE InventoryDrug
                SET PDnum = PDnum - RxDrugPDnum
                WHERE PDno = RxDrugPDno AND PDbatch = BatchPDbatch;
                SET RxDrugPDnum = 0;
            ELSE
                SET RxDrugPDnum = RxDrugPDnum - BatchPDnum;
                UPDATE InventoryDrug
                SET PDnum = 0
                WHERE PDno = RxDrugPDno AND PDbatch = BatchPDbatch;
            END IF;

            IF RxDrugPDnum <= 0 THEN
                LEAVE batch_loop;
            END IF;
        END LOOP batch_loop;

        CLOSE curBatches;
    END LOOP fetch_loop;

    CLOSE curRxDrugs;

    -- 更新处方状态
    UPDATE Prescription
    SET Nno = Nno, Htime = Htime, Pstate = 1
    WHERE Pno = Pno;

    SET returnValue = 0;
END
;;
delimiter ;

SET FOREIGN_KEY_CHECKS = 1;
