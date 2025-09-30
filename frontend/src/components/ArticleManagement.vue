<template>
  <Container type="page">
      <div class="header">
        <h2>文章管理</h2>
      <div class="header-actions">
        <button @click="showCreateForm = true" class="btn btn-primary">
          <i class="icon">+</i> 新建文章
        </button>
      </div>
    </div>
    
    <div class="filters">
      <select v-model="statusFilter" @change="loadArticles" class="filter-select">
        <option value="">全部状态</option>
        <option value="DRAFT">草稿</option>
        <option value="PUBLISHED">已发布</option>
        <option value="ARCHIVED">已归档</option>
      </select>
      
      <input 
        type="text" 
        v-model="searchKeyword" 
        @input="searchArticles" 
        placeholder="搜索文章标题或内容..."
        class="search-input"
      >
    </div>
    
    <div class="articles-table">
      <table>
        <thead>
          <tr>
            <th>ID</th>
            <th>标题</th>
            <th>作者</th>
            <th>状态</th>
            <th>创建时间</th>
            <th>操作</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="article in articles" :key="article.id">
            <td>{{ article.id }}</td>
            <td class="title-cell">
              <div class="title">{{ article.title }}</div>
              <div class="content-preview">{{ article.content.substring(0, 100) }}...</div>
            </td>
            <td>{{ getAuthorName(article.authorId) }}</td>
            <td>
              <span :class="['status-badge', article.status.toLowerCase()]">
                {{ getStatusText(article.status) }}
              </span>
            </td>
            <td>{{ formatDate(article.createdAt) }}</td>
            <td class="actions">
              <button @click="viewArticle(article)" class="btn btn-sm btn-info">查看</button>
              <button 
                v-if="canEdit(article)" 
                @click="editArticle(article)" 
                class="btn btn-sm btn-warning"
              >
                编辑
              </button>
              <button 
                v-if="article.status === 'DRAFT'" 
                @click="publishArticle(article.id)" 
                class="btn btn-sm btn-success"
              >
                发布
              </button>
              <button 
                v-if="article.status === 'PUBLISHED'" 
                @click="archiveArticle(article.id)" 
                class="btn btn-sm btn-secondary"
              >
                归档
              </button>
              <button 
                v-if="canDelete(article)" 
                @click="deleteArticle(article.id)" 
                class="btn btn-sm btn-danger"
              >
                删除
              </button>
            </td>
          </tr>
        </tbody>
      </table>
    </div>
    
    <!-- 文章编辑/创建模态框 -->
    <div v-if="showCreateForm || editingArticle" class="modal-overlay" @click="closeModal">
      <div class="modal-content" @click.stop>
        <h3>{{ editingArticle ? '编辑文章' : '新建文章' }}</h3>
        <form @submit.prevent="saveArticle" class="article-form">
          <div class="form-group">
            <label>标题</label>
            <input 
              type="text" 
              v-model="articleForm.title" 
              required 
              placeholder="请输入文章标题"
            >
          </div>
          
          <div class="form-group">
            <label>内容</label>
            <textarea 
              v-model="articleForm.content" 
              required 
              placeholder="请输入文章内容"
              rows="10"
            ></textarea>
          </div>
          
          <div class="form-group">
            <label>作者</label>
            <select v-model="articleForm.authorId" required>
              <option value="">请选择作者</option>
              <option v-for="user in users" :key="user.id" :value="user.id">
                {{ user.fullName || user.username }}
              </option>
            </select>
          </div>
          
          <div class="form-group">
            <label>状态</label>
            <select v-model="articleForm.status">
              <option value="DRAFT">草稿</option>
              <option value="PUBLISHED">已发布</option>
              <option value="ARCHIVED">已归档</option>
            </select>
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
    
    <!-- 文章查看模态框 -->
    <div v-if="viewingArticle" class="modal-overlay" @click="viewingArticle = null">
      <div class="modal-content article-view" @click.stop>
        <h3>{{ viewingArticle.title }}</h3>
        <div class="article-meta">
          <span>作者: {{ getAuthorName(viewingArticle.authorId) }}</span>
          <span>状态: {{ getStatusText(viewingArticle.status) }}</span>
          <span>创建时间: {{ formatDate(viewingArticle.createdAt) }}</span>
        </div>
        <div class="article-content">
          {{ viewingArticle.content }}
        </div>
        <div class="modal-actions">
          <button @click="viewingArticle = null" class="btn btn-secondary">关闭</button>
          <button 
            v-if="canEdit(viewingArticle)" 
            @click="editFromView" 
            class="btn btn-primary"
          >
            编辑
          </button>
        </div>
      </div>
    </div>
  </Container>
</template>

<script>
import { articleAPI } from '../api/article.js'
import { userAPI } from '../api/user.js'
import Container from './Container.vue'

export default {
  name: 'ArticleManagement',
  components: {
    Container
  },
  data() {
    return {
      articles: [],
      users: [],
      loading: false,
      statusFilter: '',
      searchKeyword: '',
      showCreateForm: false,
      editingArticle: null,
      viewingArticle: null,
      articleForm: {
        title: '',
        content: '',
        authorId: '',
        status: 'DRAFT'
      }
    }
  },
  computed: {
    currentUser() {
      return this.$store.state.user
    }
  },
  mounted() {
    this.loadArticles()
    this.loadUsers()
  },
  methods: {
    async loadArticles() {
      try {
        const response = await articleAPI.getAllArticles()
        if (response.data.success) {
          this.articles = response.data.data
        }
      } catch (error) {
        console.error('加载文章失败:', error)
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
    
    async searchArticles() {
      if (!this.searchKeyword.trim()) {
        this.loadArticles()
        return
      }
      
      try {
        const response = await articleAPI.searchArticles(this.searchKeyword)
        if (response.data.success) {
          this.articles = response.data.data
        }
      } catch (error) {
        console.error('搜索文章失败:', error)
      }
    },
    
    viewArticle(article) {
      this.viewingArticle = article
    },
    
    editArticle(article) {
      this.editingArticle = article
      this.articleForm = {
        title: article.title,
        content: article.content,
        authorId: article.authorId,
        status: article.status
      }
      this.showCreateForm = false
    },
    
    editFromView() {
      this.editingArticle = this.viewingArticle
      this.articleForm = {
        title: this.viewingArticle.title,
        content: this.viewingArticle.content,
        authorId: this.viewingArticle.authorId,
        status: this.viewingArticle.status
      }
      this.viewingArticle = null
      this.showCreateForm = false
    },
    
    async saveArticle() {
      this.loading = true
      
      try {
        if (this.editingArticle) {
          // 更新文章
          const response = await articleAPI.updateArticle(this.editingArticle.id, this.articleForm)
          if (response.data.success) {
            this.loadArticles()
            this.closeModal()
          }
        } else {
          // 创建文章
          const response = await articleAPI.createArticle(this.articleForm)
          if (response.data.success) {
            this.loadArticles()
            this.closeModal()
          }
        }
      } catch (error) {
        console.error('保存文章失败:', error)
      } finally {
        this.loading = false
      }
    },
    
    async publishArticle(id) {
      try {
        const response = await articleAPI.publishArticle(id)
        if (response.data.success) {
          this.loadArticles()
        }
      } catch (error) {
        console.error('发布文章失败:', error)
      }
    },
    
    async archiveArticle(id) {
      try {
        const response = await articleAPI.archiveArticle(id)
        if (response.data.success) {
          this.loadArticles()
        }
      } catch (error) {
        console.error('归档文章失败:', error)
      }
    },
    
    async deleteArticle(id) {
      if (!confirm('确定要删除这篇文章吗？')) return
      
      try {
        const response = await articleAPI.deleteArticle(id)
        if (response.data.success) {
          this.loadArticles()
        }
      } catch (error) {
        console.error('删除文章失败:', error)
      }
    },
    
    closeModal() {
      this.showCreateForm = false
      this.editingArticle = null
      this.articleForm = {
        title: '',
        content: '',
        authorId: '',
        status: 'DRAFT'
      }
    },
    
    getAuthorName(authorId) {
      const user = this.users.find(u => u.id === authorId)
      return user ? (user.fullName || user.username) : '未知'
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
      return new Date(dateString).toLocaleString('zh-CN')
    },
    
    canEdit(article) {
      return this.currentUser && (
        this.currentUser.isAdmin || 
        this.currentUser.id === article.authorId
      )
    },
    
    canDelete(article) {
      return this.currentUser && this.currentUser.isAdmin
    }
  }
}
</script>

<style scoped>
.article-management {
  width: 100%;
  max-width: 100%;
  overflow: hidden;
}

/* 确保所有直接子元素不超出容器 */
.header,
.filters,
.articles-table {
  width: 100%;
  max-width: 100%;
  box-sizing: border-box;
  overflow: hidden;
}

.header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 2rem;
  width: 100%;
  box-sizing: border-box;
  overflow: hidden;
  gap: 1rem;
}

.header h2 {
  color: #333;
  margin: 0;
  flex-shrink: 0;
}

.header-actions {
  display: flex;
  gap: 0.5rem;
  flex-shrink: 0;
}

.filters {
  display: flex;
  gap: 1rem;
  margin-bottom: 2rem;
}

.filter-select, .search-input {
  padding: 0.5rem;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 1rem;
}

.search-input {
  flex: 1;
  max-width: 300px;
}

.articles-table {
  background: white;
  border-radius: 8px;
  overflow: hidden;
  box-shadow: 0 2px 10px rgba(0,0,0,0.1);
}

.articles-table table {
  width: 100%;
  border-collapse: collapse;
}

.articles-table th,
.articles-table td {
  padding: 1rem;
  text-align: left;
  border-bottom: 1px solid #eee;
}

.articles-table th {
  background: #f8f9fa;
  font-weight: 600;
  color: #333;
}

.title-cell {
  max-width: 300px;
}

.title {
  font-weight: 500;
  margin-bottom: 0.25rem;
}

.content-preview {
  font-size: 0.9rem;
  color: #666;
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

.actions {
  display: flex;
  gap: 0.5rem;
  flex-wrap: wrap;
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
  border-radius: 8px;
  width: 100%;
  max-width: 600px;
  max-height: 80vh;
  overflow-y: auto;
  padding: 2rem;
}

.modal-content h3 {
  margin-bottom: 1.5rem;
  color: #333;
}

.article-form .form-group {
  margin-bottom: 1.5rem;
}

.article-form label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: 500;
  color: #333;
}

.article-form input,
.article-form select,
.article-form textarea {
  width: 100%;
  padding: 0.75rem;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 1rem;
}

.article-form textarea {
  resize: vertical;
  min-height: 200px;
}

.form-actions {
  display: flex;
  gap: 1rem;
  justify-content: flex-end;
  margin-top: 2rem;
}

.article-view {
  max-width: 800px;
}

.article-meta {
  display: flex;
  gap: 2rem;
  margin-bottom: 1.5rem;
  padding-bottom: 1rem;
  border-bottom: 1px solid #eee;
  font-size: 0.9rem;
  color: #666;
}

.article-content {
  line-height: 1.6;
  color: #333;
  white-space: pre-wrap;
  margin-bottom: 2rem;
}

.modal-actions {
  display: flex;
  gap: 1rem;
  justify-content: flex-end;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .header {
    flex-direction: column;
    align-items: stretch;
    gap: 1rem;
  }
  
  .header h2 {
    text-align: center;
  }
  
  .header-actions {
    justify-content: center;
  }
  
  .filters {
    flex-direction: column;
    gap: 0.5rem;
  }
  
  .filter-select,
  .search-input {
    width: 100%;
  }
}

@media (max-width: 480px) {
  .header-actions .btn {
    width: 100%;
    margin-left: 0;
  }
}
</style>
