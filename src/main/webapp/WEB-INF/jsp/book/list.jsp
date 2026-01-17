<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html lang="zh-CN">
<head>
    <title>图书列表 - 校园图书借阅管理系统</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .books-container {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        .books-content {
            flex: 1;
            padding: 30px 20px;
            max-width: 1200px;
            margin: 0 auto;
            width: 100%;
        }

        .search-section {
            background-color: white;
            border-radius: 16px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
            padding: 30px;
            margin-bottom: 30px;
            transition: all 0.3s ease;
        }

        .search-section:hover {
            box-shadow: 0 12px 40px rgba(0, 0, 0, 0.15);
        }

        .search-bar form {
            width: 100%;
            display: flex;
            gap: 15px;
            align-items: center;
            flex-wrap: wrap;
        }

        .search-bar input[type="text"] {
            flex: 1;
            min-width: 300px;
            padding: 14px 20px;
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            font-size: 16px;
            transition: all 0.3s ease;
            background-color: #f9f9f9;
        }

        .search-bar input[type="text"]:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 2px 8px rgba(102, 126, 234, 0.2);
            background-color: white;
        }

        .search-bar input[type="submit"] {
            padding: 14px 30px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 600;
            transition: all 0.3s ease;
            box-shadow: 0 4px 16px rgba(102, 126, 234, 0.2);
        }

        .search-bar input[type="submit"]:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(102, 126, 234, 0.3);
        }

        .categories {
            background-color: white;
            border-radius: 16px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
            padding: 30px;
            margin-bottom: 30px;
            transition: all 0.3s ease;
        }

        .categories:hover {
            box-shadow: 0 12px 40px rgba(0, 0, 0, 0.15);
        }

        .categories h3 {
            margin: 0 0 20px 0;
            font-size: 18px;
            font-weight: 600;
            color: #333;
        }

        .category-list {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
        }

        .category-item {
            padding: 10px 20px;
            background-color: #f0f0f0;
            border-radius: 20px;
            text-decoration: none;
            color: #333;
            transition: all 0.3s ease;
            font-size: 14px;
            font-weight: 500;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
        }

        .category-item:hover, .category-item.active {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(102, 126, 234, 0.3);
        }

        .books-list {
            background-color: white;
            border-radius: 16px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
            padding: 40px;
            transition: all 0.3s ease;
        }

        .books-list:hover {
            box-shadow: 0 12px 40px rgba(0, 0, 0, 0.15);
        }

        .books-list h2 {
            margin: 0 0 30px 0;
            font-size: 24px;
            font-weight: 700;
            color: #333;
            text-align: center;
        }

        .book-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
            gap: 30px;
            margin-bottom: 30px;
        }

        .book-item {
            background-color: #f9f9f9;
            border-radius: 12px;
            padding: 25px;
            text-align: center;
            transition: all 0.3s ease;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
        }

        .book-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
            background-color: white;
        }

        .book-item img {
            max-width: 140px;
            height: 200px;
            object-fit: cover;
            margin-bottom: 20px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
        }

        .book-item:hover img {
            transform: scale(1.05);
        }

        .book-item h4 {
            margin: 0 0 15px 0;
            font-size: 18px;
            font-weight: 600;
            color: #333;
            min-height: 54px;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 0 10px;
        }

        .book-item p {
            margin: 10px 0;
            color: #666;
            font-size: 14px;
        }

        .book-item .price {
            color: #d9534f;
            font-weight: bold;
            font-size: 18px;
            margin: 15px 0;
        }

        .book-item .stock {
            color: #5cb85c;
            font-weight: 500;
            margin: 15px 0;
        }

        .book-item .btn {
            margin-top: 20px;
        }

        .pagination {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            margin-top: 40px;
            flex-wrap: wrap;
        }

        .pagination a {
            padding: 10px 18px;
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            text-decoration: none;
            color: #333;
            transition: all 0.3s ease;
            font-size: 14px;
            font-weight: 500;
        }

        .pagination a:hover:not(.active) {
            border-color: #667eea;
            color: #667eea;
            transform: translateY(-2px);
        }

        .pagination a.active {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-color: #667eea;
            box-shadow: 0 4px 16px rgba(102, 126, 234, 0.2);
        }

        @media (max-width: 768px) {
            .books-content {
                padding: 20px 15px;
            }

            .search-section,
            .categories,
            .books-list {
                padding: 20px;
            }

            .search-bar form {
                flex-direction: column;
                align-items: stretch;
            }

            .search-bar input[type="text"] {
                min-width: unset;
            }

            .search-bar input[type="submit"] {
                width: 100%;
            }

            .category-list {
                justify-content: center;
            }

            .book-grid {
                grid-template-columns: repeat(auto-fill, minmax(180px, 1fr));
                gap: 20px;
            }

            .book-item {
                padding: 20px;
            }

            .book-item h4 {
                font-size: 16px;
                min-height: 48px;
            }

            .pagination {
                gap: 8px;
            }

            .pagination a {
                padding: 8px 14px;
                font-size: 13px;
            }
        }

        @media (max-width: 480px) {
            .book-grid {
                grid-template-columns: 1fr;
            }

            .books-list h2 {
                font-size: 20px;
            }
        }
    </style>
</head>
<body>
    <div class="app">
        <!-- 导航栏 -->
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

        <!-- 主内容区域 -->
        <main class="main-content">
            <div class="books-content">
                <div class="search-section">
                    <div class="search-bar">
                        <form action="${pageContext.request.contextPath}/book/search" method="get">
                            <input type="text" name="keyword" placeholder="搜索图书名称、作者或ISBN" value="${keyword}">
                            <input type="submit" value="搜索">
                        </form>
                    </div>
                </div>

                <div class="categories">
                    <h3>图书分类</h3>
                    <div class="category-list">
                        <a href="${pageContext.request.contextPath}/book/list" class="category-item ${empty currentCategoryId ? 'active' : ''}">全部</a>
                        <c:forEach items="${categories}" var="category">
                            <a href="${pageContext.request.contextPath}/book/category/${category.id}" 
                               class="category-item ${currentCategoryId == category.id ? 'active' : ''}">
                                ${category.name}
                            </a>
                        </c:forEach>
                    </div>
                </div>

                <div class="books-list">
                    <h2>图书列表</h2>
                    <div class="book-grid">
                        <c:forEach items="${pageInfo.list}" var="book">
                            <div class="book-item">
                                <img src="${book.coverImage != null ? book.coverImage : 'https://neeko-copilot.bytedance.net/api/text2image?prompt=book%20cover%20placeholder&size=140x200'}" alt="${book.name}">
                                <h4>${book.name}</h4>
                                <p>作者：${book.author}</p>
                                <p>分类：${book.category.name}</p>
                                <p class="price">价格：¥${book.price}</p>
                                <p class="stock">库存：${book.stock}</p>
                                <a href="${pageContext.request.contextPath}/book/detail/${book.id}" class="btn btn-secondary">查看详情</a>
                            </div>
                        </c:forEach>
                    </div>
                    <div class="pagination">
                        <a href="?pageNum=1">首页</a>
                        <c:if test="${pageInfo.hasPreviousPage}">
                            <a href="?pageNum=${pageInfo.prePage}">上一页</a>
                        </c:if>
                        <c:forEach begin="${pageInfo.navigateFirstPage}" end="${pageInfo.navigateLastPage}" var="num">
                            <a href="?pageNum=${num}" class="${pageInfo.pageNum == num ? 'active' : ''}">${num}</a>
                        </c:forEach>
                        <c:if test="${pageInfo.hasNextPage}">
                            <a href="?pageNum=${pageInfo.nextPage}">下一页</a>
                        </c:if>
                        <a href="?pageNum=${pageInfo.pages}">末页</a>
                    </div>
                </div>
            </div>
        </main>

        <!-- 页脚 -->
        <footer class="footer">
            <div class="footer-container">
                <p>&copy; <%= new java.util.Date().getYear() + 1900 %> 校园图书借阅管理系统 | 版权所有</p>
            </div>
        </footer>
    </div>
</body>
</html>