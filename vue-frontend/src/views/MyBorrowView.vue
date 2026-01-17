<template>
  <div class="my-borrow-view">
    <div class="borrow-header">
      <h1>我的借阅记录</h1>
      <p>查看和管理您的图书借阅情况</p>
    </div>
    
    <div class="borrow-stats">
      <div class="stat-card">
        <div class="stat-icon active">📚</div>
        <div class="stat-info">
          <h3>{{ activeCount }}</h3>
          <p>当前借阅</p>
        </div>
      </div>
      <div class="stat-card">
        <div class="stat-icon returned">✅</div>
        <div class="stat-info">
          <h3>{{ returnedCount }}</h3>
          <p>已归还</p>
        </div>
      </div>
      <div class="stat-card">
        <div class="stat-icon overdue">⚠️</div>
        <div class="stat-info">
          <h3>{{ overdueCount }}</h3>
          <p>逾期未还</p>
        </div>
      </div>
    </div>
    
    <div class="borrow-filters">
      <select v-model="filterStatus" class="filter-select">
        <option value="all">全部状态</option>
        <option value="active">当前借阅</option>
        <option value="returned">已归还</option>
        <option value="overdue">逾期未还</option>
      </select>
      <input 
        type="text" 
        v-model="searchKeyword" 
        placeholder="搜索图书名称..." 
        class="search-input"
      />
    </div>
    
    <div class="borrow-list">
      <div v-if="filteredBorrows.length === 0" class="empty-state">
        <div class="empty-icon">📭</div>
        <h3>暂无借阅记录</h3>
        <p>您还没有借阅任何图书</p>
        <router-link to="/books" class="browse-btn">去浏览图书</router-link>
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
            @click="returnBook(borrow.id)"
          >
            归还图书
          </button>
          <button 
            v-else 
            class="action-btn secondary"
            @click="renewBook(borrow.id)"
          >
            再次借阅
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
const currentPage = ref(1)
const pageSize = 10

// 模拟借阅数据
interface Book {
  id: number
  title: string
  author: string
  isbn: string
  cover: string
}

interface Borrow {
  id: number
  book: Book
  borrowDate: string
  dueDate: string
  returnDate: string | null
  status: 'active' | 'returned' | 'overdue'
}

const borrows = ref<Borrow[]>([
  {
    id: 1,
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
  }
])

// 计算属性
const activeCount = computed(() => {
  return borrows.value.filter(b => b.status === 'active').length
})

const returnedCount = computed(() => {
  return borrows.value.filter(b => b.status === 'returned').length
})

const overdueCount = computed(() => {
  return borrows.value.filter(b => b.status === 'overdue').length
})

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
      b.book.author.toLowerCase().includes(keyword)
    )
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

const returnBook = (borrowId: number) => {
  // 实际项目中，这里应该调用后端API归还图书
  const borrow = borrows.value.find(b => b.id === borrowId)
  if (borrow) {
    const dateStr = new Date().toISOString().split('T')[0]
    borrow.returnDate = dateStr || null
    borrow.status = 'returned'
  }
}

const renewBook = (borrowId: number) => {
  // 实际项目中，这里应该调用后端API续借图书
  const borrow = borrows.value.find(b => b.id === borrowId)
  if (borrow) {
    const dueDate = new Date(borrow.dueDate)
    dueDate.setDate(dueDate.getDate() + 30)
    const dateStr = dueDate.toISOString().split('T')[0]
    borrow.dueDate = dateStr || borrow.dueDate
    borrow.status = 'active'
    borrow.returnDate = null
  }
}

onMounted(() => {
  // 实际项目中，这里应该从后端获取借阅记录
  // userStore.fetchBorrowRecords()
})
</script>

<style scoped>
.my-borrow-view {
  padding: 40px 0;
}

.borrow-header {
  text-align: center;
  margin-bottom: 40px;
}

.borrow-header h1 {
  font-size: 2.5rem;
  font-weight: 700;
  color: #333;
  margin-bottom: 10px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.borrow-header p {
  font-size: 1.1rem;
  color: #666;
}

.borrow-stats {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 20px;
  margin-bottom: 40px;
}

.stat-card {
  background: white;
  border-radius: 16px;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
  padding: 30px;
  display: flex;
  align-items: center;
  gap: 20px;
  transition: all 0.3s ease;
}

.stat-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.15);
}

.stat-icon {
  font-size: 2.5rem;
  width: 80px;
  height: 80px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 12px;
  background-color: #f0f0f0;
  transition: all 0.3s ease;
}

.stat-icon.active {
  background-color: #e6f7ff;
}

.stat-icon.returned {
  background-color: #f6ffed;
}

.stat-icon.overdue {
  background-color: #fff7e6;
}

.stat-info h3 {
  font-size: 2rem;
  font-weight: 700;
  color: #333;
  margin-bottom: 5px;
}

.stat-info p {
  font-size: 0.9rem;
  color: #666;
}

.borrow-filters {
  display: flex;
  gap: 20px;
  margin-bottom: 30px;
  flex-wrap: wrap;
}

.filter-select {
  padding: 12px 20px;
  border: 1px solid #e0e0e0;
  border-radius: 8px;
  font-size: 1rem;
  background-color: white;
  cursor: pointer;
  transition: all 0.3s ease;
}

.filter-select:hover {
  border-color: #667eea;
  box-shadow: 0 2px 8px rgba(102, 126, 234, 0.1);
}

.search-input {
  flex: 1;
  min-width: 300px;
  padding: 12px 20px;
  border: 1px solid #e0e0e0;
  border-radius: 8px;
  font-size: 1rem;
  transition: all 0.3s ease;
}

.search-input:focus {
  outline: none;
  border-color: #667eea;
  box-shadow: 0 2px 8px rgba(102, 126, 234, 0.2);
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

.browse-btn {
  display: inline-block;
  padding: 12px 30px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border-radius: 8px;
  text-decoration: none;
  font-size: 1rem;
  font-weight: 600;
  transition: all 0.3s ease;
}

.browse-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(102, 126, 234, 0.3);
}

.borrow-card {
  background: white;
  border-radius: 16px;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
  padding: 30px;
  margin-bottom: 20px;
  display: grid;
  grid-template-columns: 1fr 2fr auto;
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
  .my-borrow-view {
    padding: 20px 0;
  }
  
  .borrow-header h1 {
    font-size: 2rem;
  }
  
  .borrow-stats {
    grid-template-columns: 1fr;
  }
  
  .borrow-filters {
    flex-direction: column;
  }
  
  .search-input {
    min-width: unset;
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