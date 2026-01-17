<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>图书列表 - 校园图书借阅管理系统</title>
    <style>
        :root {
            --primary-color: #6c63ff;
            --secondary-color: #f093fb;
            --accent-color: #5cb85c;
            --text-color: #333;
            --text-light: #666;
            --background-light: #f5f5f5;
            --white: #ffffff;
            --border-radius: 8px;
            --box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            --transition: all 0.3s ease;
        }
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--background-light);
            color: var(--text-color);
            line-height: 1.6;
        }
        .header {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            color: white;
            padding: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: var(--box-shadow);
        }
        .header h1 {
            font-size: 24px;
            font-weight: 600;
        }
        .nav {
            display: flex;
            gap: 20px;
        }
        .nav a {
            color: white;
            text-decoration: none;
            font-weight: 500;
            transition: var(--transition);
            padding: 5px 10px;
            border-radius: 4px;
        }
        .nav a:hover {
            background-color: rgba(255, 255, 255, 0.2);
        }
        .container {
            max-width: 1200px;
            margin: 30px auto;
            padding: 0 20px;
        }
        .search-bar {
            background-color: var(--white);
            padding: 25px;
            border-radius: var(--border-radius);
            box-shadow: var(--box-shadow);
            margin-bottom: 25px;
            display: flex;
            gap: 15px;
            align-items: center;
        }
        .search-bar input[type="text"] {
            flex: 1;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: var(--border-radius);
            font-size: 16px;
            transition: var(--transition);
        }
        .search-bar input[type="text"]:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(108, 99, 255, 0.1);
        }
        .search-bar input[type="submit"] {
            padding: 12px 25px;
            background-color: var(--accent-color);
            color: white;
            border: none;
            border-radius: var(--border-radius);
            cursor: pointer;
            font-size: 16px;
            font-weight: 500;
            transition: var(--transition);
        }
        .search-bar input[type="submit"]:hover {
            background-color: #4cae4c;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(92, 184, 92, 0.3);
        }
        .categories {
            background-color: var(--white);
            padding: 25px;
            border-radius: var(--border-radius);
            box-shadow: var(--box-shadow);
            margin-bottom: 25px;
        }
        .categories h3 {
            margin-top: 0;
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 15px;
            color: var(--text-color);
        }
        .category-list {
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
        }
        .category-item {
            padding: 8px 18px;
            background-color: #f8f9fa;
            border-radius: 20px;
            text-decoration: none;
            color: var(--text-color);
            font-weight: 500;
            transition: var(--transition);
            border: 1px solid #e9ecef;
        }
        .category-item:hover {
            background-color: #e9ecef;
            transform: translateY(-2px);
        }
        .category-item.active {
            background-color: var(--accent-color);
            color: white;
            border-color: var(--accent-color);
        }
        .book-list {
            background-color: var(--white);
            padding: 25px;
            border-radius: var(--border-radius);
            box-shadow: var(--box-shadow);
        }
        .book-list h2 {
            font-size: 22px;
            font-weight: 600;
            margin-bottom: 25px;
            color: var(--text-color);
        }
        .book-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
            gap: 25px;
        }
        .book-item {
            border: 1px solid #e9ecef;
            border-radius: var(--border-radius);
            padding: 20px;
            text-align: center;
            transition: var(--transition);
            background-color: var(--white);
        }
        .book-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
            border-color: var(--primary-color);
        }
        .book-item img {
            max-width: 120px;
            height: 180px;
            object-fit: cover;
            margin-bottom: 15px;
            border-radius: 4px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }
        .book-item h4 {
            margin: 10px 0;
            font-size: 16px;
            font-weight: 600;
            color: var(--text-color);
            min-height: 40px;
        }
        .book-item p {
            margin: 8px 0;
            color: var(--text-light);
            font-size: 14px;
        }
        .book-item .price {
            color: #d9534f;
            font-weight: bold;
            font-size: 16px;
        }
        .book-item .stock {
            color: var(--accent-color);
            font-weight: 500;
        }
        .book-item a {
            display: inline-block;
            margin-top: 15px;
            padding: 8px 20px;
            background-color: var(--primary-color);
            color: white;
            text-decoration: none;
            border-radius: var(--border-radius);
            font-weight: 500;
            transition: var(--transition);
        }
        .book-item a:hover {
            background-color: #5a52d8;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(108, 99, 255, 0.3);
        }
        .pagination {
            margin-top: 30px;
            text-align: center;
        }
        .pagination a {
            display: inline-block;
            padding: 10px 15px;
            margin: 0 5px;
            border: 1px solid #ddd;
            border-radius: var(--border-radius);
            text-decoration: none;
            color: var(--primary-color);
            font-weight: 500;
            transition: var(--transition);
        }
        .pagination a:hover {
            background-color: rgba(108, 99, 255, 0.1);
            border-color: var(--primary-color);
        }
        .pagination a.active {
            background-color: var(--primary-color);
            color: white;
            border-color: var(--primary-color);
        }
        .admin-actions {
            text-align: right;
            margin-bottom: 20px;
        }
        .admin-actions a {
            padding: 10px 20px;
            background-color: var(--primary-color);
            color: white;
            text-decoration: none;
            border-radius: var(--border-radius);
            font-weight: 500;
            transition: var(--transition);
        }
        .admin-actions a:hover {
            background-color: #5a52d8;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(108, 99, 255, 0.3);
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>校园图书借阅管理系统</h1>
        <div class="nav">
            <a href="${pageContext.request.contextPath}/book/list">首页</a>
            <a href="${pageContext.request.contextPath}/borrow/my">我的借阅</a>
            <a href="${pageContext.request.contextPath}/user/profile">个人中心</a>
            <c:if test="${user.role == 'admin'}">
                <a href="${pageContext.request.contextPath}/book/manage">图书管理</a>
                <a href="${pageContext.request.contextPath}/borrow/all">借阅管理</a>
            </c:if>
            <a href="${pageContext.request.contextPath}/user/logout">退出登录</a>
        </div>
    </div>
    <div class="container">
        <div class="search-bar">
            <form action="${pageContext.request.contextPath}/book/search" method="get">
                <input type="text" name="keyword" placeholder="搜索图书名称、作者或ISBN" value="${keyword}">
                <input type="submit" value="搜索">
            </form>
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
        <div class="book-list">
            <h2>图书列表</h2>
            <div class="book-grid">
                <c:forEach items="${pageInfo.list}" var="book">
                    <div class="book-item">
                        <img src="${book.coverImage != null ? book.coverImage : 'https://via.placeholder.com/120x180?text=No+Cover'}" alt="${book.name}">
                        <h4>${book.name}</h4>
                        <p>作者：${book.author}</p>
                        <p>分类：${book.category.name}</p>
                        <p class="price">价格：¥${book.price}</p>
                        <p class="stock">库存：${book.stock}</p>
                        <a href="${pageContext.request.contextPath}/book/detail/${book.id}">查看详情</a>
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
</body>
</html>