<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html lang="zh-CN">
<head>
    <title>校园图书借阅管理系统</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        /* 全局样式重置 */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif;
            font-size: 16px;
            line-height: 1.6;
            color: #333;
            background-color: #f5f5f5;
        }

        /* 应用容器 */
        .app {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* 导航栏样式 */
        .header {
            background-color: #333;
            color: white;
            padding: 0 20px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        .header-container {
            display: flex;
            justify-content: space-between;
            align-items: center;
            max-width: 1200px;
            margin: 0 auto;
            height: 70px;
        }

        .logo {
            font-size: 20px;
            font-weight: bold;
            color: white;
            text-decoration: none;
            transition: color 0.3s ease;
        }

        .logo:hover {
            color: #5cb85c;
        }

        .header-right {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .nav-link {
            color: white;
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.3s ease;
            padding: 8px 12px;
            border-radius: 4px;
        }

        .nav-link:hover {
            background-color: rgba(255, 255, 255, 0.1);
            color: #5cb85c;
        }

        /* 主内容区域 */
        .main-content {
            flex: 1;
            padding: 0;
        }

        /* 英雄区域 */
        .hero-section {
            flex: 1;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 60px 20px;
            color: white;
            text-align: center;
        }

        .hero-content h1 {
            font-size: 48px;
            font-weight: bold;
            margin-bottom: 20px;
            text-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
        }

        .hero-content p {
            font-size: 24px;
            margin-bottom: 40px;
            opacity: 0.9;
            text-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
        }

        .hero-buttons {
            display: flex;
            gap: 20px;
            justify-content: center;
            flex-wrap: wrap;
        }

        .btn {
            padding: 15px 30px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
            text-align: center;
        }

        .btn-primary {
            background-color: #5cb85c;
            color: white;
        }

        .btn-primary:hover {
            background-color: #4cae4c;
            transform: translateY(-3px);
            box-shadow: 0 4px 12px rgba(92, 184, 92, 0.3);
        }

        .btn-secondary {
            background-color: #5bc0de;
            color: white;
        }

        .btn-secondary:hover {
            background-color: #31b0d5;
            transform: translateY(-3px);
            box-shadow: 0 4px 12px rgba(91, 192, 222, 0.3);
        }

        /* 功能特性区域 */
        .features-section {
            padding: 80px 20px;
            background-color: white;
        }

        .features-container {
            max-width: 1200px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 40px;
        }

        .feature-item {
            text-align: center;
            padding: 30px;
            border-radius: 12px;
            background-color: #f9f9f9;
            transition: all 0.3s ease;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
        }

        .feature-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
            background-color: white;
        }

        .feature-icon {
            font-size: 48px;
            margin-bottom: 20px;
        }

        .feature-item h3 {
            font-size: 20px;
            font-weight: bold;
            margin-bottom: 15px;
            color: #333;
        }

        .feature-item p {
            font-size: 14px;
            color: #666;
            line-height: 1.6;
        }

        /* 页脚样式 */
        .footer {
            background-color: #333;
            color: white;
            padding: 30px 0;
            margin-top: 40px;
        }

        .footer-container {
            max-width: 1200px;
            margin: 0 auto;
            text-align: center;
            padding: 0 20px;
        }

        /* 响应式设计 */
        @media (max-width: 768px) {
            .header-container {
                flex-direction: column;
                height: auto;
                padding: 15px 0;
                gap: 15px;
            }

            .header-right {
                flex-wrap: wrap;
                justify-content: center;
                gap: 10px;
            }

            .nav-link {
                padding: 6px 10px;
                font-size: 13px;
            }

            .hero-content h1 {
                font-size: 36px;
            }

            .hero-content p {
                font-size: 20px;
            }

            .hero-buttons {
                flex-direction: column;
                align-items: center;
            }

            .btn {
                width: 100%;
                max-width: 200px;
            }

            .features-section {
                padding: 60px 20px;
            }

            .features-container {
                gap: 30px;
            }

            .feature-item {
                padding: 25px;
            }

            .feature-icon {
                font-size: 40px;
                margin-bottom: 15px;
            }

            .feature-item h3 {
                font-size: 18px;
            }
        }

        @media (max-width: 480px) {
            .hero-content h1 {
                font-size: 28px;
            }

            .hero-content p {
                font-size: 16px;
            }

            .features-container {
                grid-template-columns: 1fr;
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
                    <a href="index.jsp" class="logo">校园图书借阅管理系统</a>
                </div>
                <nav class="header-right">
                    <a href="index.jsp" class="nav-link">首页</a>
                    <a href="${pageContext.request.contextPath}/book/list" class="nav-link">图书列表</a>
                    <a href="${pageContext.request.contextPath}/user/login" class="nav-link">登录</a>
                    <a href="${pageContext.request.contextPath}/user/register" class="nav-link">注册</a>
                </nav>
            </div>
        </header>

        <!-- 主内容区域 -->
        <main class="main-content">
            <div class="hero-section">
                <div class="hero-content">
                    <h1>欢迎使用校园图书借阅管理系统</h1>
                    <p>便捷、高效的图书借阅管理平台</p>
                    <div class="hero-buttons">
                        <a href="${pageContext.request.contextPath}/book/list" class="btn btn-primary">浏览图书</a>
                        <a href="${pageContext.request.contextPath}/user/login" class="btn btn-secondary">登录系统</a>
                    </div>
                </div>
            </div>

            <div class="features-section">
                <div class="features-container">
                    <div class="feature-item">
                        <div class="feature-icon">📚</div>
                        <h3>丰富的图书资源</h3>
                        <p>拥有大量的图书资源，涵盖各个学科领域，满足不同读者的需求。</p>
                    </div>
                    <div class="feature-item">
                        <div class="feature-icon">🔍</div>
                        <h3>智能搜索</h3>
                        <p>支持按书名、作者、ISBN等多种方式搜索图书，快速找到您需要的书籍。</p>
                    </div>
                    <div class="feature-item">
                        <div class="feature-icon">📅</div>
                        <h3>便捷的借阅管理</h3>
                        <p>在线借阅、归还图书，查看借阅历史，管理个人借阅记录。</p>
                    </div>
                    <div class="feature-item">
                        <div class="feature-icon">📊</div>
                        <h3>数据统计分析</h3>
                        <p>管理员可以查看借阅统计数据，分析图书借阅趋势，优化图书采购。</p>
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