<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html lang="zh-CN">
<head>
    <title>图书列表 - 校园图书借阅管理系统</title>
    <style>
        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
        }

        .container {
            max-width: 1200px;
            margin: 20px auto;
            padding: 0 20px;
        }

        /* 搜索区域 */
        .search-container {
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
            padding: 20px;
            margin-bottom: 20px;
            transition: all 0.3s ease;
        }

        .search-form {
            display: flex;
            gap: 10px;
            align-items: center;
        }

        .search-form input[type="text"] {
            flex: 1;
            padding: 10px;
            border: 1px solid #e0e0e0;
            border-radius: 4px;
            font-size: 14px;
        }

        .search-form input[type="submit"] {
            padding: 10px 20px;
            background: #4CAF50;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
        }

        /* 分类区域 */
        .categories-container {
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
            padding: 20px;
            margin-bottom: 20px;
            transition: all 0.3s ease;
        }

        .categories-container h3 {
            margin: 0 0 15px 0;
            font-size: 16px;
            font-weight: 600;
            color: #333;
        }

        .category-list {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        .category-item {
            padding: 8px 16px;
            background: #f0f0f0;
            border-radius: 20px;
            text-decoration: none;
            color: #333;
            font-size: 14px;
            transition: all 0.3s ease;
        }

        .category-item:hover, .category-item.active {
            background: #4CAF50;
            color: white;
        }

        /* 图书列表区域 */
        .books-container {
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
            padding: 20px;
            transition: all 0.3s ease;
        }

        .books-container h2 {
            margin: 0 0 20px 0;
            font-size: 18px;
            font-weight: 600;
            color: #333;
        }

        /* 图书网格 */
        .book-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(150px, 1fr));
            gap: 20px;
        }

        .book-item {
            text-align: center;
            transition: all 0.3s ease;
        }

        .book-item:hover {
            transform: translateY(-5px);
        }

        .book-item .book-image {
            height: 180px;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #f9f9f9;
            border-radius: 8px;
            padding: 10px;
        }

        .book-item img {
            max-width: 100%;
            max-height: 100%;
            object-fit: cover;
            border-radius: 4px;
        }

        .book-item h4 {
            margin: 5px 0;
            font-size: 14px;
            font-weight: 600;
            color: #333;
        }

        .book-item .author {
            margin: 5px 0;
            font-size: 12px;
            color: #666;
        }

        .book-item .category {
            margin: 5px 0;
            font-size: 11px;
            color: #999;
        }

        .book-item .price {
            margin: 5px 0;
            font-size: 13px;
            font-weight: 600;
            color: #ff4500;
        }

        /* 分页 */
        .pagination {
            margin-top: 20px;
            text-align: center;
        }

        .pagination a {
            display: inline-block;
            padding: 8px 12px;
            margin: 0 5px;
            background: #f0f0f0;
            color: #333;
            text-decoration: none;
            border-radius: 4px;
            transition: all 0.3s ease;
        }

        .pagination a:hover, .pagination a.active {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- 搜索区域 -->
        <div class="search-container">
            <form action="${pageContext.request.contextPath}/book/search" method="get" class="search-form">
                <input type="text" name="keyword" placeholder="搜索图书名称、作者或ISBN" value="${keyword}">
                <input type="submit" value="搜索">
            </form>
        </div>

        <!-- 分类区域 -->
        <div class="categories-container">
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

        <!-- 图书列表区域 -->
        <div class="books-container">
            <h2>图书列表</h2>
            <div class="book-grid">
                <c:forEach items="${pageInfo.list}" var="book">
                    <div class="book-item">
                        <div class="book-image">
                            <img src="${book.coverImage != null ? book.coverImage : 'https://neeko-copilot.bytedance.net/api/text2image?prompt=book%20cover%20placeholder&size=120x180'}" alt="${book.name}">
                        </div>
                        <h4>${book.name}</h4>
                        <div class="author">作者：${book.author}</div>
                        <div class="category">分类：${book.category.name}</div>
                        <div class="price">价格：¥${book.price}</div>
                    </div>
                </c:forEach>
            </div>

            <!-- 分页 -->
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