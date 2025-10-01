<template>
  <Container type="page" background="white" padding="sm">
      <div class="header">
        <h2>用户管理</h2>
      <div class="header-actions">
        <button @click="showCreateForm = true" class="btn btn-primary">
          <i class="fas fa-plus"></i> 新建用户
        </button>
        <button @click="refreshUsers" class="btn btn-secondary">
          <i class="fas fa-sync-alt"></i> 刷新
        </button>
      </div>
    </div>
    
    <div class="filters">
      <input 
        type="text" 
        v-model="searchKeyword" 
        @input="searchUsers" 
        placeholder="搜索用户姓名..."
        class="search-input"
      >
    </div>
    
    <div class="users-table">
      <table>
        <thead>
          <tr>
            <th>ID</th>
            <th>用户名</th>
            <th>邮箱</th>
            <th>姓名</th>
            <th>登录权限</th>
            <th>管理员</th>
            <th>创建时间</th>
            <th>操作</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="user in users" :key="user.id">
            <td v-tooltip>{{ user.id }}</td>
            <td v-tooltip>{{ user.username }}</td>
            <td v-tooltip>{{ user.email }}</td>
            <td v-tooltip>{{ user.fullName || '-' }}</td>
            <td>
              <span :class="['status-badge', user.canLogin ? 'enabled' : 'disabled']">
                {{ user.canLogin ? '允许' : '禁止' }}
              </span>
            </td>
            <td>
              <span :class="['status-badge', user.isAdmin ? 'admin' : 'user']">
                {{ user.isAdmin ? '是' : '否' }}
              </span>
            </td>
            <td v-tooltip>{{ formatDate(user.createdAt) }}</td>
            <td class="actions">
              <button @click="viewUser(user)" class="btn btn-sm btn-info">
                <i class="fas fa-eye"></i> 查看
              </button>
              <button @click="editUser(user)" class="btn btn-sm btn-warning">
                <i class="fas fa-edit"></i> 编辑
              </button>
              <button 
                v-if="user.canLogin" 
                @click="toggleLoginPermission(user)" 
                class="btn btn-sm btn-secondary"
              >
                <i :class="user.canLogin ? 'fas fa-ban' : 'fas fa-check'"></i>
                {{ user.canLogin ? '禁用登录' : '启用登录' }}
              </button>
              <button 
                v-if="currentUser && currentUser.isAdmin && currentUser.id !== user.id" 
                @click="toggleAdminPermission(user)" 
                class="btn btn-sm btn-primary"
              >
                <i :class="user.isAdmin ? 'fas fa-user-minus' : 'fas fa-user-shield'"></i>
                {{ user.isAdmin ? '取消管理员' : '设为管理员' }}
              </button>
              <button 
                v-if="canDeleteUser(user)" 
                @click="deleteUser(user.id)" 
                class="btn btn-sm btn-danger"
              >
                <i class="fas fa-trash-alt"></i> 删除
              </button>
            </td>
          </tr>
        </tbody>
      </table>
    </div>
    
    <!-- 用户查看模态框 -->
    <div v-if="viewingUser" class="modal-overlay" @click="viewingUser = null">
      <div class="modal-content user-view" @click.stop>
        <h3>用户详情</h3>
        <div class="user-details">
          <div class="detail-row">
            <label>ID:</label>
            <span>{{ viewingUser.id }}</span>
          </div>
          <div class="detail-row">
            <label>用户名:</label>
            <span>{{ viewingUser.username }}</span>
          </div>
          <div class="detail-row">
            <label>邮箱:</label>
            <span>{{ viewingUser.email }}</span>
          </div>
          <div class="detail-row">
            <label>姓名:</label>
            <span>{{ viewingUser.fullName || '-' }}</span>
          </div>
          <div class="detail-row">
            <label>登录权限:</label>
            <span :class="['status-badge', viewingUser.canLogin ? 'enabled' : 'disabled']">
              {{ viewingUser.canLogin ? '允许' : '禁止' }}
            </span>
          </div>
          <div class="detail-row">
            <label>管理员:</label>
            <span :class="['status-badge', viewingUser.isAdmin ? 'admin' : 'user']">
              {{ viewingUser.isAdmin ? '是' : '否' }}
            </span>
          </div>
          <div class="detail-row">
            <label>创建时间:</label>
            <span>{{ formatDate(viewingUser.createdAt) }}</span>
          </div>
          <div class="detail-row">
            <label>更新时间:</label>
            <span>{{ formatDate(viewingUser.updatedAt) }}</span>
          </div>
        </div>
        <div class="modal-actions">
          <button @click="viewingUser = null" class="btn btn-secondary">关闭</button>
          <button @click="editFromView" class="btn btn-primary">编辑用户</button>
        </div>
      </div>
    </div>

    <!-- 用户编辑/创建模态框 -->
    <div v-if="showCreateForm || editingUser" class="modal-overlay" @click="closeModal">
      <div class="modal-content" @click.stop>
        <h3>{{ editingUser ? '编辑用户' : '新建用户' }}</h3>
        <form @submit.prevent="saveUser" class="user-form">
          <div class="form-group">
            <label>用户名</label>
            <input 
              type="text" 
              v-model="userForm.username" 
              required 
              placeholder="请输入用户名"
            >
          </div>
          
          <div class="form-group">
            <label>邮箱</label>
            <input 
              type="email" 
              v-model="userForm.email" 
              required 
              placeholder="请输入邮箱"
            >
          </div>
          
          <div class="form-group">
            <label>姓名</label>
            <input 
              type="text" 
              v-model="userForm.fullName" 
              placeholder="请输入姓名"
            >
          </div>
          
          <div class="form-group">
            <label>密码</label>
            <input 
              type="password" 
              v-model="userForm.password" 
              :required="!editingUser"
              :placeholder="editingUser ? '留空则不修改密码' : '请输入密码'"
            >
            <small v-if="editingUser" class="form-help">留空则不修改密码</small>
          </div>
          
          <div class="form-group">
            <label class="checkbox-label">
              <input 
                type="checkbox" 
                v-model="userForm.canLogin"
              >
              允许登录后台
            </label>
          </div>
          
          <div class="form-group">
            <label class="checkbox-label">
              <input 
                type="checkbox" 
                v-model="userForm.isAdmin"
              >
              管理员权限
            </label>
          </div>
          
          <div class="form-actions">
            <button type="button" @click="closeModal" class="btn btn-secondary">取消</button>
            <button type="submit" :disabled="loading" class="btn btn-primary">
              {{ loading ? '保存中...' : '保存' }}
            </button>
          </div>
        </form>
      </div>
    </div>
  </Container>
</template>

<script>
import { userAPI } from '@api/user.js'
import Container from '@components/Container.vue'
import tooltip from '@/directives/tooltip'

export default {
  name: 'UserManagement',
  components: {
    Container
  },
  directives: {
    tooltip
  },
  data() {
    return {
      users: [],
      loading: false,
      searchKeyword: '',
      showCreateForm: false,
      editingUser: null,
      viewingUser: null,
      userForm: {
        username: '',
        email: '',
        fullName: '',
        password: '',
        canLogin: true,
        isAdmin: false
      }
    }
  },
  computed: {
    currentUser() {
      return this.$store.state.user
    }
  },
  mounted() {
    this.loadUsers()
  },
  methods: {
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
    
    async searchUsers() {
      if (!this.searchKeyword.trim()) {
        this.loadUsers()
        return
      }
      
      try {
        const response = await userAPI.searchUsers(this.searchKeyword)
        if (response.data.success) {
          this.users = response.data.data
        }
      } catch (error) {
        console.error('搜索用户失败:', error)
      }
    },
    
    async refreshUsers() {
      await this.loadUsers()
    },
    
    viewUser(user) {
      this.viewingUser = user
    },
    
    editFromView() {
      this.editingUser = this.viewingUser
      this.userForm = {
        username: this.viewingUser.username,
        email: this.viewingUser.email,
        fullName: this.viewingUser.fullName || '',
        password: '',
        canLogin: this.viewingUser.canLogin,
        isAdmin: this.viewingUser.isAdmin
      }
      this.viewingUser = null
      this.showCreateForm = false
    },
    
    async toggleLoginPermission(user) {
      if (!confirm(`确定要${user.canLogin ? '禁用' : '启用'}用户 ${user.username} 的登录权限吗？`)) {
        return
      }
      
      try {
        const updateData = {
          username: user.username,
          email: user.email,
          fullName: user.fullName,
          canLogin: !user.canLogin,
          isAdmin: user.isAdmin
        }
        
        const response = await userAPI.updateUser(user.id, updateData)
        if (response.data.success) {
          user.canLogin = !user.canLogin
          this.$message?.success(`用户登录权限已${user.canLogin ? '启用' : '禁用'}`)
        }
      } catch (error) {
        console.error('更新用户权限失败:', error)
        this.$message?.error('更新用户权限失败')
      }
    },
    
    async toggleAdminPermission(user) {
      if (!confirm(`确定要${user.isAdmin ? '取消' : '设置'}用户 ${user.username} 的管理员权限吗？`)) {
        return
      }
      
      try {
        const updateData = {
          username: user.username,
          email: user.email,
          fullName: user.fullName,
          canLogin: user.canLogin,
          isAdmin: !user.isAdmin
        }
        
        const response = await userAPI.updateUser(user.id, updateData)
        if (response.data.success) {
          user.isAdmin = !user.isAdmin
          this.$message?.success(`用户管理员权限已${user.isAdmin ? '设置' : '取消'}`)
        }
      } catch (error) {
        console.error('更新用户权限失败:', error)
        this.$message?.error('更新用户权限失败')
      }
    },
    
    editUser(user) {
      console.log('编辑用户:', user)
      this.editingUser = user
      this.userForm = {
        username: user.username,
        email: user.email,
        fullName: user.fullName || '',
        password: '',
        canLogin: user.canLogin,
        isAdmin: user.isAdmin
      }
      this.showCreateForm = false
      console.log('编辑表单数据:', this.userForm)
    },
    
    async saveUser() {
      this.loading = true
      
      try {
        const formData = { ...this.userForm }
        
        // 如果是编辑且没有输入密码，则不包含密码字段
        if (this.editingUser && !formData.password) {
          delete formData.password
        }
        
        if (this.editingUser) {
          // 更新用户
          console.log('更新用户:', this.editingUser.id, formData)
          const response = await userAPI.updateUser(this.editingUser.id, formData)
          if (response.data.success) {
            console.log('用户更新成功:', response.data)
            this.loadUsers()
            this.closeModal()
            alert('用户更新成功！')
          } else {
            alert('更新失败: ' + (response.data.error || '未知错误'))
          }
        } else {
          // 创建用户
          console.log('创建用户:', formData)
          const response = await userAPI.createUser(formData)
          if (response.data.success) {
            console.log('用户创建成功:', response.data)
            this.loadUsers()
            this.closeModal()
            alert('用户创建成功！')
          } else {
            alert('创建失败: ' + (response.data.error || '未知错误'))
          }
        }
      } catch (error) {
        console.error('保存用户失败:', error)
        alert('操作失败: ' + (error.response?.data?.error || error.message))
      } finally {
        this.loading = false
      }
    },
    
    async deleteUser(id) {
      if (!confirm('确定要删除这个用户吗？')) return
      
      try {
        const response = await userAPI.deleteUser(id)
        if (response.data.success) {
          this.loadUsers()
          alert('用户删除成功！')
        } else {
          alert('删除失败: ' + (response.data.error || '未知错误'))
        }
      } catch (error) {
        console.error('删除用户失败:', error)
        alert('删除失败: ' + (error.response?.data?.error || error.message))
      }
    },
    
    closeModal() {
      this.showCreateForm = false
      this.editingUser = null
      this.userForm = {
        username: '',
        email: '',
        fullName: '',
        password: '',
        canLogin: true,
        isAdmin: false
      }
    },
    
    formatDate(dateString) {
      return new Date(dateString).toLocaleString('zh-CN')
    },
    
    canDeleteUser(user) {
      return this.currentUser && 
             this.currentUser.isAdmin && 
             this.currentUser.id !== user.id
    }
  }
}
</script>

<style scoped lang="scss">
@use '@/styles/index-admin.scss' as *;

.user-management {
  width: 100%;
  max-width: 100%;
  overflow: hidden;
}

/* header 和 filters 样式已在 index-admin.scss 中定义 */

/* 确保表格不超出容器 */
.users-table {
  width: 100%;
  max-width: 100%;
  box-sizing: border-box;
  overflow: hidden;
}

.users-table {
  background: white;
  border-radius: var(--radius-md);
  overflow: hidden;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.08);
  border: 1px solid #dee2e6;
}

.users-table table {
  width: 100%;
  border-collapse: collapse;
  table-layout: fixed;
}

.users-table th,
.users-table td {
  padding: 0.75rem;
  text-align: left;
  border: 1px solid #e9ecef;
  color: #212529;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.users-table th {
  background: #f8f9fa;
  font-weight: 700;
  color: #212529;
  border-bottom: 2px solid #dee2e6;
}

/* 设置各列宽度 */
.users-table th:nth-child(1) { width: 10%; }
.users-table th:nth-child(2) { width: 12%; }
.users-table th:nth-child(3) { width: 18%; }
.users-table th:nth-child(4) { width: 12%; }
.users-table th:nth-child(5) { width: 10%; }
.users-table th:nth-child(6) { width: 8%; }
.users-table th:nth-child(7) { width: 15%; }
.users-table th:nth-child(8) { width: 15%; }

/* 按钮样式已在 index-admin.scss 中定义 */

/* 状态徽章 - 使用全局 badge 类 */
.status-badge {
  padding: 0.25rem 0.5rem;
  border-radius: 3px;
  font-size: 0.75rem;
  font-weight: 600;
}

.status-badge.enabled {
  background: #d4edda;
  color: #155724;
}

.status-badge.disabled {
  background: #f8d7da;
  color: #721c24;
}

.status-badge.admin {
  background: #d1ecf1;
  color: #0c5460;
}

.status-badge.user {
  background: #e2e3e5;
  color: #383d41;
}

.actions {
  display: flex;
  gap: 0.5rem;
  flex-wrap: wrap;
  justify-content: flex-start;
}

/* 按钮样式已在全局样式中定义 */

/* 按钮颜色样式已在全局样式中定义 */

/* 模态框样式 */
.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: rgba(0,0,0,0.5);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 1000;
  padding: 2rem;
}

.modal-content {
  background: white;
  border-radius: var(--radius-lg);
  width: 100%;
  max-width: 500px;
  max-height: 80vh;
  overflow-y: auto;
  padding: 2rem;
  box-shadow: var(--shadow-lg);
}

.modal-content h3 {
  margin-bottom: 1.5rem;
  color: #212529;
  font-weight: 700;
}

.user-form .form-group {
  margin-bottom: 1.5rem;
}

.user-form label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: 600;
  color: #495057;
}

.user-form input {
  width: 100%;
  padding: 0.65rem;
  border: 1px solid #ced4da;
  border-radius: 4px;
  font-size: 0.95rem;
  background: white;
  color: #212529;
  transition: border-color 0.2s;
}

.user-form input:focus {
  outline: none;
  border-color: #0088cc;
  box-shadow: 0 0 0 2px rgba(0, 136, 204, 0.1);
}

.checkbox-label {
  display: flex !important;
  align-items: center;
  gap: 0.5rem;
  cursor: pointer;
}

.checkbox-label input[type="checkbox"] {
  width: auto;
}

.form-help {
  display: block;
  margin-top: 0.25rem;
  font-size: 0.8rem;
  color: #666;
  font-style: italic;
  font-weight: 500;
}

.form-actions {
  display: flex;
  gap: 1rem;
  justify-content: flex-end;
  margin-top: 2rem;
}

/* 用户查看模态框样式 */
.user-view {
  max-width: 600px;
}

.user-details {
  margin-bottom: 2rem;
}

.detail-row {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 0.75rem 0;
  border-bottom: 1px solid #f0f0f0;
}

.detail-row:last-child {
  border-bottom: none;
}

.detail-row label {
  font-weight: 600;
  color: #495057;
  min-width: 100px;
}

.detail-row span {
  color: #212529;
  flex: 1;
  text-align: right;
  font-weight: 500;
}

.modal-actions {
  display: flex;
  gap: 1rem;
  justify-content: flex-end;
  margin-top: 2rem;
}

/* 响应式设计已在 index-admin.scss 中定义 */
</style>
