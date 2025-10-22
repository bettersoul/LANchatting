/*
Navicat MySQL Data Transfer

Source Server         : ppchat
Source Server Version : 80012
Source Host           : localhost:3306
Source Database       : yychat

Target Server Type    : MYSQL
Target Server Version : 80012
File Encoding         : 65001

Date: 2024-06-23 20:16:10
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for `imgroup`
-- ----------------------------
DROP TABLE IF EXISTS `imgroup`;
CREATE TABLE `imgroup` (
  `id` int(10) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '内容',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户名',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '头像',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '时间',
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '类型',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='群组聊天表';

-- ----------------------------
-- Records of imgroup
-- ----------------------------
INSERT INTO `imgroup` VALUES ('18', '你好', '雷贝贝', 'http://localhost:8080/files/1718242553250-头像-女四.png', '2024-06-13 10:35:24', 'text');
INSERT INTO `imgroup` VALUES ('19', '?', '雷贝贝', 'http://localhost:8080/files/1718242553250-头像-女四.png', '2024-06-13 10:35:27', 'text');
INSERT INTO `imgroup` VALUES ('20', '?', '12345', 'http://localhost:8080/files/qy-default.png', '2024-06-13 10:46:36', 'text');
INSERT INTO `imgroup` VALUES ('21', '?', 'admin', 'http://localhost:8080/files/1718245738760-团结 .png', '2024-06-13 10:46:43', 'text');
INSERT INTO `imgroup` VALUES ('22', 'http://localhost:8080/files/1718261876096-团结 .png', '雷贝贝', 'http://localhost:8080/files/1718242553250-头像-女四.png', '2024-06-13 14:57:56', 'img');
INSERT INTO `imgroup` VALUES ('23', '不是', '12345', 'http://localhost:8080/files/qy-default.png', '2024-06-14 08:30:40', 'text');
INSERT INTO `imgroup` VALUES ('24', 'http://localhost:8080/files/1718325104572-bootstrap.bundle.js', '雷贝贝', 'http://localhost:8080/files/1718246057960-小猫灰灰.png', '2024-06-14 08:31:44', 'file');
INSERT INTO `imgroup` VALUES ('25', 'http://localhost:8080/files/1718325129871-LJ24020702 插画风轴测图公园景观场景小品座椅坐凳游乐设施psd分层素材.zip', '雷贝贝', 'http://localhost:8080/files/1718246057960-小猫灰灰.png', '2024-06-14 08:32:10', 'file');
INSERT INTO `imgroup` VALUES ('26', '?', 'admin', 'http://localhost:8080/files/1718245738760-团结 .png', '2024-06-14 11:35:08', 'text');

-- ----------------------------
-- Table structure for `imsingle`
-- ----------------------------
DROP TABLE IF EXISTS `imsingle`;
CREATE TABLE `imsingle` (
  `id` int(10) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '内容',
  `fromuser` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '发送人',
  `fromavatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '发送人头像',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '时间',
  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '类型',
  `touser` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '接收人',
  `toavatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '接收人头像',
  `readed` int(10) DEFAULT '0' COMMENT '是否已读',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='单人聊天表';

-- ----------------------------
-- Records of imsingle
-- ----------------------------
INSERT INTO `imsingle` VALUES ('28', '?', 'TEACHER_12345', 'http://localhost:8080/files/qy-default.png', '2024-06-13 10:47:26', 'text', 'ADMIN_admin', 'http://localhost:8080/files/1718245738760-团结 .png', '1');
INSERT INTO `imsingle` VALUES ('29', '?', 'ADMIN_admin', 'http://localhost:8080/files/1718245738760-团结 .png', '2024-06-13 10:48:22', 'text', 'TEACHER_12345', 'http://localhost:8080/files/qy-default.png', '1');
INSERT INTO `imsingle` VALUES ('30', 'en ...<div><br></div>', 'TEACHER_12345', 'http://localhost:8080/files/qy-default.png', '2024-06-13 15:46:16', 'text', 'TEACHER_阳晨雨12138', 'http://localhost:8080/files/1718246107252-花香女孩.png', '1');
INSERT INTO `imsingle` VALUES ('31', 'a ?', 'TEACHER_阳晨雨12138', 'http://localhost:8080/files/1718246107252-花香女孩.png', '2024-06-13 15:46:48', 'text', 'TEACHER_12345', 'http://localhost:8080/files/qy-default.png', '1');
INSERT INTO `imsingle` VALUES ('32', '嘿嘿', 'TEACHER_雷贝贝', 'http://localhost:8080/files/1718246057960-小猫灰灰.png', '2024-06-13 15:47:42', 'text', 'TEACHER_阳晨雨12138', 'http://localhost:8080/files/1718246107252-花香女孩.png', '1');
INSERT INTO `imsingle` VALUES ('33', '?', 'ADMIN_admin', 'http://localhost:8080/files/1718245738760-团结 .png', '2024-06-17 00:36:26', 'text', 'TEACHER_雷贝贝', 'http://localhost:8080/files/1718246057960-小猫灰灰.png', '1');
INSERT INTO `imsingle` VALUES ('34', '你好', 'ADMIN_admin', 'http://localhost:8080/files/1718245738760-团结 .png', '2024-06-17 00:36:30', 'text', 'TEACHER_雷贝贝', 'http://localhost:8080/files/1718246057960-小猫灰灰.png', '1');
INSERT INTO `imsingle` VALUES ('35', 'http://localhost:8080/files/1718555884271-联想截图_20231103150709.png', 'TEACHER_雷贝贝', 'http://localhost:8080/files/1718246057960-小猫灰灰.png', '2024-06-17 00:38:04', 'img', 'ADMIN_admin', 'http://localhost:8080/files/1718245738760-团结 .png', '1');
INSERT INTO `imsingle` VALUES ('36', 'http://localhost:8080/files/1718555897257-04(@P%1W@Y(7T(WHK$VW4H2.jpg', 'TEACHER_雷贝贝', 'http://localhost:8080/files/1718246057960-小猫灰灰.png', '2024-06-17 00:38:17', 'img', 'ADMIN_admin', 'http://localhost:8080/files/1718245738760-团结 .png', '1');
INSERT INTO `imsingle` VALUES ('37', 'http://localhost:8080/files/1718555905156-_DSC0357.JPG', 'TEACHER_雷贝贝', 'http://localhost:8080/files/1718246057960-小猫灰灰.png', '2024-06-17 00:38:25', 'file', 'ADMIN_admin', 'http://localhost:8080/files/1718245738760-团结 .png', '1');

-- ----------------------------
-- Table structure for `notice`
-- ----------------------------
DROP TABLE IF EXISTS `notice`;
CREATE TABLE `notice` (
  `id` int(10) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '公告标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '公告内容',
  `time` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '公告时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='系统公告表';

-- ----------------------------
-- Records of notice
-- ----------------------------
INSERT INTO `notice` VALUES ('42', '重要！YY聊天室使用规则！！', '为了给大家营造一个良好的聊天氛围，请大家务必不要发送一些不良信息，聊天内容请符合社会主义核心价值观，禁止黄赌毒！感谢配合！（︶^︶）', '2024-06-13 10:45:21');
INSERT INTO `notice` VALUES ('45', 'YY聊天室正式上线啦！！', '大家好，欢迎来到YY聊天室，您可以在这里畅所欲言，快来一起聊天吧☆*: .｡. o(≧▽≦)o .｡.:*☆', '2024-06-13 10:45:39');
INSERT INTO `notice` VALUES ('46', 'YY聊天室升级迭代计划', '后续将会退出更多功能，如截图、语音通话等，敬请期待！！', '2023-09-11 11:10:18');

-- ----------------------------
-- Table structure for `user`
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `id` int(10) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '密码',
  `sex` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `age` int(10) DEFAULT NULL COMMENT '年龄',
  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '电话',
  `role` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '角色',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '头像',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC COMMENT='用户信息表';

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES ('3', 'admin', '12344', '女', '25', '12345', 'ADMIN', 'http://localhost:8080/files/1718245738760-团结 .png');
INSERT INTO `user` VALUES ('4', 'admin2', '123456%&', '男', '1000', '123456', 'ADMIN', 'http://localhost:8080/files/1718245780225-女生节花礼.png');
INSERT INTO `user` VALUES ('6', '阳晨雨12138', '123456', '男', '25', '19573819011', 'TEACHER', 'http://localhost:8080/files/1718246107252-花香女孩.png');
INSERT INTO `user` VALUES ('7', '张三', '123456', '女', '5', '19573819011', 'STUDENT', 'http://localhost:8080/files/1718245832936-旺财旺财.png');
INSERT INTO `user` VALUES ('8', '李四', '123456', '女', '66', '188', 'STUDENT', 'http://localhost:8080/files/1718245871888-花季女郎.png');
INSERT INTO `user` VALUES ('30', '王五', '123456', '女', '4', '1880', 'STUDENT', 'http://localhost:8080/files/1718245905750-踹手手.png');
INSERT INTO `user` VALUES ('31', '赵六', '123456', '女', '25', '188999922', 'STUDENT', 'http://localhost:8080/files/1718245951433-autonomy-cuate.png');
INSERT INTO `user` VALUES ('32', '脆皮鸡腿', '123456', '女', '25', '13786899848', 'STUDENT', 'http://localhost:8080/files/1718246018002-成就 .png');
INSERT INTO `user` VALUES ('33', '雷贝贝', '20040628', '女', '18', '15573546470', 'TEACHER', 'http://localhost:8080/files/1718246057960-小猫灰灰.png');
INSERT INTO `user` VALUES ('44', '12345', '123', null, null, null, 'TEACHER', 'http://localhost:8080/files/qy-default.png');
INSERT INTO `user` VALUES ('45', 'AAA批发板蓝根', '123456', null, null, null, 'TEACHER', 'http://localhost:8080/files/qy-default.png');
INSERT INTO `user` VALUES ('46', 'AAA批发板蓝', '', null, null, null, 'TEACHER', 'http://localhost:8080/files/qy-default.png');
INSERT INTO `user` VALUES ('47', '123456', '123', null, null, null, 'TEACHER', 'http://localhost:8080/files/qy-default.png');
