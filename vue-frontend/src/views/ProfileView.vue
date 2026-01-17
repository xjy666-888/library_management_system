<template>
  <div class="profile-view">
    <div class="profile-header">
      <h1>个人中心</h1>
      <p>管理您的个人信息</p>
    </div>
    
    <div class="profile-container">
      <div class="profile-card">
        <div class="profile-avatar">
          <div class="avatar-circle">
            {{ userInfo.username.charAt(0).toUpperCase() }}
          </div>
        </div>
        
        <div class="profile-info">
          <h2>{{ userInfo.username }}</h2>
          <p class="user-role">{{ userInfo.role === 'admin' ? '管理员' : '普通用户' }}</p>
          
          <div class="info-grid">
            <div class="info-item">
              <span class="info-label">邮箱：</span>
              <span class="info-value">{{ userInfo.email }}</span>
            </div>
            <div class="info-item">
              <span class="info-label">电话：</span>
              <span class="info-value">{{ userInfo.phone }}</span>
            </div>
            <div class="info-item">
              <span class="info-label">注册时间：</span>
              <span class="info-value">{{ formatDate(userInfo.createdAt) }}</span>
            </div>
            <div class="info-item">
              <span class="info-label">借阅数量：</span>
              <span class="info-value">{{ userInfo.borrowCount }}</span>
            </div>
          </div>
        </div>
      </div>
      
      <div class="profile-actions">
        <button class="action-btn primary">
          <i class="icon-edit"></i> 编辑资料
        </button>
        <button class="action-btn secondary">
          <i class="icon-password"></i> 修改密码
        </button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'

interface UserInfo {
  username: string
  email: string
  phone: string
  role: string
  createdAt: string
  borrowCount: number
}

const userInfo = ref<UserInfo>({
  username: '张三',
  email: 'zhangsan@example.com',
  phone: '13800138000',
  role: 'user',
  createdAt: '2024-01-01',
  borrowCount: 5
})

const formatDate = (dateString: string): string => {
  const date = new Date(dateString)
  return date.toLocaleDateString('zh-CN', {
    year: 'numeric',
    month: '2-digit',
    day: '2-digit'
  })
}

onMounted(() => {
  // 实际项目中，这里应该从后端获取用户信息
  // userStore.fetchUserInfo()
})
</script>

<style scoped>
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
  display: flex;
  align-items: flex-start;
  gap: 40px;
  transition: all 0.3s ease;
}

.profile-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 12px 40px rgba(0, 0, 0, 0.15);
}

.profile-avatar {
  flex-shrink: 0;
}

.avatar-circle {
  width: 120px;
  height: 120px;
  border-radius: 50%;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 3rem;
  font-weight: 700;
  box-shadow: 0 4px 16px rgba(102, 126, 234, 0.3);
  transition: all 0.3s ease;
}

.avatar-circle:hover {
  transform: scale(1.05);
  box-shadow: 0 6px 20px rgba(102, 126, 234, 0.4);
}

.profile-info {
  flex: 1;
}

.profile-info h2 {
  font-size: 1.8rem;
  font-weight: 700;
  color: #333;
  margin-bottom: 5px;
}

.user-role {
  font-size: 0.9rem;
  color: #666;
  margin-bottom: 25px;
  padding: 4px 12px;
  background-color: #f0f0f0;
  border-radius: 12px;
  display: inline-block;
}

.info-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 20px;
}

.info-item {
  display: flex;
  flex-direction: column;
  gap: 5px;
}

.info-label {
  font-size: 0.9rem;
  color: #999;
  font-weight: 500;
}

.info-value {
  font-size: 1rem;
  color: #333;
  font-weight: 500;
}

.profile-actions {
  display: flex;
  gap: 20px;
  justify-content: center;
}

.action-btn {
  padding: 12px 30px;
  border: none;
  border-radius: 8px;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  gap: 8px;
}

.action-btn.primary {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
}

.action-btn.primary:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(102, 126, 234, 0.4);
}

.action-btn.secondary {
  background-color: #f0f0f0;
  color: #333;
  border: 1px solid #e0e0e0;
}

.action-btn.secondary:hover {
  background-color: #e0e0e0;
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

/* 图标样式 */
.icon-edit::before {
  content: '✏️';
}

.icon-password::before {
  content: '🔒';
}

@media (max-width: 768px) {
  .profile-view {
    padding: 20px 0;
  }
  
  .profile-header h1 {
    font-size: 2rem;
  }
  
  .profile-card {
    flex-direction: column;
    align-items: center;
    text-align: center;
    padding: 30px;
    gap: 30px;
  }
  
  .avatar-circle {
    width: 100px;
    height: 100px;
    font-size: 2.5rem;
  }
  
  .info-grid {
    grid-template-columns: 1fr;
    gap: 15px;
  }
  
  .profile-actions {
    flex-direction: column;
    align-items: center;
  }
  
  .action-btn {
    width: 100%;
    max-width: 250px;
    justify-content: center;
  }
}
</style>