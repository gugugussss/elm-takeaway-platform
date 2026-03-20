/*
 Navicat Premium Data Transfer

 Source Server         :  127.0.0.1
 Source Server Type    : MySQL
 Source Server Version : 80025 (8.0.25)
 Source Host           : localhost:3306
 Source Schema         : elm

 Target Server Type    : MySQL
 Target Server Version : 80025 (8.0.25)
 File Encoding         : 65001

 Date: 18/03/2026 16:11:53
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for admin
-- ----------------------------
DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin`  (
  `adminId` int NOT NULL AUTO_INCREMENT COMMENT '管理员编号',
  `adminName` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '管理员名称',
  `password` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  PRIMARY KEY (`adminId`) USING BTREE,
  UNIQUE INDEX `adminName_UNIQUE`(`adminName` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of admin
-- ----------------------------
INSERT INTO `admin` VALUES (1, '王磊', '123');

-- ----------------------------
-- Table structure for business
-- ----------------------------
DROP TABLE IF EXISTS `business`;
CREATE TABLE `business`  (
  `businessId` int UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '商家编号',
  `password` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '商家密码',
  `businessName` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '商家名称',
  `businessAddress` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商家地址',
  `businessExplain` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商家介绍',
  `businessImg` mediumtext CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '商家图片（base64）',
  `orderTypeId` int NOT NULL COMMENT '点餐分类',
  `starPrice` decimal(5, 2) NULL DEFAULT 0.00 COMMENT '起送费',
  `deliveryPrice` decimal(5, 2) NULL DEFAULT 0.00 COMMENT '配送费',
  `remarks` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`businessId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10020 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of business
-- ----------------------------
INSERT INTO `business` VALUES (10001, '123', '万家饺子（软件园E18店）', '沈阳浑南区软件园E18楼', '各种饺子', 'https://placehold.co/400x300/E8F5E9/2E7D32?text=Dumpling', 1, 15.00, 3.00, NULL);
INSERT INTO `business` VALUES (10002, '123', '小锅饭豆腐馆（全运店）', '沈阳市全运路126号', '小锅套餐', 'https://placehold.co/400x300/FFF3E0/E65100?text=Tofu', 1, 16.00, 2.50, NULL);
INSERT INTO `business` VALUES (10003, '123', '麦当劳麦乐送（全运路店）', '沈阳市全运路53号麦当劳', '汉堡薯条', 'https://placehold.co/400x300/FFE0B2/5D4037?text=Burger', 4, 20.00, 4.00, NULL);
INSERT INTO `business` VALUES (10004, '123', '米村拌饭（浑南店）', '沈阳市浑南区彩霞街26号', '拌饭套餐', 'https://placehold.co/400x300/FFF8E1/F9A825?text=Bibimbap', 6, 15.00, 3.00, NULL);
INSERT INTO `business` VALUES (10005, '123', '申记串道（中海康城店）', '沈阳市中海康城社区48号', '烤串炸串', 'https://placehold.co/400x300/FFEBEE/C62828?text=Kebab', 10, 18.00, 3.00, NULL);
INSERT INTO `business` VALUES (10006, '123', '半亩良田排骨米饭', '沈阳市和平区文萃路58号', '排骨米饭', 'https://placehold.co/400x300/EFEBE9/4E342E?text=Ribs', 6, 15.00, 3.50, NULL);
INSERT INTO `business` VALUES (10007, '123', '茶兮鲜果饮品（国际软件园店）', '沈阳市国际软件园6号楼', '甜品饮品', 'https://placehold.co/400x300/FCE4EC/C2185B?text=Drink', 5, 20.00, 4.00, NULL);
INSERT INTO `business` VALUES (10008, '123', '唯一水果捞（软件园E18店）', '沈阳市软件园E18楼', '新鲜水果', 'https://placehold.co/400x300/F1F8E9/689F38?text=Fruit', 5, 15.00, 3.50, NULL);
INSERT INTO `business` VALUES (10009, '123', '满园春饼（全运路店）', '沈阳市全运路99号', '春饼炒菜', 'https://placehold.co/400x300/FFFDE7/F9A825?text=Pancake', 7, 15.00, 3.00, NULL);
INSERT INTO `business` VALUES (10010, '123', '0090', '河北科技大学', '非常美味', 'https://placehold.co/400x300/E3F2FD/1565C0?text=Meal', 1, 20.00, 22.00, NULL);
INSERT INTO `business` VALUES (10011, '123', '肯德基宅急送（浑南店）', '沈阳市浑南区奥体中心', '炸鸡汉堡', 'https://placehold.co/400x300/FFE0B2/5D4037?text=Chicken', 4, 1.00, 25.00, NULL);
INSERT INTO `business` VALUES (10012, '123', '喜家德水饺（和平店）', '沈阳市和平区太原街', '鲜虾水饺', 'https://placehold.co/400x300/E8F5E9/2E7D32?text=Dumpling', 1, 1.00, 20.00, NULL);
INSERT INTO `business` VALUES (10013, '123', '张亮麻辣烫（沈河店）', '沈阳市沈河区中街', '自选麻辣烫', 'https://placehold.co/400x300/FFEBEE/C62828?text=Malatang', 6, 1.00, 15.00, NULL);
INSERT INTO `business` VALUES (10014, '123', '蜜雪冰城（铁西店）', '沈阳市铁西区万象汇', '平价奶茶', 'https://placehold.co/400x300/F3E5F5/7B1FA2?text=MilkTea', 5, 1.00, 12.00, NULL);
INSERT INTO `business` VALUES (10015, '123', '黄焖鸡米饭（大东店）', '沈阳市大东区小东路', '黄焖鸡套餐', 'https://placehold.co/400x300/EFEBE9/4E342E?text=ChickenRice', 6, 1.00, 18.00, NULL);
INSERT INTO `business` VALUES (10016, '123', '永和豆浆（浑南早餐店）', '沈阳市浑南区世纪路55号', '豆浆油条包子粥', 'https://images.unsplash.com/photo-1517686469429-8bdb88b9f907?w=400', 2, 1.00, 15.00, NULL);
INSERT INTO `business` VALUES (10017, '123', 'UU跑腿（沈阳站）', '沈阳市和平区沈阳站广场', '同城代购跑腿', 'https://placehold.co/400x300/E3F2FD/1565C0?text=Delivery', 3, 0.00, 8.00, NULL);
INSERT INTO `business` VALUES (10018, '123', '李先生牛肉面（铁西店）', '沈阳市铁西区兴华南街', '牛肉面米粉', 'https://placehold.co/400x300/FFE0B2/5D4037?text=Noodles', 8, 1.00, 20.00, NULL);
INSERT INTO `business` VALUES (10019, '123', '宏状元粥铺（沈河店）', '沈阳市沈河区青年大街', '粥品包子', 'https://placehold.co/400x300/E8F5E9/2E7D32?text=Porridge', 9, 1.00, 15.00, NULL);

-- ----------------------------
-- Table structure for cart
-- ----------------------------
DROP TABLE IF EXISTS `cart`;
CREATE TABLE `cart`  (
  `cartId` int NOT NULL AUTO_INCREMENT COMMENT '无意义编号',
  `foodId` int NOT NULL COMMENT '食品编号',
  `businessId` int NOT NULL COMMENT '所属商家编号',
  `userId` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '所属用户编号',
  `quantity` int NOT NULL COMMENT '同一类型食品的购买数量',
  PRIMARY KEY (`cartId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 103 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of cart
-- ----------------------------

-- ----------------------------
-- Table structure for deliveryaddress
-- ----------------------------
DROP TABLE IF EXISTS `deliveryaddress`;
CREATE TABLE `deliveryaddress`  (
  `daId` int NOT NULL AUTO_INCREMENT COMMENT '送货地址编号',
  `contactName` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '联系人姓名',
  `contactSex` int NOT NULL COMMENT '联系人性别',
  `contactTel` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '联系人电话',
  `address` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '送货地址',
  `userId` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '所属用户编号',
  PRIMARY KEY (`daId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of deliveryaddress
-- ----------------------------
INSERT INTO `deliveryaddress` VALUES (1, '张三丰', 1, '11111111111', '沈阳市浑南新区彩霞街1-56号', '11111111111');
INSERT INTO `deliveryaddress` VALUES (2, '丁文元', 1, '12345671111', '荣吉大街瑞福里4号', '12345671111');
INSERT INTO `deliveryaddress` VALUES (3, '王德成', 1, '12345672222', '丁字沽12楼4门301', '12345672222');
INSERT INTO `deliveryaddress` VALUES (4, '111', 1, '111', '111', '1111111');
INSERT INTO `deliveryaddress` VALUES (5, '111', 1, '111', '111', '111');
INSERT INTO `deliveryaddress` VALUES (6, '张永豪', 1, '18822597204', '天津市天津大学北洋园校区', '18822597204');
INSERT INTO `deliveryaddress` VALUES (8, 'zhan', 1, '13920021352', 'sda', '13920021352');
INSERT INTO `deliveryaddress` VALUES (9, '123', 1, '123', '123', '13920027826');
INSERT INTO `deliveryaddress` VALUES (10, 'zhang', 1, '18337097097', 'aaa', '18337097097');
INSERT INTO `deliveryaddress` VALUES (11, '小谷', 1, '17796918619', '科大', '17796918619');
INSERT INTO `deliveryaddress` VALUES (12, '11111', 1, '111', '111', '17796918611');
INSERT INTO `deliveryaddress` VALUES (13, '小谷', 1, '17796918619', '河北师范大学', '17796918619');

-- ----------------------------
-- Table structure for food
-- ----------------------------
DROP TABLE IF EXISTS `food`;
CREATE TABLE `food`  (
  `foodId` int NOT NULL AUTO_INCREMENT COMMENT '食品编号',
  `foodName` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '食品名称',
  `foodExplain` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '食品介绍',
  `foodImg` mediumtext CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '食品图片',
  `foodPrice` decimal(5, 2) NOT NULL COMMENT '食品价格',
  `businessId` int NOT NULL COMMENT '所属商家编号',
  `remarks` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`foodId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 63 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of food
-- ----------------------------
INSERT INTO `food` VALUES (13, '巨无霸套餐', '经典汉堡+薯条+可乐', 'https://placehold.co/300x300/FFE0B2/5D4037?text=Burger', 32.00, 10003, NULL);
INSERT INTO `food` VALUES (14, '麦香鸡套餐', '麦香鸡+中薯+中可乐', 'https://placehold.co/300x300/FFE0B2/5D4037?text=Burger', 28.00, 10003, NULL);
INSERT INTO `food` VALUES (15, '麦乐鸡块(10块)', '酥脆鸡块配酸甜酱', 'https://placehold.co/300x300/FFE0B2/5D4037?text=Chicken', 18.00, 10003, NULL);
INSERT INTO `food` VALUES (16, '双层吉士汉堡', '双层芝士双层牛肉', 'https://placehold.co/300x300/FFE0B2/5D4037?text=Burger', 25.00, 10003, NULL);
INSERT INTO `food` VALUES (17, '石锅拌饭', '韩式经典石锅拌饭', 'https://placehold.co/300x300/FFF8E1/F9A825?text=Rice', 22.00, 10004, NULL);
INSERT INTO `food` VALUES (18, '金枪鱼拌饭', '金枪鱼+海苔+蔬菜', 'https://placehold.co/300x300/FFF8E1/F9A825?text=Rice', 26.00, 10004, NULL);
INSERT INTO `food` VALUES (19, '泡菜拌饭', '韩式泡菜风味', 'https://placehold.co/300x300/FFF8E1/F9A825?text=Rice', 20.00, 10004, NULL);
INSERT INTO `food` VALUES (20, '羊肉大串(5串)', '新疆风味烤羊肉', 'https://placehold.co/300x300/FFEBEE/C62828?text=Kebab', 35.00, 10005, NULL);
INSERT INTO `food` VALUES (21, '烤鸡翅(4串)', '蜜汁烤鸡翅', 'https://placehold.co/300x300/FFE0B2/5D4037?text=Chicken', 22.00, 10005, NULL);
INSERT INTO `food` VALUES (22, '炸土豆片', '酥脆炸土豆', 'https://placehold.co/300x300/FFE0B2/5D4037?text=Burger', 12.00, 10005, NULL);
INSERT INTO `food` VALUES (23, '招牌排骨饭', '秘制排骨+米饭+小菜', 'https://placehold.co/300x300/EFEBE9/4E342E?text=Ribs', 28.00, 10006, NULL);
INSERT INTO `food` VALUES (24, '红烧排骨饭', '浓香红烧口味', 'https://placehold.co/300x300/EFEBE9/4E342E?text=Ribs', 26.00, 10006, NULL);
INSERT INTO `food` VALUES (25, '杨枝甘露', '芒果西柚椰奶', 'https://placehold.co/300x300/FCE4EC/C2185B?text=Drink', 18.00, 10007, NULL);
INSERT INTO `food` VALUES (26, '珍珠奶茶', '经典珍珠奶茶大杯', 'https://placehold.co/300x300/FCE4EC/C2185B?text=Drink', 15.00, 10007, NULL);
INSERT INTO `food` VALUES (27, '芒果冰淇淋', '新鲜芒果冰淇淋', 'https://images.unsplash.com/photo-1560008581-0987c4d8e64a?w=300', 22.00, 10007, NULL);
INSERT INTO `food` VALUES (28, '综合水果捞', '多种新鲜水果酸奶', 'https://placehold.co/300x300/F1F8E9/689F38?text=Fruit', 25.00, 10008, NULL);
INSERT INTO `food` VALUES (29, '芒果西米露', '芒果+西米+椰奶', 'https://placehold.co/300x300/F1F8E9/689F38?text=Fruit', 20.00, 10008, NULL);
INSERT INTO `food` VALUES (30, '京酱肉丝春饼', '京酱肉丝+春饼10张', 'https://placehold.co/300x300/FFFDE7/F9A825?text=Pancake', 38.00, 10009, NULL);
INSERT INTO `food` VALUES (31, '鱼香肉丝春饼', '鱼香肉丝+春饼', 'https://placehold.co/300x300/FFFDE7/F9A825?text=Pancake', 36.00, 10009, NULL);
INSERT INTO `food` VALUES (32, '招牌套餐A', '人气推荐套餐', 'https://placehold.co/300x300/E3F2FD/1565C0?text=Meal', 25.00, 10010, NULL);
INSERT INTO `food` VALUES (33, '招牌套餐B', '超值组合套餐', 'https://placehold.co/300x300/E3F2FD/1565C0?text=Meal', 28.00, 10010, NULL);
INSERT INTO `food` VALUES (34, '劲脆鸡腿堡套餐', '汉堡+薯条+可乐', 'https://placehold.co/300x300/FFE0B2/5D4037?text=Burger', 35.00, 10011, NULL);
INSERT INTO `food` VALUES (35, '吮指原味鸡(2块)', '经典脆皮鸡', 'https://placehold.co/300x300/FFE0B2/5D4037?text=Chicken', 26.00, 10011, NULL);
INSERT INTO `food` VALUES (36, '葡式蛋挞(2个)', '葡式风味蛋挞', 'https://placehold.co/300x300/FFF8E1/F9A825?text=Egg', 14.00, 10011, NULL);
INSERT INTO `food` VALUES (37, '鲜虾水饺(15只)', '整虾馅饺子', 'https://placehold.co/300x300/E8F5E9/2E7D32?text=Dumpling', 32.00, 10012, NULL);
INSERT INTO `food` VALUES (38, '三鲜水饺(15只)', '虾仁三鲜馅', 'https://placehold.co/300x300/E8F5E9/2E7D32?text=Dumpling', 24.00, 10012, NULL);
INSERT INTO `food` VALUES (39, '自选麻辣烫(500g)', '荤素自选麻辣烫', 'https://placehold.co/300x300/FFEBEE/C62828?text=Malatang', 22.00, 10013, NULL);
INSERT INTO `food` VALUES (40, '麻辣拌', '东北麻辣拌', 'https://placehold.co/300x300/FFEBEE/C62828?text=Malatang', 20.00, 10013, NULL);
INSERT INTO `food` VALUES (41, '珍珠奶茶', '大杯珍珠奶茶', 'https://placehold.co/300x300/FCE4EC/C2185B?text=Drink', 8.00, 10014, NULL);
INSERT INTO `food` VALUES (42, '柠檬水', '冰鲜柠檬水', 'https://placehold.co/300x300/F3E5F5/7B1FA2?text=Tea', 6.00, 10014, NULL);
INSERT INTO `food` VALUES (43, '草莓奶昔', '草莓冰淇淋奶昔', 'https://placehold.co/300x300/FCE4EC/C2185B?text=Drink', 10.00, 10014, NULL);
INSERT INTO `food` VALUES (44, '招牌黄焖鸡', '黄焖鸡+米饭', 'https://placehold.co/300x300/EFEBE9/4E342E?text=Ribs', 22.00, 10015, NULL);
INSERT INTO `food` VALUES (45, '黄焖排骨', '黄焖排骨+米饭', 'https://placehold.co/300x300/EFEBE9/4E342E?text=Ribs', 26.00, 10015, NULL);
INSERT INTO `food` VALUES (46, '甜豆浆', '现磨甜豆浆', 'https://images.unsplash.com/photo-1517686469429-8bdb88b9f907?w=300', 5.00, 10016, NULL);
INSERT INTO `food` VALUES (47, '咸豆浆', '咸香豆浆', 'https://images.unsplash.com/photo-1517686469429-8bdb88b9f907?w=300', 6.00, 10016, NULL);
INSERT INTO `food` VALUES (48, '油条(2根)', '酥脆油条', 'https://images.unsplash.com/photo-1586190848861-99aa4a171e82?w=300', 8.00, 10016, NULL);
INSERT INTO `food` VALUES (49, '包子(3个)', '鲜肉包子', 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=300', 10.00, 10016, NULL);
INSERT INTO `food` VALUES (50, '皮蛋瘦肉粥', '经典早餐粥', 'https://images.unsplash.com/photo-1547592180-85f173990dc2?w=300', 12.00, 10016, NULL);
INSERT INTO `food` VALUES (51, '茶叶蛋', '五香茶叶蛋', 'https://images.unsplash.com/photo-1582722872445-44dc5f7e3c8f?w=300', 4.00, 10016, NULL);
INSERT INTO `food` VALUES (52, '同城代购', '帮买帮送', 'https://placehold.co/300x300/E3F2FD/1565C0?text=Buy', 5.00, 10017, NULL);
INSERT INTO `food` VALUES (53, '文件送达', '急件配送', 'https://placehold.co/300x300/E3F2FD/1565C0?text=Document', 8.00, 10017, NULL);
INSERT INTO `food` VALUES (54, '代排队', '代取号排队', 'https://placehold.co/300x300/E3F2FD/1565C0?text=Queue', 10.00, 10017, NULL);
INSERT INTO `food` VALUES (55, '红烧牛肉面', '招牌牛肉面', 'https://placehold.co/300x300/FFE0B2/5D4037?text=BeefNoodle', 22.00, 10018, NULL);
INSERT INTO `food` VALUES (56, '酸辣粉', '酸辣爽口', 'https://placehold.co/300x300/FFEBEE/C62828?text=HotNoodle', 18.00, 10018, NULL);
INSERT INTO `food` VALUES (57, '重庆小面', '麻辣小面', 'https://placehold.co/300x300/FFEBEE/C62828?text=XiaoMian', 16.00, 10018, NULL);
INSERT INTO `food` VALUES (58, '番茄鸡蛋面', '家常口味', 'https://placehold.co/300x300/FFE0B2/5D4037?text=Noodle', 15.00, 10018, NULL);
INSERT INTO `food` VALUES (59, '皮蛋瘦肉粥', '熬制浓香', 'https://placehold.co/300x300/EFEBE9/4E342E?text=Porridge', 12.00, 10019, NULL);
INSERT INTO `food` VALUES (60, '八宝粥', '营养八宝', 'https://placehold.co/300x300/FFF3E0/E65100?text=Porridge', 10.00, 10019, NULL);
INSERT INTO `food` VALUES (61, '鲜肉包(4个)', '皮薄馅大', 'https://placehold.co/300x300/E8F5E9/2E7D32?text=Bun', 14.00, 10019, NULL);
INSERT INTO `food` VALUES (62, '豆沙包(4个)', '香甜豆沙', 'https://placehold.co/300x300/FCE4EC/C2185B?text=Bun', 12.00, 10019, NULL);

-- ----------------------------
-- Table structure for orderdetailet
-- ----------------------------
DROP TABLE IF EXISTS `orderdetailet`;
CREATE TABLE `orderdetailet`  (
  `odId` int NOT NULL AUTO_INCREMENT COMMENT '订单明细编号',
  `orderId` int NOT NULL COMMENT '所属订单编号',
  `foodId` int NOT NULL COMMENT '食品编号',
  `quantity` int NOT NULL COMMENT '数量',
  PRIMARY KEY (`odId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 114 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of orderdetailet
-- ----------------------------
INSERT INTO `orderdetailet` VALUES (1, 1, 1, 2);
INSERT INTO `orderdetailet` VALUES (2, 1, 3, 1);
INSERT INTO `orderdetailet` VALUES (3, 2, 1, 3);
INSERT INTO `orderdetailet` VALUES (4, 2, 2, 1);
INSERT INTO `orderdetailet` VALUES (5, 3, 10, 1);
INSERT INTO `orderdetailet` VALUES (6, 3, 12, 3);
INSERT INTO `orderdetailet` VALUES (7, 4, 1, 2);
INSERT INTO `orderdetailet` VALUES (8, 5, 1, 3);
INSERT INTO `orderdetailet` VALUES (9, 5, 2, 3);
INSERT INTO `orderdetailet` VALUES (10, 6, 6, 2);
INSERT INTO `orderdetailet` VALUES (11, 7, 1, 2);
INSERT INTO `orderdetailet` VALUES (12, 8, 1, 5);
INSERT INTO `orderdetailet` VALUES (13, 9, 1, 3);
INSERT INTO `orderdetailet` VALUES (14, 10, 1, 2);
INSERT INTO `orderdetailet` VALUES (15, 11, 1, 1);
INSERT INTO `orderdetailet` VALUES (16, 11, 2, 1);
INSERT INTO `orderdetailet` VALUES (17, 12, 1, 1);
INSERT INTO `orderdetailet` VALUES (18, 12, 2, 1);
INSERT INTO `orderdetailet` VALUES (19, 13, 1, 1);
INSERT INTO `orderdetailet` VALUES (20, 14, 1, 2);
INSERT INTO `orderdetailet` VALUES (21, 15, 1, 2);
INSERT INTO `orderdetailet` VALUES (22, 16, 1, 1);
INSERT INTO `orderdetailet` VALUES (23, 16, 2, 1);
INSERT INTO `orderdetailet` VALUES (24, 17, 1, 2);
INSERT INTO `orderdetailet` VALUES (25, 18, 1, 2);
INSERT INTO `orderdetailet` VALUES (26, 19, 1, 5);
INSERT INTO `orderdetailet` VALUES (27, 19, 2, 2);
INSERT INTO `orderdetailet` VALUES (28, 20, 1, 2);
INSERT INTO `orderdetailet` VALUES (29, 21, 1, 2);
INSERT INTO `orderdetailet` VALUES (30, 22, 1, 2);
INSERT INTO `orderdetailet` VALUES (31, 23, 2, 3);
INSERT INTO `orderdetailet` VALUES (32, 24, 1, 1);
INSERT INTO `orderdetailet` VALUES (33, 25, 1, 2);
INSERT INTO `orderdetailet` VALUES (34, 26, 1, 1);
INSERT INTO `orderdetailet` VALUES (35, 26, 2, 1);
INSERT INTO `orderdetailet` VALUES (36, 26, 3, 1);
INSERT INTO `orderdetailet` VALUES (37, 26, 4, 1);
INSERT INTO `orderdetailet` VALUES (38, 26, 5, 1);
INSERT INTO `orderdetailet` VALUES (39, 26, 6, 1);
INSERT INTO `orderdetailet` VALUES (40, 27, 4, 1);
INSERT INTO `orderdetailet` VALUES (41, 28, 1, 2);
INSERT INTO `orderdetailet` VALUES (42, 29, 11, 2);
INSERT INTO `orderdetailet` VALUES (43, 30, 1, 2);
INSERT INTO `orderdetailet` VALUES (44, 31, 1, 2);
INSERT INTO `orderdetailet` VALUES (45, 32, 10, 1);
INSERT INTO `orderdetailet` VALUES (46, 32, 11, 1);
INSERT INTO `orderdetailet` VALUES (47, 33, 1, 1);
INSERT INTO `orderdetailet` VALUES (48, 33, 1, 1);
INSERT INTO `orderdetailet` VALUES (49, 34, 1, 1);
INSERT INTO `orderdetailet` VALUES (50, 34, 1, 1);
INSERT INTO `orderdetailet` VALUES (51, 35, 1, 1);
INSERT INTO `orderdetailet` VALUES (52, 35, 1, 1);
INSERT INTO `orderdetailet` VALUES (53, 36, 1, 1);
INSERT INTO `orderdetailet` VALUES (54, 36, 1, 1);
INSERT INTO `orderdetailet` VALUES (55, 36, 1, 1);
INSERT INTO `orderdetailet` VALUES (56, 36, 1, 1);
INSERT INTO `orderdetailet` VALUES (57, 37, 3, 3);
INSERT INTO `orderdetailet` VALUES (58, 38, 1, 3);
INSERT INTO `orderdetailet` VALUES (59, 39, 1, 2);
INSERT INTO `orderdetailet` VALUES (60, 40, 1, 2);
INSERT INTO `orderdetailet` VALUES (61, 41, 1, 2);
INSERT INTO `orderdetailet` VALUES (62, 42, 1, 2);
INSERT INTO `orderdetailet` VALUES (63, 43, 1, 2);
INSERT INTO `orderdetailet` VALUES (64, 44, 1, 2);
INSERT INTO `orderdetailet` VALUES (65, 45, 1, 2);
INSERT INTO `orderdetailet` VALUES (66, 46, 1, 2);
INSERT INTO `orderdetailet` VALUES (67, 47, 1, 2);
INSERT INTO `orderdetailet` VALUES (68, 48, 1, 2);
INSERT INTO `orderdetailet` VALUES (69, 49, 1, 2);
INSERT INTO `orderdetailet` VALUES (70, 50, 1, 2);
INSERT INTO `orderdetailet` VALUES (71, 51, 1, 1);
INSERT INTO `orderdetailet` VALUES (72, 52, 1, 1);
INSERT INTO `orderdetailet` VALUES (73, 53, 1, 2);
INSERT INTO `orderdetailet` VALUES (74, 54, 1, 2);
INSERT INTO `orderdetailet` VALUES (75, 55, 1, 11);
INSERT INTO `orderdetailet` VALUES (76, 56, 1, 1);
INSERT INTO `orderdetailet` VALUES (77, 57, 1, 1);
INSERT INTO `orderdetailet` VALUES (78, 58, 10, 3);
INSERT INTO `orderdetailet` VALUES (79, 59, 1, 3);
INSERT INTO `orderdetailet` VALUES (80, 60, 1, 3);
INSERT INTO `orderdetailet` VALUES (81, 61, 1, 12);
INSERT INTO `orderdetailet` VALUES (82, 62, 1, 1);
INSERT INTO `orderdetailet` VALUES (83, 63, 1, 1);
INSERT INTO `orderdetailet` VALUES (84, 64, 1, 1);
INSERT INTO `orderdetailet` VALUES (85, 65, 1, 1);
INSERT INTO `orderdetailet` VALUES (86, 66, 1, 1);
INSERT INTO `orderdetailet` VALUES (87, 67, 1, 3);
INSERT INTO `orderdetailet` VALUES (88, 68, 1, 1);
INSERT INTO `orderdetailet` VALUES (89, 69, 1, 2);
INSERT INTO `orderdetailet` VALUES (90, 70, 1, 1);
INSERT INTO `orderdetailet` VALUES (91, 71, 1, 1);
INSERT INTO `orderdetailet` VALUES (92, 72, 1, 1);
INSERT INTO `orderdetailet` VALUES (93, 73, 1, 1);
INSERT INTO `orderdetailet` VALUES (94, 74, 1, 1);
INSERT INTO `orderdetailet` VALUES (95, 75, 1, 1);
INSERT INTO `orderdetailet` VALUES (96, 75, 2, 1);
INSERT INTO `orderdetailet` VALUES (97, 76, 10, 1);
INSERT INTO `orderdetailet` VALUES (98, 76, 11, 1);
INSERT INTO `orderdetailet` VALUES (99, 77, 1, 1);
INSERT INTO `orderdetailet` VALUES (100, 78, 10, 1);
INSERT INTO `orderdetailet` VALUES (101, 78, 11, 1);
INSERT INTO `orderdetailet` VALUES (102, 78, 12, 1);
INSERT INTO `orderdetailet` VALUES (103, 79, 1, 1);
INSERT INTO `orderdetailet` VALUES (104, 80, 1, 1);
INSERT INTO `orderdetailet` VALUES (105, 81, 1, 1);
INSERT INTO `orderdetailet` VALUES (106, 82, 1, 1);
INSERT INTO `orderdetailet` VALUES (107, 83, 10, 1);
INSERT INTO `orderdetailet` VALUES (108, 83, 11, 1);
INSERT INTO `orderdetailet` VALUES (109, 84, 1, 1);
INSERT INTO `orderdetailet` VALUES (110, 85, 1, 1);
INSERT INTO `orderdetailet` VALUES (111, 86, 1, 1);
INSERT INTO `orderdetailet` VALUES (112, 87, 1, 1);
INSERT INTO `orderdetailet` VALUES (113, 88, 1, 1);

-- ----------------------------
-- Table structure for orders
-- ----------------------------
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders`  (
  `orderId` int NOT NULL AUTO_INCREMENT COMMENT '订单编号',
  `userId` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户编号',
  `businessId` int NOT NULL COMMENT '商家编号',
  `orderDate` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '订购日期',
  `orderTotal` decimal(7, 2) NOT NULL COMMENT '订单总价',
  `daId` int NOT NULL COMMENT '送货地址编号',
  `orderState` int NOT NULL DEFAULT 0 COMMENT '订单状态（0：未支付； 1：已支付）',
  PRIMARY KEY (`orderId`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 89 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of orders
-- ----------------------------
INSERT INTO `orders` VALUES (1, '1111111', 10001, '2023-08-29 19:19:11', 55.00, 4, 1);
INSERT INTO `orders` VALUES (2, '1111111', 10001, '2023-08-29 21:06:15', 66.00, 4, 1);
INSERT INTO `orders` VALUES (3, '1111111', 10002, '2023-08-29 21:06:42', 46.50, 4, 1);
INSERT INTO `orders` VALUES (4, '1111111', 10001, '2023-08-29 21:09:10', 35.20, 4, 1);
INSERT INTO `orders` VALUES (5, '1111111', 10001, '2023-08-29 21:09:46', 96.30, 4, 0);
INSERT INTO `orders` VALUES (6, '1111111', 10001, '2023-08-29 21:10:34', 35.00, 4, 1);
INSERT INTO `orders` VALUES (7, '111', 10001, '2023-08-31 19:03:57', 35.20, 5, 1);
INSERT INTO `orders` VALUES (8, '111', 10001, '2023-08-31 19:55:29', 83.50, 5, 0);
INSERT INTO `orders` VALUES (9, '111', 10001, '2023-08-31 20-04-58', 51.30, 5, 0);
INSERT INTO `orders` VALUES (10, '111', 10001, '2023-08-31 21-43-26', 35.20, 5, 0);
INSERT INTO `orders` VALUES (11, '18822597204', 10001, '2023-09-01 19-26-50', 34.10, 6, 1);
INSERT INTO `orders` VALUES (12, '12345671111', 10001, '2023-09-01 20-14-43', 34.10, 2, 0);
INSERT INTO `orders` VALUES (13, '1111111', 10001, '2023-09-02 13-14-41', 19.10, 6, 1);
INSERT INTO `orders` VALUES (14, '18822597204', 10001, '2023-09-02 14-19-40', 35.20, 6, 0);
INSERT INTO `orders` VALUES (15, '18822597204', 10001, '2023-09-02 14-19-54', 35.20, 6, 0);
INSERT INTO `orders` VALUES (16, '18822597204', 10001, '2023-09-02 14-20-50', 34.10, 6, 0);
INSERT INTO `orders` VALUES (17, '18822597204', 10001, '2023-09-03 17-25-39', 35.00, 6, 0);
INSERT INTO `orders` VALUES (18, '18337097097', 10001, '2023-09-05 11-52-55', 35.00, 7, 1);
INSERT INTO `orders` VALUES (19, '18337097097', 10001, '2023-09-05 12-35-49', 113.00, 7, 1);
INSERT INTO `orders` VALUES (20, '18337097097', 10001, '2023-09-05 12-39-17', 35.00, 7, 1);
INSERT INTO `orders` VALUES (21, '18337097097', 10001, '2023-09-05 12-40-01', 35.00, 7, 1);
INSERT INTO `orders` VALUES (22, '18337097097', 10001, '2023-09-05 12-45-09', 35.00, 7, 1);
INSERT INTO `orders` VALUES (23, '18337097097', 10001, '2023-09-05 12-58-46', 48.00, 7, 1);
INSERT INTO `orders` VALUES (24, '18822597204', 10001, '2023-09-05 18-17-27', 19.00, 6, 0);
INSERT INTO `orders` VALUES (25, '18822597204', 10001, '2023-09-05 20-45-24', 35.00, 6, 0);
INSERT INTO `orders` VALUES (26, '18337097097', 10001, '2023-09-05 20-59-18', 100.00, 7, 1);
INSERT INTO `orders` VALUES (27, '18337097097', 10001, '2023-09-05 22-57-13', 18.00, 7, 1);
INSERT INTO `orders` VALUES (28, '18337097097', 10001, '2023-09-05 22-59-58', 35.00, 7, 1);
INSERT INTO `orders` VALUES (29, '18822597204', 10002, '2023-09-06 09-26-46', 30.50, 6, 0);
INSERT INTO `orders` VALUES (30, '18822597204', 10001, '2023-09-06 09-47-41', 35.00, 6, 0);
INSERT INTO `orders` VALUES (31, '18822597204', 10001, '2023-09-06 10:26:33', 35.00, 6, 0);
INSERT INTO `orders` VALUES (32, '18822597204', 10002, '2023-09-06 10:27:13', 24.50, 6, 0);
INSERT INTO `orders` VALUES (33, '13920021352', 10001, '2023-09-06 13:39:19', 35.00, 8, 0);
INSERT INTO `orders` VALUES (34, '13920027826', 10001, '2023-09-06 13:48:13', 35.00, 9, 0);
INSERT INTO `orders` VALUES (35, '13920027826', 10001, '2023-09-06 13:51:12', 35.00, 9, 0);
INSERT INTO `orders` VALUES (36, '13920027826', 10001, '2023-09-06 14:15:20', 67.40, 9, 0);
INSERT INTO `orders` VALUES (37, '18337097097', 10001, '2023-09-15 22-30-20', 63.00, 10, 1);
INSERT INTO `orders` VALUES (38, '18337097097', 10001, '2023-09-15 22-36-01', 51.30, 10, 1);
INSERT INTO `orders` VALUES (39, '18337097097', 10001, '2023-09-15 22-39-29', 35.20, 10, 1);
INSERT INTO `orders` VALUES (40, '18337097097', 10001, '2023-09-15 22-47-10', 35.20, 10, 1);
INSERT INTO `orders` VALUES (41, '18337097097', 10001, '2023-09-15 22-54-43', 35.20, 10, 1);
INSERT INTO `orders` VALUES (42, '18337097097', 10001, '2023-09-15 23-15-24', 35.20, 10, 1);
INSERT INTO `orders` VALUES (43, '18337097097', 10001, '2023-09-15 23-15-47', 35.20, 10, 1);
INSERT INTO `orders` VALUES (44, '18337097097', 10001, '2023-09-15 23-15-57', 35.20, 10, 1);
INSERT INTO `orders` VALUES (45, '18337097097', 10001, '2023-09-15 23-27-10', 35.20, 10, 1);
INSERT INTO `orders` VALUES (46, '18337097097', 10001, '2023-09-15 23-28-07', 35.20, 10, 1);
INSERT INTO `orders` VALUES (47, '18337097097', 10001, '2023-09-15 23-28-34', 35.20, 10, 1);
INSERT INTO `orders` VALUES (48, '18337097097', 10001, '2023-09-15 23-29-56', 35.20, 10, 1);
INSERT INTO `orders` VALUES (49, '18337097097', 10001, '2023-09-15 23-31-05', 35.20, 10, 0);
INSERT INTO `orders` VALUES (50, '18337097097', 10001, '2023-09-15 23-31-31', 35.20, 10, 0);
INSERT INTO `orders` VALUES (51, '18337097097', 10001, '2023-09-15 23-32-35', 19.10, 10, 1);
INSERT INTO `orders` VALUES (52, '18337097097', 10001, '2023-09-15 23-32-44', 19.10, 10, 1);
INSERT INTO `orders` VALUES (53, '18337097097', 10001, '2023-09-15 23-34-16', 35.20, 10, 1);
INSERT INTO `orders` VALUES (54, '18337097097', 10001, '2023-09-15 23-37-41', 35.20, 10, 1);
INSERT INTO `orders` VALUES (55, '18337097097', 10001, '2023-09-15 23-38-42', 180.10, 10, 1);
INSERT INTO `orders` VALUES (56, '17796918619', 10001, '2025-06-26 17:45:09', 19.10, 11, 1);
INSERT INTO `orders` VALUES (57, '17796918619', 10001, '2025-06-26 17:48:07', 19.10, 11, 1);
INSERT INTO `orders` VALUES (58, '17796918619', 10002, '2025-06-26 18:22:51', 26.50, 11, 1);
INSERT INTO `orders` VALUES (59, '17796918619', 10001, '2025-06-26 18:31:31', 51.30, 11, 1);
INSERT INTO `orders` VALUES (60, '17796918619', 10001, '2025-06-26 18:58:21', 51.30, 11, 1);
INSERT INTO `orders` VALUES (61, '17796918619', 10001, '2025-06-26 18:59:14', 196.20, 11, 1);
INSERT INTO `orders` VALUES (62, '17796918619', 10001, '2025-06-26 20:37:14', 19.10, 11, 1);
INSERT INTO `orders` VALUES (63, '17796918619', 10001, '2025-06-26 20:50:07', 19.10, 11, 1);
INSERT INTO `orders` VALUES (64, '17796918619', 10001, '2025-06-26 23:19:56', 19.10, 11, 1);
INSERT INTO `orders` VALUES (65, '17796918619', 10001, '2025-06-26 23:20:05', 19.10, 11, 1);
INSERT INTO `orders` VALUES (66, '17796918619', 10001, '2025-06-26 23:24:11', 19.10, 11, 1);
INSERT INTO `orders` VALUES (67, '17796918619', 10001, '2025-06-27 09:16:54', 51.30, 11, 1);
INSERT INTO `orders` VALUES (68, '17796918619', 10001, '2025-06-27 10:33:50', 19.10, 11, 1);
INSERT INTO `orders` VALUES (69, '17796918619', 10001, '2025-06-27 10:36:55', 35.20, 11, 1);
INSERT INTO `orders` VALUES (70, '17796918619', 10001, '2025-06-27 10:41:40', 19.10, 11, 1);
INSERT INTO `orders` VALUES (71, '17796918619', 10001, '2025-06-27 10:44:38', 19.10, 11, 1);
INSERT INTO `orders` VALUES (72, '17796918619', 10001, '2025-06-29 17:42:37', 19.10, 11, 1);
INSERT INTO `orders` VALUES (73, '17796918611', 10001, '2025-06-29 17:44:20', 19.10, 12, 1);
INSERT INTO `orders` VALUES (74, '17796918619', 10001, '2026-03-17 20:12:23', 19.10, 11, 1);
INSERT INTO `orders` VALUES (75, '17796918619', 10001, '2026-03-17 20:15:59', 34.30, 11, 1);
INSERT INTO `orders` VALUES (76, '17796918619', 10002, '2026-03-17 20:16:38', 24.50, 11, 1);
INSERT INTO `orders` VALUES (77, '17796918619', 10001, '2026-03-17 20:21:41', 19.10, 11, 1);
INSERT INTO `orders` VALUES (78, '17796918619', 10002, '2026-03-17 20:24:13', 36.50, 11, 1);
INSERT INTO `orders` VALUES (79, '17796918619', 10001, '2026-03-17 20:27:37', 19.10, 11, 1);
INSERT INTO `orders` VALUES (80, '17796918619', 10001, '2026-03-17 20:29:58', 19.10, 11, 1);
INSERT INTO `orders` VALUES (81, '17796918619', 10001, '2026-03-17 20:32:09', 19.10, 11, 1);
INSERT INTO `orders` VALUES (82, '17796918619', 10001, '2026-03-17 20:35:03', 19.10, 11, 1);
INSERT INTO `orders` VALUES (83, '17796918619', 10002, '2026-03-17 20:37:46', 24.50, 11, 1);
INSERT INTO `orders` VALUES (84, '17796918619', 10001, '2026-03-17 20:42:35', 19.10, 11, 3);
INSERT INTO `orders` VALUES (85, '17796918619', 10001, '2026-03-18 15:51:33', 19.10, 11, 1);
INSERT INTO `orders` VALUES (86, '17796918619', 10001, '2026-03-18 16:05:41', 19.10, 11, 1);
INSERT INTO `orders` VALUES (87, '17796918619', 10001, '2026-03-18 16:06:45', 19.10, 11, 1);
INSERT INTO `orders` VALUES (88, '17796918619', 10001, '2026-03-18 16:09:37', 19.10, 11, 1);

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `userId` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户编号',
  `password` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `userName` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户名称',
  `userSex` int NOT NULL DEFAULT 1 COMMENT '用户性别（1：男； 0：女）',
  `userImg` mediumtext CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '用户头像',
  `delTag` int NOT NULL DEFAULT 1 COMMENT '删除标记（1：正常； 0：删除）',
  PRIMARY KEY (`userId`) USING BTREE,
  INDEX `userName`(`userName` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES ('123456789', '111', '111', 1, NULL, 1);
INSERT INTO `user` VALUES ('13800138000', '123456', '测试用户A', 1, NULL, 1);
INSERT INTO `user` VALUES ('13800138001', '123456', '测试用户B', 0, NULL, 1);
INSERT INTO `user` VALUES ('13800138002', '123456', '李明', 1, NULL, 1);
INSERT INTO `user` VALUES ('13800138003', '123456', '王芳', 0, NULL, 1);
INSERT INTO `user` VALUES ('13800138004', '123456', '刘强', 1, NULL, 1);
INSERT INTO `user` VALUES ('13920021352', '123', '1234', 1, NULL, 1);
INSERT INTO `user` VALUES ('13920027826', '123', '152', 1, NULL, 1);
INSERT INTO `user` VALUES ('17796918619', '123456', '小谷', 1, NULL, 1);
INSERT INTO `user` VALUES ('18337097097', 'Asdw1313', 'Asdw1313', 1, 'http://localhost:8081/img/user1.d951aede.png', 1);

INSERT INTO `user` VALUES ('18822597204', '123', '456', 1, NULL, 1);

-- ----------------------------
-- Table structure for virtualwallet
-- ----------------------------
DROP TABLE IF EXISTS `virtualwallet`;
CREATE TABLE `virtualwallet`  (
  `walletId` int NOT NULL,
  `balance` decimal(5, 2) NOT NULL,
  `userId` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  PRIMARY KEY (`walletId`) USING BTREE,
  INDEX `pk`(`userId` ASC) USING BTREE,
  CONSTRAINT `pk` FOREIGN KEY (`userId`) REFERENCES `user` (`userId`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = COMPACT;

-- ----------------------------
-- Records of virtualwallet
-- ----------------------------
INSERT INTO `virtualwallet` VALUES (10010, 100.00, '18337097097');
INSERT INTO `virtualwallet` VALUES (10011, 111.80, '17796918619');
INSERT INTO `virtualwallet` VALUES (10012, 50.00, '13800138000');
INSERT INTO `virtualwallet` VALUES (10013, 50.00, '13800138001');
INSERT INTO `virtualwallet` VALUES (10014, 100.00, '13800138002');
INSERT INTO `virtualwallet` VALUES (10015, 80.00, '13800138003');
INSERT INTO `virtualwallet` VALUES (10016, 60.00, '13800138004');

SET FOREIGN_KEY_CHECKS = 1;
