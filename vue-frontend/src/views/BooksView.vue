<template>
  <div class="books-container">
    <HeaderComponent />
    <div class="books-content">
      <div class="search-section">
        <div class="search-bar">
          <form @submit.prevent="handleSearch">
            <input 
              type="text" 
              v-model="keyword" 
              placeholder="搜索图书名称、作者或ISBN"
            >
            <button type="submit" class="search-btn">搜索</button>
          </form>
        </div>
        <div class="categories">
          <h3>图书分类</h3>
          <div class="category-list">
            <button 
              @click="selectCategory(null)" 
              class="category-item" 
              :class="{ active: currentCategoryId === null }"
            >
              全部
            </button>
            <button 
              v-for="category in categories" 
              :key="category.id"
              @click="selectCategory(category.id)"
              class="category-item"
              :class="{ active: currentCategoryId === category.id }"
            >
              {{ category.name }}
            </button>
          </div>
        </div>
      </div>
      <div class="books-list">
        <h2>图书列表</h2>
        <div class="book-grid">
          <div 
            v-for="book in books" 
            :key="book.id"
            class="book-item"
          >
            <img 
              :src="book.coverImage || 'https://via.placeholder.com/140x200?text=No+Cover'" 
              :alt="book.name"
              class="book-cover"
            >
            <h4 class="book-title">{{ book.name }}</h4>
            <p class="book-author">作者：{{ book.author }}</p>
            <p class="book-category">分类：{{ book.category.name }}</p>
            <p class="book-price">价格：¥{{ book.price }}</p>
            <p class="book-stock">库存：{{ book.stock }}</p>
            <router-link :to="`/book/${book.id}`" class="detail-btn">查看详情</router-link>
          </div>
        </div>
        <div class="pagination" v-if="totalPages > 1">
          <button 
            @click="changePage(1)" 
            class="page-btn"
            :disabled="currentPage === 1"
          >
            首页
          </button>
          <button 
            @click="changePage(currentPage - 1)" 
            class="page-btn"
            :disabled="currentPage === 1"
          >
            上一页
          </button>
          <span class="page-info">
            第 {{ currentPage }} 页，共 {{ totalPages }} 页
          </span>
          <button 
            @click="changePage(currentPage + 1)" 
            class="page-btn"
            :disabled="currentPage === totalPages"
          >
            下一页
          </button>
          <button 
            @click="changePage(totalPages)" 
            class="page-btn"
            :disabled="currentPage === totalPages"
          >
            末页
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import HeaderComponent from '../components/HeaderComponent.vue'

const keyword = ref('')
const currentCategoryId = ref<number | null>(null)
const currentPage = ref(1)
const totalPages = ref(1)

const categories = ref([
  { id: 1, name: '文学' },
  { id: 2, name: '历史' },
  { id: 3, name: '哲学' },
  { id: 4, name: '科技' },
  { id: 5, name: '艺术' },
  { id: 6, name: '教育' }
])

const books = ref([
  {
    id: 1,
    name: '红楼梦',
    author: '曹雪芹',
    category: { id: 1, name: '文学' },
    price: 99.00,
    stock: 10,
    coverImage: null,
    publisher: '人民文学出版社',
    publishDate: '1996-12-01',
    isbn: '9787020002207',
    description: '《红楼梦》是中国古典四大名著之首，清代作家曹雪芹创作的章回体长篇小说。'
  },
  {
    id: 2,
    name: '三国演义',
    author: '罗贯中',
    category: { id: 1, name: '文学' },
    price: 88.00,
    stock: 8,
    coverImage: null,
    publisher: '人民文学出版社',
    publishDate: '1998-05-01',
    isbn: '9787020002207',
    description: '《三国演义》是中国古典四大名著之一，元末明初小说家罗贯中所著。'
  },
  {
    id: 3,
    name: '水浒传',
    author: '施耐庵',
    category: { id: 1, name: '文学' },
    price: 77.00,
    stock: 12,
    coverImage: null,
    publisher: '人民文学出版社',
    publishDate: '1997-08-01',
    isbn: '9787020002207',
    description: '《水浒传》是中国古典四大名著之一，元末明初小说家施耐庵所著。'
  },
  {
    id: 4,
    name: '西游记',
    author: '吴承恩',
    category: { id: 1, name: '文学' },
    price: 66.00,
    stock: 15,
    coverImage: null,
    publisher: '人民文学出版社',
    publishDate: '1999-01-01',
    isbn: '9787020002207',
    description: '《西游记》是中国古典四大名著之一，明代小说家吴承恩所著。'
  },
  {
    id: 5,
    name: '人类简史',
    author: '尤瓦尔·赫拉利',
    category: { id: 4, name: '科技' },
    price: 55.00,
    stock: 20,
    coverImage: null,
    publisher: '中信出版社',
    publishDate: '2014-11-01',
    isbn: '9787508647357',
    description: '《人类简史》是以色列作家尤瓦尔·赫拉利的一部全球畅销书。'
  },
  {
    id: 6,
    name: '时间简史',
    author: '史蒂芬·霍金',
    category: { id: 4, name: '科技' },
    price: 44.00,
    stock: 18,
    coverImage: null,
    publisher: '湖南科学技术出版社',
    publishDate: '1992-02-01',
    isbn: '9787535710668',
    description: '《时间简史》是英国物理学家史蒂芬·霍金的一部科普著作。'
  }
])

const handleSearch = () => {
  // 这里应该调用后端API进行搜索
  console.log('搜索关键词:', keyword.value)
  // 模拟搜索结果
}

const selectCategory = (categoryId: number | null) => {
  currentCategoryId.value = categoryId
  currentPage.value = 1
  // 这里应该调用后端API获取对应分类的图书
  console.log('选择分类:', categoryId)
}

const changePage = (page: number) => {
  if (page >= 1 && page <= totalPages.value) {
    currentPage.value = page
    // 这里应该调用后端API获取对应页码的图书
    console.log('切换到页面:', page)
  }
}

onMounted(() => {
  // 这里应该调用后端API获取图书列表和分类
  console.log('加载图书列表')
})
</script>

<style scoped>
.books-container {
  min-height: 100vh;
  background-color: #f4f4f4;
}

.books-content {
  max-width: 1200px;
  margin: 0 auto;
  padding: 30px 20px;
}

.search-section {
  background-color: white;
  border-radius: 12px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  padding: 30px;
  margin-bottom: 30px;
}

.search-bar {
  margin-bottom: 30px;
}

.search-bar form {
  display: flex;
  gap: 10px;
}

.search-bar input {
  flex: 1;
  padding: 12px;
  border: 1px solid #ddd;
  border-radius: 8px;
  font-size: 14px;
  transition: all 0.3s ease;
}

.search-bar input:focus {
  outline: none;
  border-color: #5cb85c;
  box-shadow: 0 0 0 3px rgba(92, 184, 92, 0.1);
}

.search-btn {
  padding: 12px 24px;
  background-color: #5cb85c;
  color: white;
  border: none;
  border-radius: 8px;
  font-size: 14px;
  font-weight: bold;
  cursor: pointer;
  transition: all 0.3s ease;
}

.search-btn:hover {
  background-color: #4cae4c;
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(92, 184, 92, 0.3);
}

.categories h3 {
  margin: 0 0 20px 0;
  color: #333;
  font-size: 18px;
  font-weight: bold;
}

.category-list {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
}

.category-item {
  padding: 8px 16px;
  background-color: #f0f0f0;
  border: none;
  border-radius: 20px;
  font-size: 14px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.category-item:hover {
  background-color: #e0e0e0;
  transform: translateY(-2px);
}

.category-item.active {
  background-color: #5cb85c;
  color: white;
}

.books-list {
  background-color: white;
  border-radius: 12px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  padding: 30px;
}

.books-list h2 {
  margin: 0 0 30px 0;
  color: #333;
  font-size: 24px;
  font-weight: bold;
}

.book-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
  gap: 30px;
  margin-bottom: 30px;
}

.book-item {
  background-color: #f9f9f9;
  border-radius: 12px;
  padding: 20px;
  text-align: center;
  transition: all 0.3s ease;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
}

.book-item:hover {
  transform: translateY(-5px);
  box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
  background-color: white;
}

.book-cover {
  max-width: 140px;
  height: 200px;
  object-fit: cover;
  border-radius: 8px;
  margin-bottom: 15px;
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
}

.book-title {
  margin: 0 0 10px 0;
  font-size: 16px;
  font-weight: bold;
  color: #333;
  min-height: 48px;
}

.book-author,
.book-category {
  margin: 0 0 8px 0;
  font-size: 14px;
  color: #666;
}

.book-price {
  margin: 0 0 8px 0;
  font-size: 16px;
  font-weight: bold;
  color: #d9534f;
}

.book-stock {
  margin: 0 0 15px 0;
  font-size: 14px;
  color: #5cb85c;
}

.detail-btn {
  display: inline-block;
  padding: 8px 20px;
  background-color: #5bc0de;
  color: white;
  border: none;
  border-radius: 8px;
  font-size: 14px;
  font-weight: 500;
  text-decoration: none;
  transition: all 0.3s ease;
}

.detail-btn:hover {
  background-color: #31b0d5;
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(91, 192, 222, 0.3);
}

.pagination {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 10px;
  margin-top: 30px;
}

.page-btn {
  padding: 8px 16px;
  background-color: #f0f0f0;
  border: none;
  border-radius: 8px;
  font-size: 14px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.page-btn:hover:not(:disabled) {
  background-color: #e0e0e0;
  transform: translateY(-2px);
}

.page-btn:disabled {
  opacity: 0.5;
  cursor: not-allowed;
}

.page-info {
  font-size: 14px;
  color: #666;
}

@media (max-width: 768px) {
  .books-content {
    padding: 20px 15px;
  }

  .search-section {
    padding: 20px;
  }

  .books-list {
    padding: 20px;
  }

  .book-grid {
    grid-template-columns: repeat(auto-fill, minmax(180px, 1fr));
    gap: 20px;
  }

  .book-item {
    padding: 15px;
  }

  .book-cover {
    max-width: 120px;
    height: 180px;
  }

  .book-title {
    font-size: 14px;
    min-height: 40px;
  }

  .pagination {
    flex-wrap: wrap;
    gap: 8px;
  }

  .page-btn {
    padding: 6px 12px;
    font-size: 13px;
  }
}

@media (max-width: 480px) {
  .search-bar form {
    flex-direction: column;
  }

  .category-list {
    justify-content: center;
  }

  .book-grid {
    grid-template-columns: 1fr;
  }
}
</style>
