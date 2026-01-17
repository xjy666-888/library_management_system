# 校园图书借阅管理系统

## 项目介绍
校园图书借阅管理系统是基于SSM（Spring + SpringMVC + MyBatis）框架开发的Web应用，用于实现图书的借阅、归还、管理等功能，旨在提高图书馆管理效率，方便师生借阅图书。

## 技术栈
- **核心框架**：Spring 5.x + SpringMVC 5.x + MyBatis 3.x
- **数据库**：MySQL 8.0
- **前端技术**：HTML/CSS/JavaScript + JSP
- **分页插件**：PageHelper 5.x
- **文件上传**：Apache Commons FileUpload
- **Excel处理**：Apache POI 5.x

## 功能模块

### 1. 用户模块
- 用户注册（含基础数据校验）
- 用户登录（账号密码验证）
- 个人信息修改（密码、联系方式等）

### 2. 图书管理模块
- 图书信息CRUD操作
- 按关键词模糊查询图书
- 按分类查询图书
- 图书列表分页展示

### 3. 借阅管理模块
- 图书借阅操作（需保证库存与借阅记录一致性）
- 图书归还操作
- 借阅记录查询（分页）
- 借阅记录状态管理（借阅中、已归还、逾期）

### 4. 管理员功能
- 图书管理（添加、编辑、删除图书）
- 借阅记录管理

## 数据库设计

### 数据库表结构
1. **user** - 用户表
   - id (主键)
   - username (用户名)
   - password (密码)
   - real_name (真实姓名)
   - email (邮箱)
   - phone (手机号)
   - role (角色：admin, user)
   - create_time (创建时间)
   - update_time (更新时间)

2. **category** - 图书分类表
   - id (主键)
   - name (分类名称)
   - description (分类描述)
   - create_time (创建时间)
   - update_time (更新时间)

3. **book** - 图书表
   - id (主键)
   - name (书名)
   - author (作者)
   - publisher (出版社)
   - publish_date (出版日期)
   - isbn (ISBN号)
   - category_id (分类ID，外键)
   - price (价格)
   - stock (库存)
   - description (图书描述)
   - cover_image (封面图片路径)
   - create_time (创建时间)
   - update_time (更新时间)

4. **borrow_record** - 借阅记录表
   - id (主键)
   - user_id (用户ID，外键)
   - book_id (图书ID，外键)
   - borrow_date (借阅日期)
   - return_date (归还日期)
   - status (状态：borrowed, returned, overdue)
   - create_time (创建时间)
   - update_time (更新时间)

## 项目结构

```
library-management-system
├── src/main/java/com/library
│   ├── controller      # 控制器层
│   ├── dao             # 数据访问层
│   ├── entity          # 实体类
│   └── service         # 业务逻辑层
│       └── impl        # 业务逻辑实现
├── src/main/resources
│   ├── mapper          # MyBatis映射文件
│   ├── database.sql    # 数据库初始化脚本
│   ├── mybatis-config.xml  # MyBatis配置文件
│   ├── spring-mvc.xml  # SpringMVC配置文件
│   └── spring-mybatis.xml  # Spring-MyBatis整合配置
├── src/main/webapp
│   ├── WEB-INF
│   │   ├── views       # JSP视图
│   │   │   ├── book    # 图书相关视图
│   │   │   └── borrow  # 借阅相关视图
│   │   └── web.xml     # Web应用配置
│   └── index.jsp       # 首页
└── pom.xml             # Maven依赖配置
```

## 环境搭建

### 1. 数据库准备
1. 创建数据库 `library`
2. 执行 `src/main/resources/database.sql` 脚本初始化表结构和数据

### 2. 项目配置
1. 修改 `src/main/resources/spring-mybatis.xml` 中的数据库连接信息：
   xml
   <property name="username" value="your_username" />
   <property name="password" value="your_password" />
   

### 3. 部署项目
1. 使用Maven打包项目：`mvn package`
2. 将生成的WAR包部署到Tomcat或其他Web容器
3. 访问 `http://localhost:8080/library-management-system`

## 使用说明

### 1. 用户登录
- 管理员账号：admin / admin
- 测试用户：user1 / 123456

### 2. 功能使用
- **借阅图书**：登录后，在图书列表中选择图书，点击"查看详情"，然后点击"立即借阅"
- **归还图书**：登录后，进入"我的借阅"页面，点击"归还"按钮
- **图书管理**：管理员登录后，进入"图书管理"页面，可进行添加、编辑、删除图书操作

## 核心功能实现

### 1. 图书借阅流程
1. 检查用户是否已借阅该图书
2. 检查图书库存是否充足
3. 减少图书库存
4. 添加借阅记录
5. 提交事务

### 2. 图书归还流程
1. 查询借阅记录
2. 更新借阅记录状态为已归还
3. 增加图书库存
4. 提交事务

### 3. 分页实现
使用PageHelper插件实现分页功能，核心代码：
```java
PageHelper.startPage(pageNum, pageSize);
List<Book> books = bookDao.selectAll();
PageInfo<Book> pageInfo = new PageInfo<>(books);


## 项目特点

1. **采用SSM框架**：实现了分层架构，便于维护和扩展
2. **事务管理**：核心业务（借阅、归还）采用Spring事务管理，保证数据一致性
3. **分页功能**：使用PageHelper插件实现高效分页
4. **响应式设计**：前端页面采用简洁的响应式设计，适配不同设备
5. **权限控制**：区分管理员和普通用户权限

## 扩展功能

1. **文件上传**：支持图书封面图片上传
2. **Excel导入导出**：支持批量导入图书信息，导出借阅报表
3. **邮件通知**：借阅到期提醒
4. **图书推荐**：基于用户借阅记录推荐图书

## 开发工具
- IDE：IntelliJ IDEA
- 数据库工具：Navicat
- 构建工具：Maven

## 许可证

MIT License
