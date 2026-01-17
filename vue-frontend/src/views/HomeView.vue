<template>
  <div class="home-container">
    <HeaderComponent />
    <div class="hero-section">
      <div class="hero-content">
        <h1>欢迎使用校园图书借阅管理系统</h1>
        <p>便捷、高效的图书借阅管理平台</p>
        <div class="hero-buttons">
          <router-link to="/books" class="btn btn-primary">浏览图书</router-link>
          <router-link to="/login" class="btn btn-secondary">登录系统</router-link>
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
    <footer class="footer">
      <div class="footer-content">
        <p>&copy; 2026 校园图书借阅管理系统. 保留所有权利.</p>
      </div>
    </footer>
  </div>
</template>

<script setup lang="ts">
import HeaderComponent from '../components/HeaderComponent.vue'
</script>

<style scoped>
.home-container {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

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

.footer {
  background-color: #333;
  color: white;
  padding: 30px 20px;
  text-align: center;
}

.footer-content p {
  margin: 0;
  font-size: 14px;
  opacity: 0.8;
}

@media (max-width: 768px) {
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
