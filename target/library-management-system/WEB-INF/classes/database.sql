-- 创建数据库
CREATE DATABASE IF NOT EXISTS library DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE library;

-- 用户表
CREATE TABLE IF NOT EXISTS user (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
    password VARCHAR(50) NOT NULL COMMENT '密码',
    real_name VARCHAR(50) NOT NULL COMMENT '真实姓名',
    email VARCHAR(100) COMMENT '邮箱',
    phone VARCHAR(20) COMMENT '手机号',
    role VARCHAR(20) DEFAULT 'user' COMMENT '角色：admin, user',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 图书分类表
CREATE TABLE IF NOT EXISTS category (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL UNIQUE COMMENT '分类名称',
    description VARCHAR(200) COMMENT '分类描述',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='图书分类表';

-- 图书表
CREATE TABLE IF NOT EXISTS book (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL COMMENT '书名',
    author VARCHAR(50) NOT NULL COMMENT '作者',
    publisher VARCHAR(100) COMMENT '出版社',
    publish_date DATE COMMENT '出版日期',
    isbn VARCHAR(50) UNIQUE COMMENT 'ISBN号',
    category_id INT NOT NULL COMMENT '分类ID',
    price DECIMAL(10, 2) COMMENT '价格',
    stock INT DEFAULT 0 COMMENT '库存',
    description TEXT COMMENT '图书描述',
    cover_image VARCHAR(200) COMMENT '封面图片路径',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (category_id) REFERENCES category(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='图书表';

-- 借阅记录表
CREATE TABLE IF NOT EXISTS borrow_record (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL COMMENT '用户ID',
    book_id INT NOT NULL COMMENT '图书ID',
    borrow_date DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '借阅日期',
    return_date DATETIME COMMENT '归还日期',
    status VARCHAR(20) DEFAULT 'borrowed' COMMENT '状态：borrowed, returned, overdue',
    create_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (user_id) REFERENCES user(id),
    FOREIGN KEY (book_id) REFERENCES book(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='借阅记录表';

-- 插入初始数据
-- 插入分类数据
INSERT INTO category (name, description) VALUES
('计算机科学', '计算机相关书籍'),
('文学', '文学作品'),
('历史', '历史相关书籍'),
('经济管理', '经济管理类书籍'),
('自然科学', '自然科学类书籍');

-- 插入管理员用户
INSERT INTO user (username, password, real_name, email, phone, role) VALUES
('admin', 'admin', '管理员', 'admin@example.com', '13800138000', 'admin');

-- 插入测试用户
INSERT INTO user (username, password, real_name, email, phone, role) VALUES
('user1', '123456', '张三', 'user1@example.com', '13800138001', 'user');

-- 插入测试图书
INSERT INTO book (name, author, publisher, publish_date, isbn, category_id, price, stock, description) VALUES
('Java核心技术', 'Cay S. Horstmann', '机械工业出版社', '2020-01-01', '9787111641247', 1, 128.00, 10, 'Java编程经典书籍'),
('Python编程：从入门到实践', 'Eric Matthes', '人民邮电出版社', '2019-07-01', '9787115516171', 1, 89.00, 8, 'Python入门经典'),
('活着', '余华', '作家出版社', '2012-08-01', '9787506365437', 2, 20.00, 15, '余华经典作品'),
('中国通史', '吕思勉', '中国友谊出版公司', '2019-01-01', '9787505745586', 3, 68.00, 5, '中国通史经典著作'),
('经济学原理', 'N. Gregory Mankiw', '北京大学出版社', '2015-05-01', '9787301256909', 4, 78.00, 7, '经济学入门经典');
