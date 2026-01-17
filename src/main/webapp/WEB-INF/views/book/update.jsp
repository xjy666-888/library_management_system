<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html lang="zh-CN">
<head>
    <title>编辑图书 - 校园图书借阅管理系统</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
        }

        .app {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* 导航栏样式 */
        .header {
            background-color: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            box-shadow: 0 2px 20px rgba(0, 0, 0, 0.1);
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        .header-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            height: 70px;
        }

        .header-left .logo {
            font-size: 20px;
            font-weight: bold;
            color: #333;
            text-decoration: none;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .header-right {
            display: flex;
            gap: 20px;
            align-items: center;
        }

        .nav-link {
            color: #666;
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s ease;
            position: relative;
        }

        .nav-link:hover {
            color: #667eea;
        }

        .nav-link::after {
            content: '';
            position: absolute;
            bottom: -5px;
            left: 0;
            width: 0;
            height: 2px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            transition: width 0.3s ease;
        }

        .nav-link:hover::after {
            width: 100%;
        }

        /* 主内容区域 */
        .main-content {
            flex: 1;
            padding: 40px 20px;
        }

        .update-book-view {
            max-width: 800px;
            margin: 0 auto;
        }

        .page-header {
            text-align: center;
            margin-bottom: 40px;
        }

        .page-header h1 {
            font-size: 28px;
            font-weight: 700;
            color: white;
            margin-bottom: 10px;
        }

        .page-header p {
            font-size: 16px;
            color: rgba(255, 255, 255, 0.8);
        }

        .update-book-card {
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.15);
            padding: 40px;
            transition: all 0.3s ease;
        }

        .update-book-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 50px rgba(0, 0, 0, 0.2);
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 10px;
            color: #666;
            font-weight: 500;
            font-size: 14px;
        }

        input[type="text"], input[type="number"], select, textarea {
            width: 100%;
            padding: 12px 20px;
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            font-size: 14px;
            transition: all 0.3s ease;
            background-color: #f9f9f9;
            box-sizing: border-box;
        }

        input[type="text"]:focus, input[type="number"]:focus, select:focus, textarea:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 2px 8px rgba(102, 126, 234, 0.2);
            background-color: white;
        }

        textarea {
            height: 120px;
            resize: vertical;
        }

        select {
            cursor: pointer;
            appearance: none;
            background-image: url("data:image/svg+xml;charset=utf-8,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='%23666'%3E%3Cpath d='M7 10l5 5 5-5z'/%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 16px center;
            background-size: 16px;
        }

        .form-actions {
            display: flex;
            gap: 15px;
            margin-top: 30px;
            flex-wrap: wrap;
        }

        .btn {
            flex: 1;
            min-width: 120px;
            padding: 12px 24px;
            border: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-align: center;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }

        .btn-secondary {
            background-color: #f0f0f0;
            color: #666;
        }

        .btn-secondary:hover {
            background-color: #e0e0e0;
            transform: translateY(-2px);
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            box-shadow: 0 4px 16px rgba(102, 126, 234, 0.3);
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(102, 126, 234, 0.4);
        }

        /* 页脚样式 */
        .footer {
            background-color: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            box-shadow: 0 -2px 20px rgba(0, 0, 0, 0.1);
            padding: 20px 0;
            margin-top: auto;
        }

        .footer-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
            text-align: center;
        }

        .footer-container p {
            margin: 0;
            font-size: 14px;
            color: #666;
        }

        /* 响应式设计 */
        @media (max-width: 768px) {
            .main-content {
                padding: 20px 15px;
            }

            .update-book-card {
                padding: 30px 20px;
            }

            .page-header h1 {
                font-size: 24px;
            }

            .page-header p {
                font-size: 14px;
            }

            .form-group {
                margin-bottom: 15px;
            }

            input[type="text"], input[type="number"], select, textarea {
                padding: 10px 16px;
                font-size: 14px;
            }

            .form-actions {
                flex-direction: column;
            }

            .btn {
                width: 100%;
            }

            .header-container {
                padding: 0 15px;
            }

            .header-right {
                gap: 15px;
            }

            .nav-link {
                font-size: 13px;
            }
        }

        @media (max-width: 480px) {
            .update-book-card {
                padding: 25px 15px;
            }

            .page-header h1 {
                font-size: 20px;
            }

            .header-left .logo {
                font-size: 16px;
            }

            .header-right {
                gap: 10px;
            }

            .nav-link {
                font-size: 12px;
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
            <div class="update-book-view">
                <div class="page-header">
                    <h1>编辑图书</h1>
                    <p>更新图书信息</p>
                </div>
                
                <div class="update-book-card">
                    <form action="${pageContext.request.contextPath}/book/update" method="post">
                        <input type="hidden" name="id" value="${book.id}">
                        <div class="form-group">
                            <label for="name">书名</label>
                            <input type="text" id="name" name="name" value="${book.name}" required>
                        </div>
                        <div class="form-group">
                            <label for="author">作者</label>
                            <input type="text" id="author" name="author" value="${book.author}" required>
                        </div>
                        <div class="form-group">
                            <label for="publisher">出版社</label>
                            <input type="text" id="publisher" name="publisher" value="${book.publisher}">
                        </div>
                        <div class="form-group">
                            <label for="publishDate">出版日期</label>
                            <input type="text" id="publishDate" name="publishDate" value="${book.publishDate}" placeholder="YYYY-MM-DD">
                        </div>
                        <div class="form-group">
                            <label for="isbn">ISBN</label>
                            <input type="text" id="isbn" name="isbn" value="${book.isbn}">
                        </div>
                        <div class="form-group">
                            <label for="categoryId">分类</label>
                            <select id="categoryId" name="categoryId" required>
                                <c:forEach items="${categories}" var="category">
                                    <option value="${category.id}" ${book.categoryId == category.id ? 'selected' : ''}>${category.name}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="price">价格</label>
                            <input type="number" id="price" name="price" step="0.01" min="0" value="${book.price}">
                        </div>
                        <div class="form-group">
                            <label for="stock">库存</label>
                            <input type="number" id="stock" name="stock" min="0" value="${book.stock}">
                        </div>
                        <div class="form-group">
                            <label for="description">图书描述</label>
                            <textarea id="description" name="description">${book.description}</textarea>
                        </div>
                        <div class="form-group">
                            <label for="coverImage">封面图片路径</label>
                            <input type="text" id="coverImage" name="coverImage" value="${book.coverImage}" placeholder="可选">
                        </div>
                        <div class="form-actions">
                            <a href="${pageContext.request.contextPath}/book/manage" class="btn btn-secondary">返回</a>
                            <button type="submit" class="btn btn-primary">更新图书</button>
                        </div>
                    </form>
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