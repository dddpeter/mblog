<template>
  <div class="home">
    <div class="hero">
      <div class="hero-content">
        <h1>烈焰之雨的Blog</h1>
        <p class="subtitle">分享技术，记录生活</p>
      </div>
    </div>
    
    <div class="section-container articles-container">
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
    </div>
    
    <div class="section-container">
      <div class="tools-section">
        <div class="tools-layout">
          <!-- 左侧：2048游戏 -->
          <div class="game-section">
            <Game2048 />
          </div>
          
          <!-- 右侧：二维码生成工具 -->
          <div class="qr-section">
            <QRCodeGenerator />
          </div>
        </div>
      </div>
    </div>
    
    
    <!-- 页脚 -->
    <footer class="footer">
      <div class="footer-content">
        <div class="footer-section">
          <h4>烈焰之雨的Blog</h4>
          <p>分享技术，记录生活，探索AI世界的无限可能</p>
          <div class="social-links">
            <a href="#" class="social-link"><i class="fas fa-envelope"></i></a>
            <a href="#" class="social-link"><i class="fab fa-github"></i></a>
            <a href="#" class="social-link"><i class="fab fa-linkedin"></i></a>
            <a href="#" class="social-link"><i class="fab fa-twitter"></i></a>
          </div>
        </div>
        
        <div class="footer-section">
          <h4>快速链接</h4>
          <ul class="footer-links">
            <li><router-link to="/">首页</router-link></li>
            <li><router-link to="/about">关于</router-link></li>
            <li><router-link to="/login">登录</router-link></li>
            <li><a href="#" @click="goToAdmin">管理后台</a></li>
          </ul>
        </div>
        
        <div class="footer-section">
          <h4>技术栈</h4>
          <ul class="footer-links">
            <li><a href="#">Spring Boot</a></li>
            <li><a href="#">Vue.js</a></li>
            <li><a href="#">MyBatis Plus</a></li>
            <li><a href="#">SQLite</a></li>
          </ul>
        </div>
        
        <div class="footer-section">
          <h4>联系信息</h4>
          <div class="contact-info">
            <p><i class="fas fa-envelope"></i> dddpeter@example.com</p>
            <p><i class="fas fa-globe"></i> www.dddpeter.com</p>
            <p><i class="fas fa-map-marker-alt"></i> 中国·北京</p>
            <p><i class="fas fa-clock"></i> 工作时间：9:00 - 18:00</p>
          </div>
        </div>
      </div>
      
      <div class="footer-bottom">
        <div class="footer-bottom-content">
          <p>&copy; 2024 烈焰之雨的Blog. 保留所有权利.</p>
          <div class="footer-bottom-links">
            <a href="#">隐私政策</a>
            <a href="#">服务条款</a>
            <a href="#">Cookie政策</a>
          </div>
        </div>
      </div>
    </footer>
  </div>
</template>

<script>
import { userAPI } from '@api/user.js'
import { articleAPI } from '@api/article.js'
import Game2048 from '@components/Game2048.vue'
import QRCodeGenerator from '@components/QRCodeGenerator.vue'

export default {
  name: 'Home',
  components: {
    Game2048,
    QRCodeGenerator
  },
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
      // 跳转到文章详情页
      this.$router.push(`/article/${article.id}`)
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
  padding: 3rem 0;
  background: 
    linear-gradient(rgba(36, 56, 36, 0.7), rgba(6, 6, 5, 0.7)), 
    url('/images/hero-bg.jpg') center/cover no-repeat;
    backdrop-filter: blur(10px);
  color: white;
  margin: 0 -1rem 0.8rem -1rem;
  position: relative;
  box-shadow: 
    0 2px 8px rgba(0,0,0,0.2),
    0 8px 25px rgba(0,0,0,0.15);
  overflow: hidden;
  border: 1px solid rgba(255, 121, 198, 0.1);
}

.hero-content {
  position: relative;
  z-index: 2;
}

.hero h1 {
  font-size: 3rem;
  margin-bottom: 1rem;
  font-weight: 700;
  background: var(--gradient-rainbow);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  filter: drop-shadow(0 2px 8px rgba(92, 225, 255, 0.5));
  margin: 0;
  animation: titlePulse 3s ease-in-out infinite;
}

@keyframes titlePulse {
  0%, 100% { filter: drop-shadow(0 2px 8px rgba(92, 225, 255, 0.5)); }
  50% { filter: drop-shadow(0 4px 16px rgba(160, 226, 95, 0.7)); }
}

.section-container {
  margin: 0 -1rem 1rem -1rem;
  background: #5a5f7a;
  border: 1px solid #7c82a4;
  border-radius: 10px;
  box-shadow: 0 4px 15px rgba(0,0,0,0.3);
  position: relative;
}




.subtitle {
  font-size: 1.3rem;
  margin-top: 1rem;
  opacity: 1;
  font-weight: 300;
  color: var(--color-secondary-lighter);
  text-shadow: 0 2px 4px rgba(208, 221, 120, 0.8);
  margin: 1rem 0 0 0;
}

.articles-section {
  padding: 1.5rem;
  text-align: left;
  position: relative;
  z-index: 1;
}

.articles-section h2 {
  font-size: 2rem;
  color: var(--text-primary);
  margin-bottom: 1.5rem;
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
  background: var(--gradient-primary);
  border-radius: var(--radius-sm);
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
  gap: 1.5rem;
  margin-top: 1.5rem;
}

.article-card {
  background: linear-gradient(135deg, #363a4f 0%, #424549 100%);
  border-radius: var(--radius-lg);
  box-shadow: var(--shadow-md);
  border: 1px solid #5a5f7a;
  transition: all var(--transition-normal);
  cursor: pointer;
  overflow: hidden;
  position: relative;
  min-height: 300px;
  display: flex;
  flex-direction: column;
}

.article-card::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  height: 3px;
  background: var(--gradient-rainbow);
  opacity: 0;
  transition: opacity var(--transition-normal);
}

.article-card:hover::before {
  opacity: 1;
}

.article-card:hover {
  transform: translateY(-5px) scale(1.02);
  box-shadow: var(--shadow-glow-rainbow);
  border-color: var(--color-primary-light);
}

.article-header {
  padding: 1.5rem 1.5rem 1rem 1.5rem;
  border-bottom: 1px solid #5a5f7a;
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  gap: 1rem;
}

.article-title {
  font-size: 1.3rem;
  font-weight: 600;
  color: var(--text-primary);
  margin: 0;
  line-height: 1.4;
  flex: 1;
  transition: color var(--transition-fast);
}

.article-card:hover .article-title {
  background: var(--gradient-primary);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.article-status {
  padding: 0.4rem 1rem;
  border-radius: var(--radius-xl);
  font-size: 0.8rem;
  font-weight: 700;
  white-space: nowrap;
  flex-shrink: 0;
  text-transform: uppercase;
  letter-spacing: 0.5px;
  box-shadow: var(--shadow-sm);
}

.article-status.published {
  background: linear-gradient(135deg, var(--color-success) 0%, var(--color-secondary-light) 100%);
  color: #1a1a1a;
  text-shadow: 0 1px 2px rgba(255, 255, 255, 0.3);
  border: 1px solid rgba(255, 255, 255, 0.2);
}

.article-meta {
  padding: 0 1.5rem 1rem 1.5rem;
  display: flex;
  justify-content: space-between;
  font-size: 0.9rem;
  color: var(--color-primary-lighter);
}

.article-content {
  padding: 0 1.5rem 3.5rem 1.5rem;
  color: var(--text-primary);
  line-height: 1.6;
  text-align: justify;
  flex: 1;
}

.article-footer {
  padding: 0 1.5rem 1rem 1.5rem;
  position: absolute;
  bottom: 0;
  left: 0;
  right: 0;
  display: flex;
  justify-content: flex-end;
  align-items: center;
}

.read-more-btn {
  background: var(--gradient-rainbow);
  color: #1a1a1a;
  border: none;
  padding: 0.5rem 1.2rem;
  border-radius: var(--radius-xl);
  font-size: 0.85rem;
  cursor: pointer;
  transition: all var(--transition-normal);
  font-weight: 800;
  position: relative;
  overflow: hidden;
  z-index: 1;
  text-shadow: 0 1px 2px rgba(255, 255, 255, 0.3);
  border: 2px solid rgba(255, 255, 255, 0.3);
  letter-spacing: 0.5px;
}

.read-more-btn::before {
  content: '';
  position: absolute;
  top: 50%;
  left: 50%;
  width: 0;
  height: 0;
  border-radius: var(--radius-full);
  background: rgba(255, 255, 255, 0.3);
  transform: translate(-50%, -50%);
  transition: width var(--transition-slow), height var(--transition-slow);
  z-index: -1;
}

.read-more-btn:hover::before {
  width: 300px;
  height: 300px;
}

.read-more-btn:hover {
  transform: translateY(-2px) scale(1.08);
  box-shadow: var(--shadow-glow-rainbow);
}

.tools-section {
  padding: 1.5rem;
  position: relative;
  z-index: 1;
}

.tools-layout {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 1.5rem;
  align-items: stretch;
}

.game-section {
  background: #363a4f;
  padding: 1.5rem;
  border-radius: 10px;
  border: 1px solid #7c82a4;
  box-shadow: 0 4px 15px rgba(0,0,0,0.3);
  display: flex;
  flex-direction: column;
  min-height: 500px;
}

.qr-section {
  background: #363a4f;
  padding: 1.5rem;
  border-radius: 10px;
  border: 1px solid #7c82a4;
  box-shadow: 0 4px 15px rgba(0,0,0,0.3);
  display: flex;
  flex-direction: column;
  min-height: 500px;
}


.login-section {
  background: var(--bg-card);
  padding: var(--spacing-xl);
  border-radius: var(--radius-lg);
  box-shadow: var(--shadow-md);
  border: 1px solid var(--border-primary);
  max-width: 600px;
  margin: 0 auto 2rem auto;
}

.login-section h3 {
  margin-bottom: var(--spacing-sm);
  color: var(--text-primary);
  text-align: center;
}

.login-section p {
  color: var(--color-primary-lighter);
  margin-bottom: var(--spacing-lg);
  text-align: center;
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
  background: var(--border-primary);
  color: var(--text-primary);
}

.login-btn:hover {
  background: #8be9fd;
  color: var(--text-white);
  transform: translateY(-2px);
  box-shadow: var(--shadow-glow-blue);
}

.admin-btn-primary {
  background: var(--gradient-primary);
  color: var(--text-white);
  font-weight: 600;
}

.admin-btn-primary:hover {
  transform: translateY(-2px);
  box-shadow: var(--shadow-glow-blue);
}

.api-test {
  background: var(--bg-card);
  padding: var(--spacing-xl);
  border-radius: var(--radius-lg);
  box-shadow: var(--shadow-md);
  border: 1px solid var(--border-primary);
  max-width: 600px;
  margin: 0 auto;
}

.api-test h3 {
  margin-bottom: var(--spacing-md);
  color: var(--text-primary);
}

.test-buttons {
  display: flex;
  gap: 1rem;
  margin-bottom: 1rem;
  flex-wrap: wrap;
}

.test-btn {
  background: var(--gradient-primary);
  color: var(--text-white);
  border: none;
  padding: 0.8rem 1.5rem;
  border-radius: var(--radius-sm);
  font-size: 0.9rem;
  font-weight: 600;
  cursor: pointer;
  transition: all var(--transition-normal);
  flex: 1;
  min-width: 120px;
}

.test-btn:hover:not(:disabled) {
  transform: translateY(-2px);
  box-shadow: var(--shadow-glow-blue);
}

.test-btn:disabled {
  opacity: 0.6;
  cursor: not-allowed;
  transform: none;
}

.api-response {
  margin-top: 1rem;
  text-align: left;
}

.api-response h4 {
  margin-bottom: var(--spacing-sm);
  color: var(--text-primary);
}

.api-response pre {
  background: var(--bg-primary);
  color: var(--text-primary);
  padding: var(--spacing-md);
  border-radius: var(--radius-sm);
  border-left: 4px solid var(--color-primary-dark);
  border: 1px solid var(--border-primary);
  overflow-x: auto;
}

/* 页脚样式 */
.footer {
  background: #363a4f;
  color: var(--text-primary);
  margin-top: var(--spacing-xl);
  margin-left: -1rem;
  margin-right: -1rem;
  border-top: 2px solid #7c82a4;
  box-shadow: var(--shadow-md);
  position: relative;
}


.footer-content {
  max-width: 1200px;
  margin: 0 auto;
  padding: 2rem 2rem 1.5rem 2rem;
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 1.5rem;
  position: relative;
  z-index: 1;
}

.footer-section {
  text-align: center;
  min-height: 150px;
  display: flex;
  flex-direction: column;
  justify-content: flex-start;
}

.footer-section h4 {
  font-size: 1.2rem;
  margin-bottom: var(--spacing-md);
  background: var(--gradient-primary);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  font-weight: 700;
  text-align: center;
  flex-shrink: 0;
}

.footer-section p {
  color: #bdc3c7;
  line-height: 1.6;
  margin-bottom: 1rem;
}

.social-links {
  display: flex;
  gap: 1rem;
  margin-top: 1rem;
  justify-content: center;
}

.social-link {
  display: inline-block;
  width: 40px;
  height: 40px;
  background: rgba(79, 193, 255, 0.2);
  border-radius: var(--radius-full);
  display: flex;
  align-items: center;
  justify-content: center;
  text-decoration: none;
  font-size: 1.2rem;
  transition: all var(--transition-normal);
  color: var(--color-primary-light);
}

.social-link i {
  font-size: 1.2rem;
}

.social-link:hover {
  background: var(--gradient-rainbow);
  color: var(--text-white);
  transform: translateY(-3px) rotate(5deg) scale(1.1);
  box-shadow: var(--shadow-glow-rainbow);
}

.footer-links {
  list-style: none;
  padding: 0;
  margin: 0;
  flex: 1;
}

.footer-links li {
  margin-bottom: 0.5rem;
}

.footer-links a {
  color: #bdc3c7;
  text-decoration: none;
  transition: color 0.3s ease;
}

.footer-links a:hover {
  color: #ecf0f1;
}

.contact-info {
  flex: 1;
}

.contact-info p {
  margin-bottom: 0.5rem;
  font-size: 0.9rem;
  display: flex;
  align-items: center;
  justify-content: center;
}

.contact-info p i {
  margin-right: 0.5rem;
  width: 1rem;
  text-align: center;
}

.footer-bottom {
  padding: 1.5rem 2rem;
  position: relative;
  z-index: 1;
}

.footer-bottom-content {
  max-width: 1200px;
  margin: 0 auto;
  display: flex;
  justify-content: space-between;
  align-items: center;
  flex-wrap: wrap;
  gap: 1rem;
}

.footer-bottom p {
  color: #bdc3c7;
  margin: 0;
  font-size: 0.9rem;
}

.footer-bottom-links {
  display: flex;
  gap: 2rem;
}

.footer-bottom-links a {
  color: #bdc3c7;
  text-decoration: none;
  font-size: 0.9rem;
  transition: color 0.3s ease;
}

.footer-bottom-links a:hover {
  color: #ecf0f1;
}

@media (max-width: 768px) {
  .tools-layout {
    grid-template-columns: 1fr;
    gap: 1.5rem;
  }
  
  .footer-content {
    grid-template-columns: 1fr;
    padding: 2rem 1rem;
  }
  
  .footer-bottom-content {
    flex-direction: column;
    text-align: center;
  }
  
  .footer-bottom-links {
    justify-content: center;
  }
  
  .social-links {
    justify-content: center;
  }
}
</style>
