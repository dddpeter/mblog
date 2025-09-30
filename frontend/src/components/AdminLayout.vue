<template>
  <div class="admin-layout">
    <aside class="sidebar">
      <div class="sidebar-header">
        <h3>管理后台</h3>
      </div>
      
      <nav class="sidebar-nav">
        <router-link to="/admin/dashboard" class="nav-item" active-class="active">
          <i class="icon">📊</i>
          仪表板
        </router-link>
        <router-link to="/admin/articles" class="nav-item" active-class="active">
          <i class="icon">📝</i>
          文章管理
        </router-link>
        
        <router-link 
          v-if="currentUser && currentUser.isAdmin" 
          to="/admin/users" 
          class="nav-item" 
          active-class="active"
        >
          <i class="icon">👥</i>
          用户管理
        </router-link>
        

      </nav>
      
    </aside>
    
    <main class="main-content">
      <header class="main-header">
        <div class="header-left">
          <h1>{{ getPageTitle() }}</h1>
        </div>
        
        <div class="header-right">
          <span class="welcome-text">欢迎，{{ currentUser?.fullName || currentUser?.username }}</span>
          
          <!-- 用户头像 + hover名片 -->
          <div class="user-profile">
            <div class="user-avatar-trigger">
              {{ currentUser?.fullName?.charAt(0) || currentUser?.username?.charAt(0) || 'U' }}
            </div>
            
            <!-- 用户名片 -->
            <div class="user-card">
              <div class="card-header">
                <div class="card-avatar">{{ currentUser?.fullName?.charAt(0) || currentUser?.username?.charAt(0) || 'U' }}</div>
                <div class="card-info">
                  <div class="card-name">{{ currentUser?.fullName || currentUser?.username }}</div>
                  <div class="card-role">{{ currentUser?.isAdmin ? '管理员' : '普通用户' }}</div>
                </div>
              </div>
              
              <div class="card-actions">
                <button @click="logout" class="logout-action">
                  <i class="icon">🚪</i>
                  退出登录
                </button>
              </div>
            </div>
          </div>
          
          <button @click="goHome" class="home-btn">
            <i class="icon">🏠</i>
            返回首页
          </button>
        </div>
      </header>
      
      <div class="content">
        <router-view />
      </div>
    </main>
  </div>
</template>

<script>
import { authAPI } from '../api/auth.js'

export default {
  name: 'AdminLayout',
  computed: {
    currentUser() {
      return this.$store.state.user
    }
  },
  methods: {
    async logout() {
      try {
            await authAPI.logout()
        // 清除本地存储的token
        localStorage.removeItem('jwt_token')
        this.$store.commit('clearUser')
        this.$store.commit('setInitialized', false)
        this.$router.push('/login')
      } catch (error) {
        console.error('退出登录失败:', error)
        // 即使请求失败，也清除本地状态
        localStorage.removeItem('jwt_token')
        this.$store.commit('clearUser')
        this.$store.commit('setInitialized', false)
        this.$router.push('/login')
      }
    },
    
    goHome() {
      this.$router.push('/')
    },
    
    getPageTitle() {
      const route = this.$route.name
      const titles = {
        'ArticleManagement': '文章管理',
        'UserManagement': '用户管理',
        'Dashboard': '仪表板'
      }
      return titles[route] || '管理后台'
    }
  }
}
</script>

<style scoped>
.admin-layout {
  display: flex;
  width: 100%;
  background: #f5f5f5;
}

.sidebar {
  width: 250px;
  background: #2c3e50;
  color: white;
  display: flex;
  flex-direction: column;
}

.sidebar-header {
  padding: 1.5rem;
  border-bottom: 1px solid #34495e;
}

.sidebar-header h3 {
  margin: 0;
  font-size: 1.2rem;
  font-weight: 600;
}

.sidebar-nav {
  flex: 1;
  padding: 1rem 0;
}

.nav-item {
  display: flex;
  align-items: center;
  padding: 0.75rem 1.5rem;
  color: #bdc3c7;
  text-decoration: none;
  transition: all 0.3s ease;
  border-left: 3px solid transparent;
}

.nav-item:hover {
  background: #34495e;
  color: white;
}

.nav-item.active {
  background: #3498db;
  color: white;
  border-left-color: #2980b9;
}

.nav-item .icon {
  margin-right: 0.75rem;
  font-size: 1.1rem;
}


/* 用户头像 + hover名片 */
.user-profile {
  position: relative;
  margin-left: 1rem;
  flex-shrink: 0;
}

.user-avatar-trigger {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  background: #3498db;
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: 600;
  font-size: 1rem;
  color: white;
  cursor: pointer;
  transition: all 0.3s ease;
  border: 2px solid transparent;
}

.user-avatar-trigger:hover {
  background: #2980b9;
  border-color: #2980b9;
  transform: scale(1.05);
}

/* 用户名片 */
.user-card {
  position: absolute;
  top: 100%;
  right: 0;
  margin-top: 8px;
  background: white;
  border-radius: 8px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
  min-width: 280px;
  opacity: 0;
  visibility: hidden;
  transform: translateY(-10px);
  transition: all 0.3s ease;
  z-index: 1000;
  border: 1px solid #e1e5e9;
}

.user-profile:hover .user-card {
  opacity: 1;
  visibility: visible;
  transform: translateY(0);
}

.card-header {
  display: flex;
  align-items: center;
  padding: 1rem;
  border-bottom: 1px solid #f1f3f4;
}

.card-avatar {
  width: 48px;
  height: 48px;
  border-radius: 50%;
  background: #3498db;
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: 600;
  font-size: 1.2rem;
  color: white;
  margin-right: 0.75rem;
}

.card-info {
  flex: 1;
}

.card-name {
  font-weight: 600;
  font-size: 1rem;
  color: #333;
  margin-bottom: 0.25rem;
}

.card-role {
  font-size: 0.85rem;
  color: #666;
  padding: 0.25rem 0.5rem;
  background: #f8f9fa;
  border-radius: 12px;
  display: inline-block;
}

.card-actions {
  padding: 0.75rem 1rem;
}

.logout-action {
  width: 100%;
  padding: 0.5rem 0.75rem;
  background: #e74c3c;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 0.4rem;
  transition: background 0.3s ease;
  font-size: 0.85rem;
  font-weight: 500;
}

.logout-action:hover {
  background: #c0392b;
}

/* 名片箭头 */
.user-card::before {
  content: '';
  position: absolute;
  top: -6px;
  right: 20px;
  width: 12px;
  height: 12px;
  background: white;
  border: 1px solid #e1e5e9;
  border-bottom: none;
  border-right: none;
  transform: rotate(45deg);
}

.main-content {
  flex: 1;
  display: flex;
  flex-direction: column;
  padding: 15px;
  border: 1px solid #222;
}

.main-header {
  background: white;
  padding: 1rem 2rem;
  border-bottom: 1px solid #e1e5e9;
  display: flex;
  justify-content: space-between;
  align-items: center;
  box-shadow: 0 2px 4px rgba(0,0,0,0.1);
  width: 100%;
  box-sizing: border-box;
  overflow: hidden;
}

.header-left h1 {
  margin: 0;
  color: #333;
  font-size: 1.5rem;
  font-weight: 600;
}

.header-right {
  display: flex;
  align-items: center;
  gap: 1rem;
  flex-shrink: 0;
  max-width: calc(100% - 200px); /* 为左侧标题留出空间 */
  overflow: hidden;
}

.welcome-text {
  color: #666;
  font-size: 0.9rem;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
  max-width: 150px;
}

.home-btn {
  padding: 0.5rem 1rem;
  background: #3498db;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  display: flex;
  align-items: center;
  gap: 0.5rem;
  transition: background 0.3s ease;
  flex-shrink: 0;
  white-space: nowrap;
}

.home-btn:hover {
  background: #2980b9;
}

/* 按钮间距样式已在全局样式中定义 */

.content {
  flex: 1;
  overflow: hidden; /* 防止出现滚动条 */
  width: 100%;
  box-sizing: border-box;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .admin-layout {
    flex-direction: column;
  }
  
  .sidebar {
    width: 100%;
    height: auto;
  }
  
  .sidebar-nav {
    display: flex;
    overflow-x: auto;
  }
  
  .nav-item {
    white-space: nowrap;
    min-width: 120px;
  }
  
  .main-header {
    padding: 0.75rem 1rem;
  }
  
  .header-left h1 {
    font-size: 1.2rem;
  }
  
  .header-right {
    gap: 0.5rem;
    max-width: calc(100% - 150px);
  }
  
  .welcome-text {
    display: none;
  }
  
  .home-btn {
    padding: 0.4rem 0.8rem;
    font-size: 0.85rem;
  }
  
  .user-avatar-trigger {
    width: 36px;
    height: 36px;
    font-size: 0.9rem;
  }
  
  .user-card {
    min-width: 260px;
    right: -10px;
  }
  
  .card-header {
    padding: 0.75rem;
  }
  
  .card-avatar {
    width: 40px;
    height: 40px;
    font-size: 1rem;
  }
  
  .card-name {
    font-size: 0.9rem;
  }
  
  .card-role {
    font-size: 0.8rem;
  }
  
  .logout-action {
    padding: 0.4rem 0.6rem;
    font-size: 0.8rem;
  }
}
</style>
