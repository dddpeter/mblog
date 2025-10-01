<template>
  <Container type="page" background="white" padding="sm">
      <div class="header">
        <h2>文章管理</h2>
      <div class="header-actions">
        <button @click="showCreateForm = true" class="btn btn-primary">
          <i class="fas fa-plus"></i> 新建文章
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
            <td v-tooltip>{{ article.id }}</td>
            <td class="title-cell">
              <div class="title" v-tooltip>{{ article.title }}</div>
              <div class="content-preview" v-tooltip>{{ article.content.substring(0, 100) }}...</div>
            </td>
            <td v-tooltip>{{ getAuthorName(article.authorId) }}</td>
            <td>
              <span :class="['status-badge', article.status.toLowerCase()]">
                {{ getStatusText(article.status) }}
              </span>
            </td>
            <td v-tooltip>{{ formatDate(article.createdAt) }}</td>
            <td class="actions">
              <button @click="viewArticle(article)" class="btn btn-sm btn-info">
                <i class="fas fa-eye"></i> 查看
              </button>
              <button 
                v-if="canEdit(article)" 
                @click="editArticle(article)" 
                class="btn btn-sm btn-warning"
              >
                <i class="fas fa-edit"></i> 编辑
              </button>
              <button 
                v-if="article.status === 'DRAFT'" 
                @click="publishArticle(article.id)" 
                class="btn btn-sm btn-success"
              >
                <i class="fas fa-paper-plane"></i> 发布
              </button>
              <button 
                v-if="article.status === 'PUBLISHED'" 
                @click="archiveArticle(article.id)" 
                class="btn btn-sm btn-secondary"
              >
                <i class="fas fa-archive"></i> 归档
              </button>
              <button 
                v-if="canDelete(article)" 
                @click="deleteArticle(article.id)" 
                class="btn btn-sm btn-danger"
              >
                <i class="fas fa-trash-alt"></i> 删除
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
import { articleAPI } from '@api/article.js'
import { userAPI } from '@api/user.js'
import Container from '@components/Container.vue'
import tooltip from '@/directives/tooltip'

export default {
  name: 'ArticleManagement',
  components: {
    Container
  },
  directives: {
    tooltip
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

<style scoped lang="scss">
@use '@/styles/index-admin.scss' as *;

.article-management {
  width: 100%;
  max-width: 100%;
  overflow: hidden;
}

/* header 和 filters 样式已在 index-admin.scss 中定义 */

/* 确保表格不超出容器 */
.articles-table {
  width: 100%;
  max-width: 100%;
  box-sizing: border-box;
  overflow: hidden;
}

.articles-table {
  background: white;
  border-radius: var(--radius-md);
  overflow: hidden;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.08);
  border: 1px solid #dee2e6;
}

.articles-table table {
  width: 100%;
  border-collapse: collapse;
  table-layout: fixed;
}

.articles-table th,
.articles-table td {
  padding: 0.75rem;
  text-align: left;
  border: 1px solid #e9ecef;
  color: #212529;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.articles-table th {
  background: #f8f9fa;
  font-weight: 700;
  color: #212529;
  border-bottom: 2px solid #dee2e6;
}

/* 设置各列宽度 */
.articles-table th:nth-child(1) { width: 10%; }
.articles-table th:nth-child(2) { width: 30%; }
.articles-table th:nth-child(3) { width: 12%; }
.articles-table th:nth-child(4) { width: 10%; }
.articles-table th:nth-child(5) { width: 15%; }
.articles-table th:nth-child(6) { width: 23%; }

/* 按钮样式已在 index-admin.scss 中定义 */

.title-cell {
  overflow: visible !important;
  white-space: normal !important;
}

.title {
  font-weight: 600;
  margin-bottom: 0.3rem;
  color: #212529;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.content-preview {
  font-size: 0.8rem;
  color: #6c757d;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.status-badge {
  padding: 0.25rem 0.5rem;
  border-radius: 3px;
  font-size: 0.75rem;
  font-weight: 600;
}

.status-badge.draft {
  background: #e3f2fd;
  color: #1565c0;
}

.status-badge.published {
  background: #e8f5e9;
  color: #2e7d32;
}

.status-badge.archived {
  background: #fff3e0;
  color: #e65100;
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
  border-radius: var(--radius-lg);
  width: 100%;
  max-width: 600px;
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

.article-form .form-group {
  margin-bottom: 1.5rem;
}

.article-form label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: 600;
  color: #495057;
}

.article-form input,
.article-form select,
.article-form textarea {
  width: 100%;
  padding: 0.65rem;
  border: 1px solid #ced4da;
  border-radius: 4px;
  font-size: 0.95rem;
  background: white;
  color: #212529;
  transition: border-color 0.2s;
}

.article-form input:focus,
.article-form select:focus,
.article-form textarea:focus {
  outline: none;
  border-color: #0088cc;
  box-shadow: 0 0 0 2px rgba(0, 136, 204, 0.1);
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
  border-bottom: 1px solid #dee2e6;
  font-size: 0.85rem;
  color: #6c757d;
}

.article-content {
  line-height: 1.6;
  color: #212529;
  white-space: pre-wrap;
  margin-bottom: 2rem;
  font-size: 0.95rem;
}

.modal-actions {
  display: flex;
  gap: 1rem;
  justify-content: flex-end;
}

/* 响应式设计已在 index-admin.scss 中定义 */
</style>
