<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html lang="zh-CN">
<head>
    <title>${book.name} - 校园图书借阅管理系统</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .book-detail-view {
            padding: 40px 0;
        }

        .book-detail-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }

        .book-detail-header {
            text-align: center;
            margin-bottom: 40px;
        }

        .book-detail-header h1 {
            font-size: 2.5rem;
            font-weight: 700;
            color: #333;
            margin-bottom: 10px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .book-detail-header p {
            font-size: 1.1rem;
            color: #666;
        }

        .book-detail-card {
            background-color: white;
            border-radius: 16px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
            padding: 40px;
            transition: all 0.3s ease;
        }

        .book-detail-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 40px rgba(0, 0, 0, 0.15);
        }

        .book-detail-content {
            display: flex;
            gap: 40px;
            flex-wrap: wrap;
        }

        .book-cover {
            flex: 0 0 250px;
            background-color: #f9f9f9;
            padding: 20px;
            border-radius: 12px;
            text-align: center;
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
        }

        .book-cover:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.15);
        }

        .book-cover img {
            max-width: 100%;
            height: 350px;
            object-fit: cover;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
        }

        .book-cover:hover img {
            transform: scale(1.05);
        }

        .book-info {
            flex: 1;
            min-width: 300px;
        }

        .book-info h2 {
            margin-top: 0;
            font-size: 2rem;
            color: #333;
            margin-bottom: 20px;
            line-height: 1.3;
        }

        .book-info .meta {
            color: #666;
            margin: 20px 0;
            padding: 20px;
            background-color: #f9f9f9;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
        }

        .book-info .meta p {
            margin: 10px 0;
            font-size: 14px;
            display: flex;
            align-items: center;
        }

        .book-info .meta p strong {
            width: 80px;
            color: #333;
        }

        .book-info .description {
            margin: 25px 0;
            line-height: 1.8;
            padding: 25px;
            background-color: #f9f9f9;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
        }

        .book-info .description h3 {
            margin-top: 0;
            color: #333;
            margin-bottom: 15px;
            font-size: 1.2rem;
            font-weight: 600;
        }

        .book-info .price {
            font-size: 2.5rem;
            color: #667eea;
            font-weight: bold;
            margin: 15px 0;
            text-shadow: 0 2px 4px rgba(102, 126, 234, 0.2);
        }

        .book-info .stock {
            color: #5cb85c;
            margin: 15px 0;
            font-size: 16px;
            font-weight: 500;
        }

        .borrow-btn {
            padding: 14px 40px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 600;
            transition: all 0.3s ease;
            box-shadow: 0 4px 16px rgba(102, 126, 234, 0.2);
            margin-top: 20px;
        }

        .borrow-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(102, 126, 234, 0.3);
        }

        .borrow-btn:disabled {
            background: linear-gradient(135deg, #cccccc 0%, #999999 100%);
            cursor: not-allowed;
            transform: none;
            box-shadow: none;
        }

        .message {
            margin: 20px 0;
            padding: 15px;
            border-radius: 8px;
            font-size: 14px;
            text-align: center;
        }

        .success {
            background-color: #d4edda;
            color: #52c41a;
            border: 1px solid #c3e6cb;
        }

        .error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }

        @media (max-width: 768px) {
            .book-detail-view {
                padding: 20px 0;
            }

            .book-detail-container {
                padding: 0 15px;
            }

            .book-detail-header h1 {
                font-size: 2rem;
            }

            .book-detail-card {
                padding: 20px;
            }

            .book-detail-content {
                flex-direction: column;
                align-items: center;
                gap: 30px;
            }

            .book-cover {
                flex: 1;
                width: 100%;
                max-width: 220px;
            }

            .book-cover img {
                height: 300px;
            }

            .book-info h2 {
                font-size: 1.75rem;
                text-align: center;
            }

            .book-info .price {
                text-align: center;
                font-size: 2rem;
            }

            .book-info .stock {
                text-align: center;
            }

            .borrow-btn {
                display: block;
                width: 100%;
                text-align: center;
                padding: 12px 30px;
            }

            .book-info .meta p {
                flex-direction: column;
                align-items: flex-start;
                gap: 5px;
            }

            .book-info .meta p strong {
                width: auto;
            }
        }

        @media (max-width: 480px) {
            .book-detail-card {
                padding: 15px;
            }

            .book-cover {
                padding: 15px;
            }

            .book-cover img {
                height: 250px;
            }

            .book-info h2 {
                font-size: 1.5rem;
            }

            .book-info .meta,
            .book-info .description {
                padding: 15px;
            }

            .price {
                font-size: 1.75rem !important;
            }
        }
    </style>
</head>
<body>
    <div class="app">
        <header class="header">
            <div class="header-container">
                <div class="header-left">
                    <a href="${pageContext.request.contextPath}/book/list" class="logo">校园图书借阅管理系统</a>
                </div>
                <nav class="header-right">
                    <a href="${pageContext.request.contextPath}/book/list" class="nav-link">首页</a>
                    <a href="${pageContext.request.contextPath}/borrow/my" class="nav-link">我的借阅</a>
                    <a href="${pageContext.request.contextPath}/user/profile" class="nav-link">个人中心</a>
                    <c:if test="${user.role == 'admin'}">
                        <a href="${pageContext.request.contextPath}/book/manage" class="nav-link">图书管理</a>
                        <a href="${pageContext.request.contextPath}/borrow/all" class="nav-link">借阅管理</a>
                    </c:if>
                    <a href="${pageContext.request.contextPath}/user/logout" class="nav-link">退出登录</a>
                </nav>
            </div>
        </header>

        <main class="main-content">
            <div class="book-detail-view">
                <div class="book-detail-container">
                    <div class="book-detail-header">
                        <h1>图书详情</h1>
                        <p>了解图书的详细信息</p>
                    </div>
                    
                    <div class="book-detail-card">
                        <div class="book-detail-content">
                            <div class="book-cover">
                                <img src="${book.coverImage != null ? book.coverImage : 'https://neeko-copilot.bytedance.net/api/text2image?prompt=book%20cover%20placeholder&size=250x350'}" alt="${book.name}">
                            </div>
                            <div class="book-info">
                                <h2>${book.name}</h2>
                                <div class="meta">
                                    <p><strong>作者：</strong>${book.author}</p>
                                    <p><strong>出版社：</strong>${book.publisher}</p>
                                    <p><strong>出版日期：</strong>${book.publishDate}</p>
                                    <p><strong>ISBN：</strong>${book.isbn}</p>
                                    <p><strong>分类：</strong>${book.category.name}</p>
                                </div>
                                <div class="price">¥${book.price}</div>
                                <div class="stock"><strong>库存：</strong>${book.stock} 本</div>
                                <div class="description">
                                    <h3>图书简介</h3>
                                    <p>${book.description}</p>
                                </div>
                                <c:if test="${not empty success}">
                                    <div class="message success">${success}</div>
                                </c:if>
                                <c:if test="${not empty error}">
                                    <div class="message error">${error}</div>
                                </c:if>
                                <form action="${pageContext.request.contextPath}/book/borrow/${book.id}" method="post">
                                    <button type="submit" class="borrow-btn" ${book.stock <= 0 ? 'disabled' : ''}>
                                        ${book.stock <= 0 ? '库存不足' : '立即借阅'}
                                    </button>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>

        <footer class="footer">
            <div class="footer-container">
                <p>&copy; <%= new java.util.Date().getYear() + 1900 %> 校园图书借阅管理系统 | 版权所有</p>
            </div>
        </footer>
    </div>
</body>
</html>