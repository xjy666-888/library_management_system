<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html lang="zh-CN">
<head>
    <title>个人中心 - 校园图书借阅管理系统</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .profile-view {
            padding: 40px 0;
        }

        .profile-header {
            text-align: center;
            margin-bottom: 40px;
        }

        .profile-header h1 {
            font-size: 2.5rem;
            font-weight: 700;
            color: #333;
            margin-bottom: 10px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .profile-header p {
            font-size: 1.1rem;
            color: #666;
        }

        .profile-container {
            max-width: 800px;
            margin: 0 auto;
        }

        .profile-card {
            background: white;
            border-radius: 16px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
            padding: 40px;
            margin-bottom: 30px;
            transition: all 0.3s ease;
        }

        .profile-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 40px rgba(0, 0, 0, 0.15);
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #666;
            font-weight: 500;
            font-size: 14px;
        }

        input[type="text"], input[type="password"], input[type="email"], input[type="tel"] {
            width: 100%;
            padding: 12px 20px;
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            font-size: 14px;
            transition: all 0.3s ease;
            background-color: #f9f9f9;
        }

        input[type="text"]:focus, input[type="password"]:focus, input[type="email"]:focus, input[type="tel"]:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 2px 8px rgba(102, 126, 234, 0.2);
            background-color: white;
        }

        input[type="text"][readonly] {
            background-color: #f0f0f0;
            cursor: not-allowed;
        }

        input[type="submit"] {
            padding: 12px 30px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 600;
            transition: all 0.3s ease;
            width: 100%;
            margin-top: 10px;
            box-shadow: 0 4px 16px rgba(102, 126, 234, 0.2);
        }

        input[type="submit"]:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(102, 126, 234, 0.3);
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
            .profile-view {
                padding: 20px 0;
            }

            .profile-header h1 {
                font-size: 2rem;
            }

            .profile-card {
                padding: 30px 20px;
                margin: 0 15px;
            }

            input[type="text"], input[type="password"], input[type="email"], input[type="tel"] {
                padding: 10px 15px;
            }

            input[type="submit"] {
                padding: 10px 24px;
                font-size: 14px;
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
            <div class="profile-view">
                <div class="profile-header">
                    <h1>个人中心</h1>
                    <p>管理您的个人信息</p>
                </div>
                
                <div class="profile-container">
                    <div class="profile-card">
                        <c:if test="${not empty success}">
                            <div class="message success">${success}</div>
                        </c:if>
                        <c:if test="${not empty error}">
                            <div class="message error">${error}</div>
                        </c:if>
                        <form action="${pageContext.request.contextPath}/user/update" method="post">
                            <div class="form-group">
                                <label for="username">用户名</label>
                                <input type="text" id="username" name="username" value="${user.username}" readonly>
                            </div>
                            <div class="form-group">
                                <label for="password">密码</label>
                                <input type="password" id="password" name="password" placeholder="请输入新密码">
                            </div>
                            <div class="form-group">
                                <label for="realName">真实姓名</label>
                                <input type="text" id="realName" name="realName" value="${user.realName}" required>
                            </div>
                            <div class="form-group">
                                <label for="email">邮箱</label>
                                <input type="email" id="email" name="email" value="${user.email}">
                            </div>
                            <div class="form-group">
                                <label for="phone">手机号</label>
                                <input type="tel" id="phone" name="phone" value="${user.phone}">
                            </div>
                            <div class="form-group">
                                <label for="role">角色</label>
                                <input type="text" id="role" name="role" value="${user.role}" readonly>
                            </div>
                            <input type="submit" value="更新信息">
                        </form>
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