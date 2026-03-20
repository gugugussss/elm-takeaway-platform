# 外卖平台在线点餐系统

基于 Java + Vue 的前后端分离外卖点餐平台，完整实现用户点餐、购物车、下单支付、订单管理、虚拟钱包、商家管理与后台运营等业务闭环。

## 项目简介

本系统面向三类角色：

| 角色 | 主要功能 |
|------|----------|
| **用户** | 浏览商家、点餐、购物车、下单支付、订单管理、虚拟钱包 |
| **商家** | 登录、食品的增删改查 |
| **管理员** | 商家管理、食品管理（需商家登录） |

适用于课程设计、毕业设计及 Java Web 与 Vue 全栈学习。

## 技术栈

| 层级 | 技术 |
|------|------|
| **后端** | Java 11、Jakarta Servlet 5.0、MySQL 8、JDBC、FastJSON、Maven |
| **前端** | Vue 3、Vue Router、Axios |
| **架构** | 自研 MVC 框架（DispatcherServlet）、前后端分离、RESTful 风格 |

## 快速开始

### 环境要求

- JDK 11+、Node.js 14+、MySQL 8+、Maven 3.6+、Tomcat 9+

### 1. 数据库

```bash
# 创建数据库并导入
mysql -u root -p -e "CREATE DATABASE elm DEFAULT CHARACTER SET utf8mb4;"
mysql -u root -p elm < elm.sql
```

在 `elm/src/main/java/com/atguigu/elm/util/DBUtil.java` 中配置数据库连接。

### 2. 后端

```bash
cd elm
mvn clean package
# 将 target/elm-1.0-SNAPSHOT.war 部署到 Tomcat
```

### 3. 前端

```bash
cd elmclient
npm install
npm run serve
```

### 测试账号

| 角色 | 账号 | 密码 |
|------|------|------|
| 用户 | 17796918619 | 123456 |
| 管理员 | 王磊 | 123 |
| 商家 | 10001 | 123 |

## 项目结构

```
├── elm/          # 后端 (Java Web)
├── elmclient/    # 前端 (Vue 3)
├── elm.sql       # 数据库脚本
└── docs/         # 详细文档（见 [docs/项目介绍.md](docs/项目介绍.md)）
```

本项目仅供学习使用。
