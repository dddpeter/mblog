<template>
  <div class="admin-layout">
    <aside class="sidebar">

      <nav class="sidebar-nav">
        <router-link to="/admin/dashboard" class="nav-item" active-class="active">
          <i class="fas fa-chart-bar"></i>
          仪表板
        </router-link>
        <router-link to="/admin/articles" class="nav-item" active-class="active">
          <i class="fas fa-edit"></i>
          文章管理
        </router-link>
        
        <router-link 
          v-if="currentUser && currentUser.isAdmin" 
          to="/admin/users" 
          class="nav-item" 
          active-class="active"
        >
          <i class="fas fa-users"></i>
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
          
          <!-- 用户头像 -->
          <div class="user-avatar">
            {{ currentUser?.fullName?.charAt(0) || currentUser?.username?.charAt(0) || 'U' }}
          </div>
          
          <!-- 退出登录按钮 -->
          <button @click="showLogoutConfirm = true" class="logout-btn">
            <i class="fas fa-sign-out-alt"></i>
            退出登录
          </button>
          
          <button @click="goHome" class="home-btn">
            <i class="fas fa-home"></i>
            返回首页
          </button>
        </div>
        
        <!-- 退出确认弹出框 -->
        <div v-if="showLogoutConfirm" class="modal-overlay" @click="showLogoutConfirm = false">
          <div class="modal-dialog" @click.stop>
            <div class="modal-header">
              <h3>确认退出</h3>
            </div>
            <div class="modal-body">
              <p>确定要退出登录吗？</p>
            </div>
            <div class="modal-footer">
              <button @click="showLogoutConfirm = false" class="btn-cancel">取消</button>
              <button @click="confirmLogout" class="btn-confirm">确认退出</button>
            </div>
          </div>
        </div>
      </header>
      
      <div class="content">
        <router-view />
      </div>
    </main>
  </div>
</template>

<script>
import { authAPI } from '@api/auth.js'

export default {
  name: 'AdminLayout',
  data() {
    return {
      showLogoutConfirm: false
    }
  },
  computed: {
    currentUser() {
      return this.$store.state.user
    }
  },
  methods: {
    async confirmLogout() {
      this.showLogoutConfirm = false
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
  background: #f8f9fa;
  min-height: 100vh;
}

.sidebar {
  width: 250px;
  background: linear-gradient(180deg, #2c3e50 0%, #34495e 100%);
  color: white;
  display: flex;
  flex-direction: column;
  box-shadow: 2px 0 10px rgba(0, 0, 0, 0.1);
}

.sidebar-header {
  padding: 1.2rem;
  border-bottom: 3px solid;
  border-image: var(--gradient-rainbow) 1;
}

.sidebar-header h3 {
  margin: 0;
  font-size: 1.3rem;
  font-weight: 700;
  color: white;
  text-align: center;
  filter: drop-shadow(0 0 10px rgba(92, 225, 255, 0.5));
}

.sidebar-nav {
  flex: 1;
  padding: 0.8rem 0;
}

.nav-item {
  display: flex;
  align-items: center;
  padding: 0.8rem 1.2rem;
  color: #bdc3c7;
  text-decoration: none;
  transition: all var(--transition-normal);
  border-left: 4px solid transparent;
  font-weight: 500;
  position: relative;
}

.nav-item:hover {
  background: #34495e;
  color: white;
  padding-left: 1.5rem;
}

.nav-item.active {
  background: linear-gradient(90deg, rgba(92, 225, 255, 0.3) 0%, rgba(160, 226, 95, 0.1) 100%);
  color: white;
  border-left-color: var(--color-primary-light);
  font-weight: 700;
}

.nav-item i {
  margin-right: 0.75rem;
  font-size: 1.1rem;
  width: 1.2rem;
  text-align: center;
  transition: all var(--transition-normal);
}

.nav-item.active i {
  color: var(--color-primary-light);
  filter: drop-shadow(0 0 8px rgba(92, 225, 255, 0.6));
}

.nav-item:hover i {
  color: var(--color-accent-yellow);
  transform: scale(1.2);
}


/* 用户头像 */
.user-avatar {
  width: 40px;
  height: 40px;
  border-radius: var(--radius-full);
  background: var(--gradient-cool);
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: 700;
  font-size: 1rem;
  color: var(--text-white);
  flex-shrink: 0;
  box-shadow: var(--shadow-glow-blue);
  transition: all var(--transition-normal);
}

.user-avatar:hover {
  transform: scale(1.1) rotate(5deg);
  box-shadow: var(--shadow-glow-rainbow);
}

/* 退出登录按钮 */
.logout-btn {
  padding: 0.5rem 1rem;
  background: #dc3545;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  transition: all 0.2s;
  display: flex;
  align-items: center;
  gap: 0.5rem;
  font-size: 0.85rem;
  font-weight: 600;
  flex-shrink: 0;
  white-space: nowrap;
}

.logout-btn:hover {
  background: #bb2d3b;
  transform: translateY(-1px);
  box-shadow: 0 2px 8px rgba(220, 53, 69, 0.3);
}

/* 按钮图标样式 */
.home-btn i,
.logout-btn i {
  font-size: 0.9rem;
}

/* 模态框样式 */
.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: rgba(0, 0, 0, 0.5);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 9999;
}

.modal-dialog {
  background: var(--bg-card);
  border-radius: var(--radius-lg);
  box-shadow: var(--shadow-lg);
  max-width: 400px;
  width: 90%;
  overflow: hidden;
  border: 1px solid var(--border-primary);
}

.modal-header {
  padding: 1.5rem 1.5rem 1rem;
  border-bottom: 2px solid;
  border-image: var(--gradient-primary) 1;
}

.modal-header h3 {
  margin: 0;
  font-size: 1.25rem;
  font-weight: 700;
  background: var(--gradient-rainbow);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.modal-body {
  padding: 1rem 1.5rem;
}

.modal-body p {
  margin: 0;
  color: var(--text-primary);
  line-height: 1.5;
  font-size: 1rem;
}

.modal-footer {
  padding: 1rem 1.5rem 1.5rem;
  display: flex;
  gap: 0.75rem;
  justify-content: flex-end;
}

.btn-cancel, .btn-confirm {
  padding: 0.6rem 1.2rem;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-size: 0.9rem;
  font-weight: 600;
  transition: all 0.2s;
}

.btn-cancel {
  background: #6c757d;
  color: white;
}

.btn-cancel:hover {
  background: #5c636a;
  transform: translateY(-1px);
}

.btn-confirm {
  background: #dc3545;
  color: white;
}

.btn-confirm:hover {
  background: #bb2d3b;
  transform: translateY(-1px);
  box-shadow: 0 2px 8px rgba(220, 53, 69, 0.3);
}


.main-content {
  flex: 1;
  display: flex;
  flex-direction: column;
  padding: 0;
  background: #4b4f53;
}

.main-header {
  background: white;
  padding: 1rem 1.5rem;
  border-bottom: 1px solid #5f5e5e;
  display: flex;
  justify-content: space-between;
  align-items: center;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  width: 100%;
  box-sizing: border-box;
  overflow: hidden;
}

.header-left h1 {
  margin: 0;
  color: #000;
  background-clip: text;
  font-size: 1.6rem;
  font-weight: 800;
}

.header-right {
  display: flex;
  align-items: center;
  gap: 5px;
  flex-shrink: 0;
  max-width: calc(100% - 200px); /* 为左侧标题留出空间 */
  overflow: hidden;
}

.welcome-text {
  color: #333;
  font-size: 0.9rem;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
  max-width: 150px;
  font-weight: 600;
}

.home-btn {
  padding: 0.5rem 1rem;
  background: #0d6efd;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  display: flex;
  align-items: center;
  gap: 0.5rem;
  transition: all 0.2s;
  flex-shrink: 0;
  white-space: nowrap;
  font-size: 0.85rem;
  font-weight: 600;
}

.home-btn:hover {
  background: #0b5ed7;
  transform: translateY(-1px);
  box-shadow: 0 2px 8px rgba(13, 110, 253, 0.3);
}

/* 按钮间距样式已在全局样式中定义 */

.content {
  flex: 1;
  overflow: hidden;
  width: 100%;
  box-sizing: border-box;
  padding: 0.2rem;
  background: #d7dadd;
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
