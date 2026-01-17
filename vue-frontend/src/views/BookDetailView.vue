<template>
  <div class="book-detail-container">
    <HeaderComponent />
    <div class="book-detail-content">
      <div class="book-detail-card">
        <div class="book-detail-header">
          <img 
            :src="book.coverImage || 'https://via.placeholder.com/220x300?text=No+Cover'" 
            :alt="book.name"
            class="book-detail-cover"
          >
          <div class="book-detail-info">
            <h1 class="book-detail-title">{{ book.name }}</h1>
            <div class="book-detail-meta">
              <p class="book-detail-author">作者：{{ book.author }}</p>
              <p class="book-detail-publisher">出版社：{{ book.publisher }}</p>
              <p class="book-detail-publish-date">出版日期：{{ book.publishDate }}</p>
              <p class="book-detail-isbn">ISBN：{{ book.isbn }}</p>
              <p class="book-detail-category">分类：{{ book.category.name }}</p>
            </div>
            <div class="book-detail-price">¥{{ book.price }}</div>
            <div class="book-detail-stock">库存：{{ book.stock }} 本</div>
            <button 
              @click="borrowBook" 
              class="borrow-btn"
              :disabled="book.stock <= 0"
            >
              {{ book.stock <= 0 ? '库存不足' : '立即借阅' }}
            </button>
          </div>
        </div>
        <div class="book-detail-description">
          <h2>图书简介</h2>
          <p>{{ book.description }}</p>
        </div>
        <div v-if="message" class="message" :class="messageType">
          {{ message }}
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useUserStore } from '../stores/userStore'
import HeaderComponent from '../components/HeaderComponent.vue'

const route = useRoute()
const router = useRouter()
const userStore = useUserStore()

const bookId = ref<number>(Number(route.params.id))
const message = ref('')
const messageType = ref('success')

const book = ref({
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
  description: '《红楼梦》是中国古典四大名著之首，清代作家曹雪芹创作的章回体长篇小说，又名《石头记》《金玉缘》。小说以贾、史、王、薛四大家族的兴衰为背景，以贾宝玉和林黛玉的爱情悲剧为主线，描绘了一批举止见识高于须眉之上的闺阁佳人的人生百态，展现了真正的人性美和悲剧美，可以说是一部从各个角度展现中国古代社会百态的史诗性著作。'
})

const loadBookDetail = async () => {
  try {
    // 这里应该调用后端API获取图书详情
    // const response = await api.get(`/book/${bookId.value}`)
    // book.value = response
    console.log('加载图书详情:', bookId.value)
  } catch (error) {
    console.error('加载图书详情失败:', error)
  }
}

const borrowBook = async () => {
  if (!userStore.getIsLoggedIn) {
    router.push('/login')
    return
  }
  
  if (book.value.stock <= 0) {
    message.value = '库存不足，无法借阅'
    messageType.value = 'error'
    return
  }
  
  try {
    // 这里应该调用后端API进行借阅
    // const response = await api.post(`/book/borrow/${bookId.value}`)
    
    // 模拟借阅成功
    book.value.stock--
    message.value = '借阅成功'
    messageType.value = 'success'
    
    // 3秒后清除消息
    setTimeout(() => {
      message.value = ''
    }, 3000)
  } catch (error) {
    console.error('借阅失败:', error)
    message.value = '借阅失败，请稍后重试'
    messageType.value = 'error'
  }
}

onMounted(() => {
  loadBookDetail()
})
</script>

<style scoped>
.book-detail-container {
  min-height: 100vh;
  background-color: #f4f4f4;
}

.book-detail-content {
  max-width: 1200px;
  margin: 0 auto;
  padding: 30px 20px;
}

.book-detail-card {
  background-color: white;
  border-radius: 12px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  padding: 40px;
}

.book-detail-header {
  display: flex;
  gap: 40px;
  margin-bottom: 40px;
}

.book-detail-cover {
  width: 220px;
  height: 300px;
  object-fit: cover;
  border-radius: 8px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.book-detail-info {
  flex: 1;
}

.book-detail-title {
  font-size: 32px;
  font-weight: bold;
  color: #333;
  margin: 0 0 20px 0;
}

.book-detail-meta {
  margin-bottom: 20px;
}

.book-detail-meta p {
  margin: 8px 0;
  color: #666;
  font-size: 14px;
}

.book-detail-price {
  font-size: 32px;
  font-weight: bold;
  color: #d9534f;
  margin: 20px 0;
}

.book-detail-stock {
  font-size: 16px;
  color: #5cb85c;
  margin: 10px 0 20px 0;
}

.borrow-btn {
  padding: 14px 30px;
  background-color: #5cb85c;
  color: white;
  border: none;
  border-radius: 8px;
  font-size: 16px;
  font-weight: bold;
  cursor: pointer;
  transition: all 0.3s ease;
}

.borrow-btn:hover:not(:disabled) {
  background-color: #4cae4c;
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(92, 184, 92, 0.3);
}

.borrow-btn:disabled {
  background-color: #ccc;
  cursor: not-allowed;
}

.book-detail-description {
  margin-top: 40px;
  padding-top: 30px;
  border-top: 1px solid #eee;
}

.book-detail-description h2 {
  font-size: 20px;
  font-weight: bold;
  color: #333;
  margin: 0 0 20px 0;
}

.book-detail-description p {
  font-size: 16px;
  line-height: 1.8;
  color: #666;
  margin: 0;
}

.message {
  margin-top: 20px;
  padding: 15px;
  border-radius: 8px;
  font-size: 14px;
  text-align: center;
}

.message.success {
  background-color: #dff0d8;
  color: #3c763d;
  border: 1px solid #d6e9c6;
}

.message.error {
  background-color: #f2dede;
  color: #a94442;
  border: 1px solid #ebccd1;
}

@media (max-width: 768px) {
  .book-detail-content {
    padding: 20px 15px;
  }

  .book-detail-card {
    padding: 20px;
  }

  .book-detail-header {
    flex-direction: column;
    align-items: center;
    text-align: center;
    gap: 30px;
  }

  .book-detail-cover {
    width: 180px;
    height: 250px;
  }

  .book-detail-title {
    font-size: 24px;
  }

  .book-detail-price {
    font-size: 28px;
  }

  .book-detail-description {
    margin-top: 30px;
    padding-top: 20px;
  }

  .book-detail-description h2 {
    font-size: 18px;
  }

  .book-detail-description p {
    font-size: 14px;
    line-height: 1.6;
  }
}

@media (max-width: 480px) {
  .book-detail-card {
    padding: 15px;
  }

  .book-detail-cover {
    width: 150px;
    height: 200px;
  }

  .book-detail-title {
    font-size: 20px;
  }

  .book-detail-price {
    font-size: 24px;
  }

  .borrow-btn {
    width: 100%;
    padding: 12px;
  }
}
</style>
