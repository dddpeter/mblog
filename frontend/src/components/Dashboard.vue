<template>
  <Container type="page">
      <div class="stats-grid">
      <div class="stat-card">
        <div class="stat-icon">👥</div>
        <div class="stat-content">
          <div class="stat-number">{{ stats.totalUsers }}</div>
          <div class="stat-label">总用户数</div>
        </div>
      </div>
      
      <div class="stat-card">
        <div class="stat-icon">📝</div>
        <div class="stat-content">
          <div class="stat-number">{{ stats.totalArticles }}</div>
          <div class="stat-label">总文章数</div>
        </div>
      </div>
      
      <div class="stat-card">
        <div class="stat-icon">📢</div>
        <div class="stat-content">
          <div class="stat-number">{{ stats.publishedArticles }}</div>
          <div class="stat-label">已发布文章</div>
        </div>
      </div>
      
      <div class="stat-card">
        <div class="stat-icon">📄</div>
        <div class="stat-content">
          <div class="stat-number">{{ stats.draftArticles }}</div>
          <div class="stat-label">草稿文章</div>
        </div>
      </div>
    </div>
    
    <div class="content-grid">
      <div class="recent-articles">
        <h3>最近文章</h3>
        <div class="article-list">
          <div v-for="article in recentArticles" :key="article.id" class="article-item">
            <div class="article-title">{{ article.title }}</div>
            <div class="article-meta">
              <span class="status-badge" :class="article.status.toLowerCase()">
                {{ getStatusText(article.status) }}
              </span>
              <span class="article-date">{{ formatDate(article.createdAt) }}</span>
            </div>
          </div>
        </div>
      </div>
      
      <div class="recent-users">
        <h3>最近用户</h3>
        <div class="user-list">
          <div v-for="user in recentUsers" :key="user.id" class="user-item">
            <div class="user-avatar">{{ user.fullName?.charAt(0) || user.username.charAt(0) }}</div>
            <div class="user-info">
              <div class="user-name">{{ user.fullName || user.username }}</div>
              <div class="user-meta">
                <span class="user-role" :class="{ admin: user.isAdmin }">
                  {{ user.isAdmin ? '管理员' : '普通用户' }}
                </span>
                <span class="user-date">{{ formatDate(user.createdAt) }}</span>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </Container>
</template>

<script>
import { userAPI } from '../api/user.js'
import { articleAPI } from '../api/article.js'
import Container from './Container.vue'

export default {
  name: 'Dashboard',
  components: {
    Container
  },
  data() {
    return {
      stats: {
        totalUsers: 0,
        totalArticles: 0,
        publishedArticles: 0,
        draftArticles: 0
      },
      recentArticles: [],
      recentUsers: []
    }
  },
  mounted() {
    this.loadStats()
    this.loadRecentData()
  },
  methods: {
    async loadStats() {
      try {
        const [usersResponse, articlesResponse] = await Promise.all([
          userAPI.getUserStats(),
          articleAPI.getArticleStats()
        ])
        
        if (usersResponse.data.success) {
          this.stats.totalUsers = usersResponse.data.totalUsers
        }
        
        if (articlesResponse.data.success) {
          this.stats.totalArticles = articlesResponse.data.totalArticles
        }
        
        // 获取文章状态统计
        const articlesResponse2 = await articleAPI.getAllArticles()
        if (articlesResponse2.data.success) {
          const articles = articlesResponse2.data.data
          this.stats.publishedArticles = articles.filter(a => a.status === 'PUBLISHED').length
          this.stats.draftArticles = articles.filter(a => a.status === 'DRAFT').length
        }
      } catch (error) {
        console.error('加载统计数据失败:', error)
      }
    },
    
    async loadRecentData() {
      try {
        const [articlesResponse, usersResponse] = await Promise.all([
          articleAPI.getAllArticles(),
          userAPI.getAllUsers()
        ])
        
        if (articlesResponse.data.success) {
          this.recentArticles = articlesResponse.data.data
            .sort((a, b) => new Date(b.createdAt) - new Date(a.createdAt))
            .slice(0, 5)
        }
        
        if (usersResponse.data.success) {
          this.recentUsers = usersResponse.data.data
            .sort((a, b) => new Date(b.createdAt) - new Date(a.createdAt))
            .slice(0, 5)
        }
      } catch (error) {
        console.error('加载最近数据失败:', error)
      }
    },
    
    getStatusText(status) {
      const statusMap = {
        'DRAFT': '草稿',
        'PUBLISHED': '已发布',
        'ARCHIVED': '已归档'
      }
      return statusMap[status] || status
    },
    
    formatDate(dateString) {
      return new Date(dateString).toLocaleDateString('zh-CN')
    }
  }
}
</script>

<style scoped>
.dashboard {
  width: 100%;
  max-width: 100%;
  overflow: hidden;
}

/* 确保所有直接子元素不超出容器 */
.stats-grid,
.content-grid,
.recent-users,
.recent-articles {
  width: 100%;
  max-width: 100%;
  box-sizing: border-box;
  overflow: hidden;
}

.stats-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 1.5rem;
  margin-bottom: 2rem;
}

.stat-card {
  background: white;
  padding: 1.5rem;
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0,0,0,0.1);
  display: flex;
  align-items: center;
  gap: 1rem;
}

.stat-icon {
  font-size: 2.5rem;
  opacity: 0.8;
}

.stat-content {
  flex: 1;
}

.stat-number {
  font-size: 2rem;
  font-weight: 700;
  color: #333;
  margin-bottom: 0.25rem;
}

.stat-label {
  color: #666;
  font-size: 0.9rem;
}

.content-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 2rem;
}

.recent-articles, .recent-users {
  background: white;
  padding: 1.5rem;
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0,0,0,0.1);
}

.recent-articles h3, .recent-users h3 {
  margin: 0 0 1rem 0;
  color: #333;
  font-size: 1.2rem;
  font-weight: 600;
}

.article-list, .user-list {
  display: flex;
  flex-direction: column;
  gap: 1rem;
}

.article-item {
  padding: 1rem;
  border: 1px solid #e1e5e9;
  border-radius: 6px;
  transition: box-shadow 0.3s ease;
}

.article-item:hover {
  box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}

.article-title {
  font-weight: 500;
  color: #333;
  margin-bottom: 0.5rem;
}

.article-meta {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.status-badge {
  padding: 0.25rem 0.5rem;
  border-radius: 4px;
  font-size: 0.8rem;
  font-weight: 500;
}

.status-badge.draft {
  background: #fff3cd;
  color: #856404;
}

.status-badge.published {
  background: #d4edda;
  color: #155724;
}

.status-badge.archived {
  background: #f8d7da;
  color: #721c24;
}

.article-date {
  font-size: 0.8rem;
  color: #666;
}

.user-item {
  display: flex;
  align-items: center;
  gap: 1rem;
  padding: 1rem;
  border: 1px solid #e1e5e9;
  border-radius: 6px;
  transition: box-shadow 0.3s ease;
}

.user-item:hover {
  box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}

.user-avatar {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  background: #3498db;
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  font-weight: 600;
  font-size: 1.1rem;
}

.user-info {
  flex: 1;
}

.user-name {
  font-weight: 500;
  color: #333;
  margin-bottom: 0.25rem;
}

.user-meta {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.user-role {
  font-size: 0.8rem;
  color: #666;
}

.user-role.admin {
  color: #e74c3c;
  font-weight: 500;
}

.user-date {
  font-size: 0.8rem;
  color: #666;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .stats-grid {
    grid-template-columns: 1fr;
  }
  
  .content-grid {
    grid-template-columns: 1fr;
  }
  
  .stat-card {
    padding: 1rem;
  }
  
  .stat-icon {
    font-size: 2rem;
  }
  
  .stat-number {
    font-size: 1.5rem;
  }
}

/* 按钮样式已在全局样式中定义 */
</style>
