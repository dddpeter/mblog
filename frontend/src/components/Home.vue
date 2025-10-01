<template>
  <div class="home">
    <div class="hero">
      <h1>烈焰之雨的Blog</h1>
      <p class="subtitle">分享技术，记录生活</p>
    </div>
    
    <div class="articles-section">
      <h2>最新文章</h2>
      <div v-if="loading" class="loading">
        <div class="loading-spinner"></div>
        <p>加载中...</p>
      </div>
      <div v-else-if="articles.length === 0" class="no-articles">
        <p>暂无文章发布</p>
      </div>
      <div v-else class="articles-grid">
        <div 
          v-for="article in publishedArticles" 
          :key="article.id" 
          class="article-card"
          @click="viewArticle(article)"
        >
          <div class="article-header">
            <h3 class="article-title">{{ article.title }}</h3>
            <span class="article-status published">已发布</span>
          </div>
          <div class="article-meta">
            <span class="author">作者：{{ getAuthorName(article.authorId) }}</span>
            <span class="date">{{ formatDate(article.createdAt) }}</span>
          </div>
          <div class="article-content">
            {{ article.content.substring(0, 150) }}{{ article.content.length > 150 ? '...' : '' }}
          </div>
          <div class="article-footer">
            <button class="read-more-btn">阅读更多</button>
          </div>
        </div>
      </div>
    </div>
    
    <div class="admin-section">
      <h3>管理后台</h3>
      <p>登录后可以管理用户和文章</p>
      <div class="admin-buttons">
        <button @click="goToLogin" class="admin-btn login-btn">
          <i class="icon">🔐</i>
          登录管理后台
        </button>
        <button @click="goToAdmin" class="admin-btn admin-btn-primary">
          <i class="icon">⚙️</i>
          直接进入后台
        </button>
      </div>
    </div>
  </div>
</template>

<script>
import { userAPI } from '../api/user.js'
import { articleAPI } from '../api/article.js'

export default {
  name: 'Home',
  data() {
    return {
      loading: false,
      articles: [],
      users: []
    }
  },
  computed: {
    publishedArticles() {
      return this.articles.filter(article => article.status === 'PUBLISHED')
    }
  },
  async mounted() {
    await this.loadArticles()
    await this.loadUsers()
  },
  methods: {
    async loadArticles() {
      this.loading = true
      try {
        const response = await articleAPI.getAllArticles()
        if (response.data.success) {
          this.articles = response.data.data
        }
      } catch (error) {
        console.error('加载文章失败:', error)
      } finally {
        this.loading = false
      }
    },

    async loadUsers() {
      try {
        const response = await userAPI.getAllUsers()
        if (response.data.success) {
          this.users = response.data.data
        }
      } catch (error) {
        console.error('加载用户失败:', error)
      }
    },

    getAuthorName(authorId) {
      const user = this.users.find(u => u.id === authorId)
      return user ? (user.fullName || user.username) : '未知作者'
    },

    formatDate(dateString) {
      return new Date(dateString).toLocaleDateString('zh-CN')
    },

    viewArticle(article) {
      // 这里可以跳转到文章详情页，暂时显示alert
      alert(`查看文章：${article.title}\n\n${article.content}`)
    },
    
    goToLogin() {
      this.$router.push('/login')
    },
    
    goToAdmin() {
      this.$router.push('/admin')
    }
  }
}
</script>

<style scoped>
.home {
  text-align: center;
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 1rem;
}

.hero {
  margin-bottom: 3rem;
  padding: 3rem 0;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border-radius: 15px;
  margin: 0 -1rem 3rem -1rem;
}

.hero h1 {
  font-size: 3rem;
  margin-bottom: 1rem;
  font-weight: 700;
  text-shadow: 0 2px 4px rgba(0,0,0,0.3);
}

.subtitle {
  font-size: 1.3rem;
  opacity: 0.9;
  font-weight: 300;
}

.articles-section {
  margin-bottom: 3rem;
  text-align: left;
}

.articles-section h2 {
  font-size: 2rem;
  color: #333;
  margin-bottom: 2rem;
  text-align: center;
  position: relative;
}

.articles-section h2::after {
  content: '';
  position: absolute;
  bottom: -10px;
  left: 50%;
  transform: translateX(-50%);
  width: 60px;
  height: 3px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  border-radius: 2px;
}

.loading {
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 3rem;
  color: #666;
}

.loading-spinner {
  width: 40px;
  height: 40px;
  border: 4px solid #f3f3f3;
  border-top: 4px solid #667eea;
  border-radius: 50%;
  animation: spin 1s linear infinite;
  margin-bottom: 1rem;
}

@keyframes spin {
  0% { transform: rotate(0deg); }
  100% { transform: rotate(360deg); }
}

.no-articles {
  text-align: center;
  padding: 3rem;
  color: #666;
  font-size: 1.1rem;
}

.articles-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
  gap: 2rem;
  margin-top: 2rem;
}

.article-card {
  background: white;
  border-radius: 12px;
  box-shadow: 0 4px 12px rgba(0,0,0,0.1);
  transition: all 0.3s ease;
  cursor: pointer;
  overflow: hidden;
}

.article-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 8px 25px rgba(0,0,0,0.15);
}

.article-header {
  padding: 1.5rem 1.5rem 1rem 1.5rem;
  border-bottom: 1px solid #f0f0f0;
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  gap: 1rem;
}

.article-title {
  font-size: 1.3rem;
  font-weight: 600;
  color: #333;
  margin: 0;
  line-height: 1.4;
  flex: 1;
}

.article-status {
  padding: 0.3rem 0.8rem;
  border-radius: 15px;
  font-size: 0.8rem;
  font-weight: 500;
  white-space: nowrap;
  flex-shrink: 0;
}

.article-status.published {
  background: #d4edda;
  color: #155724;
}

.article-meta {
  padding: 0 1.5rem 1rem 1.5rem;
  display: flex;
  justify-content: space-between;
  font-size: 0.9rem;
  color: #666;
}

.article-content {
  padding: 0 1.5rem 1.5rem 1.5rem;
  color: #555;
  line-height: 1.6;
  text-align: justify;
}

.article-footer {
  padding: 0 1.5rem 1.5rem 1.5rem;
}

.read-more-btn {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border: none;
  padding: 0.6rem 1.2rem;
  border-radius: 20px;
  font-size: 0.9rem;
  cursor: pointer;
  transition: all 0.3s ease;
}

.read-more-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(102, 126, 234, 0.4);
}

.admin-section {
  background: white;
  padding: 2rem;
  border-radius: 10px;
  box-shadow: 0 4px 6px rgba(0,0,0,0.1);
  max-width: 600px;
  margin: 0 auto 2rem auto;
}

.admin-section h3 {
  margin-bottom: 0.5rem;
  color: #333;
}

.admin-section p {
  color: #666;
  margin-bottom: 1.5rem;
}

.admin-buttons {
  display: flex;
  gap: 1rem;
  justify-content: center;
  flex-wrap: wrap;
}

.admin-btn {
  padding: 0.8rem 1.5rem;
  border: none;
  border-radius: 5px;
  font-size: 0.9rem;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  gap: 0.5rem;
  min-width: 150px;
  justify-content: center;
}

.login-btn {
  background: #6c757d;
  color: white;
}

.login-btn:hover {
  background: #5a6268;
  transform: translateY(-2px);
}

.admin-btn-primary {
  background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
  color: white;
}

.admin-btn-primary:hover {
  background: linear-gradient(135deg, #218838 0%, #1ea085 100%);
  transform: translateY(-2px);
}

.api-test {
  background: white;
  padding: 2rem;
  border-radius: 10px;
  box-shadow: 0 4px 6px rgba(0,0,0,0.1);
  max-width: 600px;
  margin: 0 auto;
}

.api-test h3 {
  margin-bottom: 1rem;
  color: #333;
}

.test-buttons {
  display: flex;
  gap: 1rem;
  margin-bottom: 1rem;
  flex-wrap: wrap;
}

.test-btn {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border: none;
  padding: 0.8rem 1.5rem;
  border-radius: 5px;
  font-size: 0.9rem;
  cursor: pointer;
  transition: opacity 0.3s ease;
  flex: 1;
  min-width: 120px;
}

.test-btn:hover:not(:disabled) {
  opacity: 0.9;
}

.test-btn:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

.api-response {
  margin-top: 1rem;
  text-align: left;
}

.api-response h4 {
  margin-bottom: 0.5rem;
  color: #333;
}

.api-response pre {
  background: #f8f9fa;
  padding: 1rem;
  border-radius: 5px;
  border-left: 4px solid #667eea;
  overflow-x: auto;
}
</style>
