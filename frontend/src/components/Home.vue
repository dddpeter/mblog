<template>
  <div class="home">
    <div class="hero">
      <h1>欢迎使用 Spring Boot + Vue 应用</h1>
      <p class="subtitle">这是一个前后端不分离的现代化 Web 应用</p>
    </div>
    
    <div class="features">
      <div class="feature-card">
        <h3>🚀 快速开发</h3>
        <p>使用 Vite 提供极速的开发体验</p>
      </div>
      <div class="feature-card">
        <h3>⚡ 高性能</h3>
        <p>Spring Boot 后端 + Vue 3 前端</p>
      </div>
      <div class="feature-card">
        <h3>🔧 易于部署</h3>
        <p>前后端打包在一起，部署简单</p>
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
    
    <div class="api-test">
      <h3>数据库 API 测试</h3>
      <div class="test-buttons">
        <button @click="testApi" :disabled="loading" class="test-btn">
          {{ loading ? '测试中...' : '测试基础 API' }}
        </button>
        <button @click="testUsers" :disabled="loading" class="test-btn">
          {{ loading ? '测试中...' : '测试用户 API' }}
        </button>
        <button @click="testArticles" :disabled="loading" class="test-btn">
          {{ loading ? '测试中...' : '测试文章 API' }}
        </button>
      </div>
      <div v-if="apiResponse" class="api-response">
        <h4>API 响应：</h4>
        <pre>{{ apiResponse }}</pre>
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
      apiResponse: null
    }
  },
  methods: {
        async testApi() {
          this.loading = true
          try {
            const response = await fetch('/api/')
            this.apiResponse = await response.text()
          } catch (error) {
            this.apiResponse = `错误: ${error.message}`
          } finally {
            this.loading = false
          }
        },

        async testUsers() {
          this.loading = true
          try {
            const response = await userAPI.getAllUsers()
            this.apiResponse = response.data
          } catch (error) {
            this.apiResponse = `错误: ${error.message}`
          } finally {
            this.loading = false
          }
        },

        async testArticles() {
          this.loading = true
          try {
            const response = await articleAPI.getAllArticles()
            this.apiResponse = response.data
          } catch (error) {
            this.apiResponse = `错误: ${error.message}`
          } finally {
            this.loading = false
          }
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
}

.hero {
  margin-bottom: 3rem;
}

.hero h1 {
  font-size: 2.5rem;
  color: #333;
  margin-bottom: 1rem;
}

.subtitle {
  font-size: 1.2rem;
  color: #666;
}

.features {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 2rem;
  margin-bottom: 3rem;
}

.feature-card {
  background: white;
  padding: 2rem;
  border-radius: 10px;
  box-shadow: 0 4px 6px rgba(0,0,0,0.1);
  transition: transform 0.3s ease;
}

.feature-card:hover {
  transform: translateY(-5px);
}

.feature-card h3 {
  font-size: 1.3rem;
  margin-bottom: 1rem;
  color: #333;
}

.feature-card p {
  color: #666;
  line-height: 1.6;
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
