<template>
  <div class="all-borrow-view">
    <div class="borrow-header">
      <h1>所有借阅记录</h1>
      <p>管理员查看和管理所有图书借阅情况</p>
      <button class="export-btn" @click="exportExcel">
        <i class="icon-export"></i> 导出Excel
      </button>
    </div>
    
    <div class="borrow-filters">
      <select v-model="filterStatus" class="filter-select">
        <option value="all">全部状态</option>
        <option value="active">借阅中</option>
        <option value="returned">已归还</option>
        <option value="overdue">逾期未还</option>
      </select>
      <input 
        type="text" 
        v-model="searchKeyword" 
        placeholder="搜索图书名称或用户..." 
        class="search-input"
      />
      <div class="date-filter">
        <input 
          type="date" 
          v-model="startDate" 
          class="date-input"
          placeholder="开始日期"
        />
        <span class="date-separator">-</span>
        <input 
          type="date" 
          v-model="endDate" 
          class="date-input"
          placeholder="结束日期"
        />
      </div>
    </div>
    
    <div class="borrow-list">
      <div v-if="filteredBorrows.length === 0" class="empty-state">
        <div class="empty-icon">📭</div>
        <h3>暂无借阅记录</h3>
        <p>系统中还没有任何借阅记录</p>
      </div>
      
      <div 
        v-for="borrow in filteredBorrows" 
        :key="borrow.id" 
        class="borrow-card"
        :class="{ 'overdue': borrow.status === 'overdue' }"
      >
        <div class="borrow-book-info">
          <div class="book-cover">
            <img :src="borrow.book.cover" :alt="borrow.book.title" />
          </div>
          <div class="book-details">
            <h3>{{ borrow.book.title }}</h3>
            <p class="book-author">{{ borrow.book.author }}</p>
            <p class="book-isbn">ISBN: {{ borrow.book.isbn }}</p>
          </div>
        </div>
        
        <div class="borrow-user-info">
          <h4>{{ borrow.user.username }}</h4>
          <p class="user-email">{{ borrow.user.email }}</p>
          <p class="user-role">{{ borrow.user.role === 'admin' ? '管理员' : '普通用户' }}</p>
        </div>
        
        <div class="borrow-info">
          <div class="info-row">
            <span class="info-label">借阅日期：</span>
            <span class="info-value">{{ formatDate(borrow.borrowDate) }}</span>
          </div>
          <div class="info-row">
            <span class="info-label">应还日期：</span>
            <span class="info-value" :class="{ 'overdue-date': borrow.status === 'overdue' }">
              {{ formatDate(borrow.dueDate) }}
            </span>
          </div>
          <div v-if="borrow.returnDate" class="info-row">
            <span class="info-label">归还日期：</span>
            <span class="info-value">{{ formatDate(borrow.returnDate) }}</span>
          </div>
          <div class="info-row">
            <span class="info-label">状态：</span>
            <span class="info-value status-badge" :class="borrow.status">
              {{ statusText[borrow.status] }}
            </span>
          </div>
        </div>
        
        <div class="borrow-actions">
          <button 
            v-if="borrow.status === 'active'" 
            class="action-btn primary"
            @click="processReturn(borrow.id)"
          >
            处理归还
          </button>
          <button 
            class="action-btn secondary"
            @click="viewUserDetail(borrow.user.id)"
          >
            查看用户
          </button>
        </div>
      </div>
    </div>
    
    <div v-if="filteredBorrows.length > 0" class="pagination">
      <button 
        class="page-btn" 
        :disabled="currentPage === 1"
        @click="currentPage--"
      >
        上一页
      </button>
      <span class="page-info">
        第 {{ currentPage }} 页，共 {{ totalPages }} 页
      </span>
      <button 
        class="page-btn" 
        :disabled="currentPage === totalPages"
        @click="currentPage++"
      >
        下一页
      </button>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'

// 状态管理
const filterStatus = ref('all')
const searchKeyword = ref('')
const startDate = ref('')
const endDate = ref('')
const currentPage = ref(1)
const pageSize = 10

// 模拟借阅数据
interface User {
  id: number
  username: string
  email: string
  role: string
}

interface Book {
  id: number
  title: string
  author: string
  isbn: string
  cover: string
}

interface Borrow {
  id: number
  user: User
  book: Book
  borrowDate: string
  dueDate: string
  returnDate: string | null
  status: 'active' | 'returned' | 'overdue'
}

const borrows = ref<Borrow[]>([
  {
    id: 1,
    user: {
      id: 1,
      username: '张三',
      email: 'zhangsan@example.com',
      role: 'user'
    },
    book: {
      id: 1,
      title: 'Java核心技术',
      author: 'Cay S. Horstmann',
      isbn: '9787111647250',
      cover: 'https://neeko-copilot.bytedance.net/api/text2image?prompt=Java%20core%20technology%20book%20cover&size=200x300'
    },
    borrowDate: '2024-01-01',
    dueDate: '2024-01-31',
    returnDate: null,
    status: 'active'
  },
  {
    id: 2,
    user: {
      id: 2,
      username: '李四',
      email: 'lisi@example.com',
      role: 'user'
    },
    book: {
      id: 2,
      title: 'Vue.js实战',
      author: '梁灏',
      isbn: '9787115486844',
      cover: 'https://neeko-copilot.bytedance.net/api/text2image?prompt=Vue.js%20practical%20book%20cover&size=200x300'
    },
    borrowDate: '2023-12-01',
    dueDate: '2023-12-31',
    returnDate: '2023-12-28',
    status: 'returned'
  },
  {
    id: 3,
    user: {
      id: 1,
      username: '张三',
      email: 'zhangsan@example.com',
      role: 'user'
    },
    book: {
      id: 3,
      title: '深入理解计算机系统',
      author: 'Randal E. Bryant',
      isbn: '9787111544937',
      cover: 'https://neeko-copilot.bytedance.net/api/text2image?prompt=Computer%20systems%20book%20cover&size=200x300'
    },
    borrowDate: '2024-01-05',
    dueDate: '2024-01-25',
    returnDate: null,
    status: 'overdue'
  },
  {
    id: 4,
    user: {
      id: 3,
      username: '王五',
      email: 'wangwu@example.com',
      role: 'user'
    },
    book: {
      id: 4,
      title: 'Python编程：从入门到实践',
      author: 'Eric Matthes',
      isbn: '9787115428028',
      cover: 'https://neeko-copilot.bytedance.net/api/text2image?prompt=Python%20programming%20book%20cover&size=200x300'
    },
    borrowDate: '2024-01-10',
    dueDate: '2024-02-10',
    returnDate: null,
    status: 'active'
  }
])

// 计算属性
const filteredBorrows = computed(() => {
  let result = borrows.value
  
  // 按状态过滤
  if (filterStatus.value !== 'all') {
    result = result.filter(b => b.status === filterStatus.value)
  }
  
  // 按关键词搜索
  if (searchKeyword.value) {
    const keyword = searchKeyword.value.toLowerCase()
    result = result.filter(b => 
      b.book.title.toLowerCase().includes(keyword) ||
      b.book.author.toLowerCase().includes(keyword) ||
      b.user.username.toLowerCase().includes(keyword)
    )
  }
  
  // 按日期范围过滤
  if (startDate.value) {
    result = result.filter(b => b.borrowDate >= startDate.value)
  }
  
  if (endDate.value) {
    result = result.filter(b => b.borrowDate <= endDate.value)
  }
  
  return result
})

const totalPages = computed(() => {
  return Math.ceil(filteredBorrows.value.length / pageSize)
})

const statusText = {
  active: '借阅中',
  returned: '已归还',
  overdue: '逾期未还'
}

// 方法
const formatDate = (dateString: string): string => {
  const date = new Date(dateString)
  return date.toLocaleDateString('zh-CN', {
    year: 'numeric',
    month: '2-digit',
    day: '2-digit'
  })
}

const processReturn = (borrowId: number) => {
  // 实际项目中，这里应该调用后端API处理归还
  const borrow = borrows.value.find(b => b.id === borrowId)
  if (borrow) {
    const dateStr = new Date().toISOString().split('T')[0]
    borrow.returnDate = dateStr || null
    borrow.status = 'returned'
  }
}

const viewUserDetail = (userId: number) => {
  // 实际项目中，这里应该跳转到用户详情页面
  console.log('查看用户详情:', userId)
}

const exportExcel = () => {
  // 实际项目中，这里应该调用后端API导出Excel
  console.log('导出Excel')
  // 模拟导出成功
  alert('Excel导出成功！')
}

onMounted(() => {
  // 实际项目中，这里应该从后端获取所有借阅记录
  // userStore.fetchAllBorrowRecords()
})
</script>

<style scoped>
.all-borrow-view {
  padding: 40px 0;
}

.borrow-header {
  display: flex;
  flex-direction: column;
  align-items: center;
  text-align: center;
  margin-bottom: 40px;
  gap: 15px;
}

.borrow-header h1 {
  font-size: 2.5rem;
  font-weight: 700;
  color: #333;
  margin-bottom: 5px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.borrow-header p {
  font-size: 1.1rem;
  color: #666;
  margin-bottom: 10px;
}

.export-btn {
  padding: 12px 30px;
  border: none;
  border-radius: 8px;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
  background: linear-gradient(135deg, #52c41a 0%, #73d13d 100%);
  color: white;
  display: flex;
  align-items: center;
  gap: 8px;
  box-shadow: 0 4px 16px rgba(82, 196, 26, 0.2);
}

.export-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(82, 196, 26, 0.3);
}

.icon-export::before {
  content: '📤';
}

.borrow-filters {
  display: flex;
  gap: 20px;
  margin-bottom: 30px;
  flex-wrap: wrap;
  align-items: center;
  justify-content: center;
}

.filter-select {
  padding: 12px 20px;
  border: 1px solid #e0e0e0;
  border-radius: 8px;
  font-size: 1rem;
  background-color: white;
  cursor: pointer;
  transition: all 0.3s ease;
  min-width: 150px;
}

.filter-select:hover {
  border-color: #667eea;
  box-shadow: 0 2px 8px rgba(102, 126, 234, 0.1);
}

.search-input {
  padding: 12px 20px;
  border: 1px solid #e0e0e0;
  border-radius: 8px;
  font-size: 1rem;
  transition: all 0.3s ease;
  min-width: 300px;
}

.search-input:focus {
  outline: none;
  border-color: #667eea;
  box-shadow: 0 2px 8px rgba(102, 126, 234, 0.2);
}

.date-filter {
  display: flex;
  align-items: center;
  gap: 10px;
}

.date-input {
  padding: 12px 16px;
  border: 1px solid #e0e0e0;
  border-radius: 8px;
  font-size: 1rem;
  transition: all 0.3s ease;
}

.date-input:focus {
  outline: none;
  border-color: #667eea;
  box-shadow: 0 2px 8px rgba(102, 126, 234, 0.2);
}

.date-separator {
  color: #999;
  font-size: 1.2rem;
}

.borrow-list {
  margin-bottom: 40px;
}

.empty-state {
  text-align: center;
  padding: 80px 20px;
  background: white;
  border-radius: 16px;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
}

.empty-icon {
  font-size: 4rem;
  margin-bottom: 20px;
}

.empty-state h3 {
  font-size: 1.5rem;
  font-weight: 600;
  color: #333;
  margin-bottom: 10px;
}

.empty-state p {
  font-size: 1rem;
  color: #666;
  margin-bottom: 30px;
}

.borrow-card {
  background: white;
  border-radius: 16px;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
  padding: 30px;
  margin-bottom: 20px;
  display: grid;
  grid-template-columns: 1fr 1fr 2fr auto;
  gap: 30px;
  transition: all 0.3s ease;
}

.borrow-card:hover {
  transform: translateY(-3px);
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.15);
}

.borrow-card.overdue {
  border-left: 4px solid #ff4d4f;
}

.borrow-book-info {
  display: flex;
  gap: 20px;
}

.book-cover {
  flex-shrink: 0;
  width: 100px;
  height: 140px;
  border-radius: 8px;
  overflow: hidden;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.book-cover img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.3s ease;
}

.book-cover:hover img {
  transform: scale(1.05);
}

.book-details h3 {
  font-size: 1.2rem;
  font-weight: 600;
  color: #333;
  margin-bottom: 5px;
}

.book-author {
  font-size: 0.9rem;
  color: #666;
  margin-bottom: 5px;
}

.book-isbn {
  font-size: 0.8rem;
  color: #999;
}

.borrow-user-info {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.borrow-user-info h4 {
  font-size: 1.1rem;
  font-weight: 600;
  color: #333;
  margin-bottom: 5px;
}

.user-email {
  font-size: 0.9rem;
  color: #666;
  margin-bottom: 5px;
}

.user-role {
  font-size: 0.8rem;
  color: #999;
  padding: 2px 8px;
  background-color: #f0f0f0;
  border-radius: 8px;
  width: fit-content;
}

.borrow-info {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.info-row {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.info-label {
  font-size: 0.9rem;
  color: #999;
  font-weight: 500;
}

.info-value {
  font-size: 0.9rem;
  color: #333;
  font-weight: 500;
}

.overdue-date {
  color: #ff4d4f;
  font-weight: 600;
}

.status-badge {
  padding: 4px 12px;
  border-radius: 12px;
  font-size: 0.8rem;
  font-weight: 600;
}

.status-badge.active {
  background-color: #e6f7ff;
  color: #1890ff;
}

.status-badge.returned {
  background-color: #f6ffed;
  color: #52c41a;
}

.status-badge.overdue {
  background-color: #fff7e6;
  color: #fa8c16;
}

.borrow-actions {
  display: flex;
  flex-direction: column;
  gap: 10px;
  justify-content: center;
}

.action-btn {
  padding: 10px 24px;
  border: none;
  border-radius: 8px;
  font-size: 0.9rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
}

.action-btn.primary {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
}

.action-btn.primary:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(102, 126, 234, 0.3);
}

.action-btn.secondary {
  background-color: #f0f0f0;
  color: #333;
  border: 1px solid #e0e0e0;
}

.action-btn.secondary:hover {
  background-color: #e0e0e0;
  transform: translateY(-2px);
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

.pagination {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 20px;
  margin-top: 30px;
}

.page-btn {
  padding: 8px 16px;
  border: 1px solid #e0e0e0;
  border-radius: 6px;
  background-color: white;
  color: #333;
  font-size: 0.9rem;
  cursor: pointer;
  transition: all 0.3s ease;
}

.page-btn:hover:not(:disabled) {
  border-color: #667eea;
  color: #667eea;
}

.page-btn:disabled {
  opacity: 0.5;
  cursor: not-allowed;
}

.page-info {
  font-size: 0.9rem;
  color: #666;
}

@media (max-width: 768px) {
  .all-borrow-view {
    padding: 20px 0;
  }
  
  .borrow-header h1 {
    font-size: 2rem;
  }
  
  .borrow-filters {
    flex-direction: column;
    align-items: stretch;
  }
  
  .search-input {
    min-width: unset;
  }
  
  .date-filter {
    justify-content: space-between;
  }
  
  .borrow-card {
    grid-template-columns: 1fr;
    gap: 20px;
  }
  
  .borrow-book-info {
    flex-direction: column;
    align-items: center;
    text-align: center;
  }
  
  .book-cover {
    width: 150px;
    height: 210px;
  }
  
  .borrow-actions {
    flex-direction: row;
    justify-content: center;
  }
}
</style>