<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%> <%-- 引入 JSTL 核心标签库，prefix="c" 不可修改 --%>
<html lang="zh-CN">
<head>
    <title>借阅管理 - 校园图书借阅管理系统</title>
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

        .borrow-manage-view {
            max-width: 1200px;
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

        .borrow-manage-card {
            background: white;
            border-radius: 16px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.15);
            padding: 40px;
            transition: all 0.3s ease;
        }

        .borrow-manage-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 50px rgba(0, 0, 0, 0.2);
        }

        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        .card-header h2 {
            margin: 0;
            font-size: 24px;
            font-weight: 700;
            color: #333;
        }

        /* 导出按钮样式 */
        .export-btn {
            padding: 12px 24px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            box-shadow: 0 4px 16px rgba(102, 126, 234, 0.2);
        }

        .export-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(102, 126, 234, 0.3);
        }

        /* 表格样式 */
        .borrow-table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 30px;
            overflow: hidden;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }

        .borrow-table th,
        .borrow-table td {
            padding: 15px 20px;
            text-align: left;
            border-bottom: 1px solid #e0e0e0;
        }

        .borrow-table th {
            background-color: #f9fafb;
            font-weight: 600;
            color: #333;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .borrow-table tr {
            transition: all 0.3s ease;
        }

        .borrow-table tr:hover {
            background-color: #f9fafb;
        }

        .borrow-table tr:last-child td {
            border-bottom: none;
        }

        /* 状态标签样式 */
        .status {
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .status.borrowed {
            background-color: #fff7e6;
            color: #fa8c16;
        }

        .status.returned {
            background-color: #f6ffed;
            color: #52c41a;
        }

        .status.overdue {
            background-color: #fff1f0;
            color: #ff4d4f;
        }

        /* 按钮样式 */
        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }

        .btn-primary {
            background-color: #1890ff;
            color: white;
        }

        .btn-primary:hover {
            background-color: #40a9ff;
            transform: translateY(-2px);
        }

        /* 分页样式 */
        .pagination {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            margin-top: 30px;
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
        @media (max-width: 1024px) {
            .borrow-manage-card {
                padding: 30px 20px;
            }

            .borrow-table th,
            .borrow-table td {
                padding: 12px 15px;
                font-size: 14px;
            }

            .card-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }

            .export-btn {
                width: 100%;
                justify-content: center;
            }
        }

        @media (max-width: 768px) {
            .main-content {
                padding: 20px 15px;
            }

            .borrow-manage-card {
                padding: 25px 15px;
            }

            .page-header h1 {
                font-size: 24px;
            }

            .page-header p {
                font-size: 14px;
            }

            .borrow-table {
                display: block;
                overflow-x: auto;
            }

            .borrow-table thead {
                position: sticky;
                top: 0;
                background: white;
            }

            .borrow-table th,
            .borrow-table td {
                white-space: nowrap;
            }

            .pagination {
                gap: 8px;
            }

            .pagination a {
                padding: 8px 14px;
                font-size: 13px;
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
            .borrow-manage-card {
                padding: 20px 10px;
            }

            .page-header h1 {
                font-size: 20px;
            }

            .borrow-table th,
            .borrow-table td {
                padding: 10px 12px;
                font-size: 13px;
            }

            .status {
                padding: 6px 12px;
                font-size: 12px;
            }

            .btn {
                padding: 6px 12px;
                font-size: 12px;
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
            <div class="borrow-manage-view">
                <div class="page-header">
                    <h1>借阅管理</h1>
                    <p>管理所有借阅记录</p>
                </div>
                
                <div class="borrow-manage-card">
                    <div class="card-header">
                        <h2>所有借阅记录</h2>
                        <a href="${pageContext.request.contextPath}/borrow/export" class="export-btn">
                            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"></path>
                                <polyline points="7 10 12 15 17 10"></polyline>
                                <line x1="12" y1="15" x2="12" y2="3"></line>
                            </svg>
                            导出Excel
                        </a>
                    </div>
                    
                    <table class="borrow-table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>用户名</th>
                                <th>图书名称</th>
                                <th>作者</th>
                                <th>借阅日期</th>
                                <th>归还日期</th>
                                <th>状态</th>
                                <th>操作</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${pageInfo.list}" var="record">
                                <tr>
                                    <td>${record.id}</td>
                                    <td>${record.user.realName}</td>
                                    <td>${record.book.name}</td>
                                    <td>${record.book.author}</td>
                                    <td>${record.borrowDate}</td>
                                    <td>${record.returnDate != null ? record.returnDate : '未归还'}</td>
                                    <td>
                                        <span class="status ${record.status == 0 ? 'borrowed' : (record.status == 1 ? 'returned' : (record.status == 2 ? 'overdue' : ''))}">
                                            <c:choose>
                                                <c:when test="${record.status == 0}">已借阅</c:when>
                                                <c:when test="${record.status == 1}">已归还</c:when>
                                                <c:when test="${record.status == 2}">逾期</c:when>
                                            </c:choose>
                                        </span>
                                    </td>
                                    <td>
                                        <c:if test="${record.status == 0}">
                                            <a href="${pageContext.request.contextPath}/borrow/return/${record.id}" class="btn btn-primary">归还</a>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                    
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