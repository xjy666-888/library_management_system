<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%> <%-- 引入 JSTL 核心标签库，prefix="c" 不可修改 --%>
<html lang="zh-CN">
<head>
    <title>借阅管理 - 校园图书借阅管理系统</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .borrow-list-view {
            padding: 40px 0;
        }

        .borrow-list-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }

        .borrow-list-header {
            text-align: center;
            margin-bottom: 40px;
        }

        .borrow-list-header h1 {
            font-size: 2.5rem;
            font-weight: 700;
            color: #333;
            margin-bottom: 10px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .borrow-list-header p {
            font-size: 1.1rem;
            color: #666;
        }

        .borrow-list-card {
            background-color: white;
            border-radius: 16px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
            padding: 40px;
            transition: all 0.3s ease;
        }

        .borrow-list-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 40px rgba(0, 0, 0, 0.15);
        }

        .borrow-list-card h2 {
            margin-top: 0;
            font-size: 1.5rem;
            color: #333;
            margin-bottom: 25px;
            font-weight: 600;
        }

        .admin-actions {
            margin-bottom: 20px;
            display: flex;
            justify-content: flex-end;
            gap: 10px;
        }

        .btn-export {
            padding: 10px 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s ease;
            box-shadow: 0 2px 8px rgba(102, 126, 234, 0.2);
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }

        .btn-export:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 16px rgba(102, 126, 234, 0.3);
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

        .borrow-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 25px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
            border-radius: 12px;
            overflow: hidden;
        }

        .borrow-table th,
        .borrow-table td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #e0e0e0;
        }

        .borrow-table th {
            background-color: #f9f9f9;
            font-weight: 600;
            font-size: 14px;
            color: #333;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .borrow-table tr:hover {
            background-color: #f9f9f9;
        }

        .borrow-table tr:last-child td {
            border-bottom: none;
        }

        .status {
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            display: inline-block;
            transition: all 0.3s ease;
        }

        .status.borrowed {
            background-color: #e3f2fd;
            color: #1976d2;
        }

        .status.returned {
            background-color: #e8f5e8;
            color: #388e3c;
        }

        .status.overdue {
            background-color: #ffebee;
            color: #d32f2f;
        }

        .btn-return {
            padding: 8px 16px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s ease;
            box-shadow: 0 2px 8px rgba(102, 126, 234, 0.2);
        }

        .btn-return:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 16px rgba(102, 126, 234, 0.3);
        }

        .pagination {
            margin-top: 40px;
            text-align: center;
        }

        .pagination-list {
            display: inline-flex;
            gap: 10px;
            align-items: center;
            justify-content: center;
            flex-wrap: wrap;
        }

        .pagination-item {
            padding: 10px 18px;
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            text-decoration: none;
            color: #666;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s ease;
            background-color: white;
        }

        .pagination-item:hover {
            border-color: #667eea;
            color: #667eea;
            transform: translateY(-2px);
            box-shadow: 0 2px 8px rgba(102, 126, 234, 0.2);
        }

        .pagination-item.active {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-color: #667eea;
        }

        .pagination-item.disabled {
            opacity: 0.5;
            cursor: not-allowed;
        }

        .pagination-item.disabled:hover {
            border-color: #e0e0e0;
            color: #666;
            transform: none;
            box-shadow: none;
        }

        @media (max-width: 768px) {
            .borrow-list-view {
                padding: 20px 0;
            }

            .borrow-list-container {
                padding: 0 15px;
            }

            .borrow-list-header h1 {
                font-size: 2rem;
            }

            .borrow-list-card {
                padding: 20px;
            }

            .borrow-list-card h2 {
                font-size: 1.25rem;
                text-align: center;
            }

            .admin-actions {
                justify-content: center;
            }

            .btn-export {
                padding: 8px 16px;
                font-size: 13px;
            }

            .borrow-table {
                font-size: 14px;
            }

            .borrow-table th,
            .borrow-table td {
                padding: 12px;
            }

            .status {
                padding: 6px 12px;
                font-size: 11px;
            }

            .btn-return {
                padding: 6px 12px;
                font-size: 13px;
            }

            .pagination-list {
                gap: 8px;
            }

            .pagination-item {
                padding: 8px 14px;
                font-size: 13px;
            }

            /* 响应式表格 */
            .borrow-table {
                display: block;
                overflow-x: auto;
                white-space: nowrap;
            }
        }

        @media (max-width: 480px) {
            .borrow-list-card {
                padding: 15px;
            }

            .borrow-table th,
            .borrow-table td {
                padding: 10px;
                font-size: 13px;
            }

            .status {
                padding: 4px 8px;
                font-size: 10px;
            }

            .btn-return {
                padding: 4px 8px;
                font-size: 12px;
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
            <div class="borrow-list-view">
                <div class="borrow-list-container">
                    <div class="borrow-list-header">
                        <h1>借阅管理</h1>
                        <p>查看和管理所有借阅记录</p>
                    </div>
                    <div class="borrow-list-card">
                        <div class="admin-actions">
                            <a href="${pageContext.request.contextPath}/borrow/export" class="btn-export">
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"></path>
                                    <polyline points="7 10 12 15 17 10"></polyline>
                                    <line x1="12" y1="15" x2="12" y2="3"></line>
                                </svg>
                                导出Excel
                            </a>
                        </div>
                        <table class="borrow-table">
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
                                            <a href="${pageContext.request.contextPath}/borrow/return/${record.id}" class="btn-return">归还</a>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                        </table>
                        <div class="pagination">
                            <div class="pagination-list">
                                <a href="?pageNum=1" class="pagination-item">首页</a>
                                <c:if test="${pageInfo.hasPreviousPage}">
                                    <a href="?pageNum=${pageInfo.prePage}" class="pagination-item">上一页</a>
                                </c:if>
                                <c:if test="${!pageInfo.hasPreviousPage}">
                                    <span class="pagination-item disabled">上一页</span>
                                </c:if>
                                <c:forEach begin="${pageInfo.navigateFirstPage}" end="${pageInfo.navigateLastPage}" var="num">
                                    <a href="?pageNum=${num}" class="pagination-item ${pageInfo.pageNum == num ? 'active' : ''}">${num}</a>
                                </c:forEach>
                                <c:if test="${pageInfo.hasNextPage}">
                                    <a href="?pageNum=${pageInfo.nextPage}" class="pagination-item">下一页</a>
                                </c:if>
                                <c:if test="${!pageInfo.hasNextPage}">
                                    <span class="pagination-item disabled">下一页</span>
                                </c:if>
                                <a href="?pageNum=${pageInfo.pages}" class="pagination-item">末页</a>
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