<template>
  <div class="article-detail">
    <div v-if="loading" class="loading">
      <div class="loading-spinner"></div>
      <p>加载中...</p>
    </div>
    
    <div v-else-if="error" class="error">
      <h2>文章加载失败</h2>
      <p>{{ error }}</p>
      <button @click="$router.go(-1)" class="back-btn">返回</button>
    </div>
    
    <div v-else-if="article" class="article-layout">
      <!-- 主要内容区域 -->
      <div class="main-content">
        <!-- 文章头部 -->
        <div class="article-header">
          <div class="breadcrumb">
            <router-link to="/" class="breadcrumb-link">首页</router-link>
            <span class="breadcrumb-separator">></span>
            <span class="breadcrumb-current">文章详情</span>
          </div>
          
          <h1 class="article-title">{{ article.title }}</h1>
          
          <div class="article-meta">
            <div class="meta-item">
              <span class="meta-label">作者：</span>
              <span class="meta-value">{{ getAuthorName(article.authorId) }}</span>
            </div>
            <div class="meta-item">
              <span class="meta-label">发布时间：</span>
              <span class="meta-value">{{ formatDate(article.createdAt) }}</span>
            </div>
            <div class="meta-item">
              <span class="meta-label">状态：</span>
              <span class="meta-status" :class="article.status.toLowerCase()">
                {{ getStatusText(article.status) }}
              </span>
            </div>
          </div>
          
          <div class="article-actions">
            <button @click="$router.go(-1)" class="action-btn secondary">
              <i class="fas fa-arrow-left"></i>
              返回
            </button>
            <button @click="shareArticle" class="action-btn primary">
              <i class="fas fa-share-alt"></i>
              分享
            </button>
          </div>
        </div>
        
        <!-- 文章正文 -->
        <div class="article-body">
          <div class="content" v-html="formattedContent"></div>
        </div>
        
        <!-- 文章底部标签 -->
        <div class="article-footer">
          <div class="tags">
            <span class="tag">Java</span>
            <span class="tag">前端开发</span>
            <span class="tag">全栈开发</span>
          </div>
        </div>
        
        <!-- 移动端相关文章 -->
        <div class="related-articles mobile-only">
          <h3>相关文章</h3>
          <div v-if="relatedArticles.length > 0" class="related-list">
            <div 
              v-for="related in relatedArticles" 
              :key="related.id"
              class="related-item"
              @click.stop="viewArticle(related.id)"
            >
              <h4>{{ related.title }}</h4>
              <p>{{ related.content.substring(0, 80) }}{{ related.content.length > 80 ? '...' : '' }}</p>
            </div>
          </div>
          <p v-else class="no-related">暂无相关文章</p>
        </div>
      </div>
      
      <!-- 右侧浮动相关文章 -->
      <div class="sidebar-content desktop-only">
        <div class="related-articles">
          <h3>相关文章</h3>
          <div v-if="relatedArticles.length > 0" class="related-list scrollable">
            <div 
              v-for="related in relatedArticles" 
              :key="related.id"
              class="related-item"
              @click.stop="viewArticle(related.id)"
            >
              <h4>{{ related.title }}</h4>
              <p>{{ related.content.substring(0, 40) }}{{ related.content.length > 40 ? '...' : '' }}</p>
            </div>
          </div>
          <p v-else class="no-related">暂无相关文章</p>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
import { articleAPI } from '@api/article.js'
import { userAPI } from '@api/user.js'
import hljs from 'highlight.js'
import 'highlight.js/styles/vs2015.css'

export default {
  name: 'ArticleDetail',
  data() {
    return {
      article: null,
      users: [],
      loading: true,
      error: null,
      relatedArticles: []
    }
  },
  computed: {
    formattedContent() {
      if (!this.article) return ''
      
      // 简单的Markdown到HTML转换
      let content = this.article.content
      
      // 处理标题
      content = content.replace(/^### (.*$)/gim, '<h3>$1</h3>')
      content = content.replace(/^## (.*$)/gim, '<h2>$1</h2>')
      content = content.replace(/^# (.*$)/gim, '<h1>$1</h1>')
      
      // 处理代码块
      content = content.replace(/```(\w+)?\n([\s\S]*?)```/g, '<pre><code class="language-$1">$2</code></pre>')
      content = content.replace(/`([^`]+)`/g, '<code>$1</code>')
      
      // 处理粗体和斜体
      content = content.replace(/\*\*(.*?)\*\*/g, '<strong>$1</strong>')
      content = content.replace(/\*(.*?)\*/g, '<em>$1</em>')
      
      // 处理列表
      content = content.replace(/^- (.*$)/gim, '<li>$1</li>')
      content = content.replace(/(<li>.*<\/li>)/s, '<ul>$1</ul>')
      
      // 处理段落
      content = content.replace(/\n\n/g, '</p><p>')
      content = '<p>' + content + '</p>'
      
      return content
    }
  },
  async mounted() {
    await this.loadArticle()
    await this.loadUsers()
    await this.loadRelatedArticles()
    this.highlightCode()
  },
  updated() {
    this.highlightCode()
  },
  watch: {
    // 监听路由参数变化，当文章ID改变时重新加载数据
    '$route.params.id': {
      async handler(newId, oldId) {
        console.log('路由参数变化:', { newId, oldId })
        if (newId !== oldId) {
          await this.loadArticle()
          await this.loadRelatedArticles()
        }
      },
      immediate: false
    }
  },
  methods: {
    async loadArticle() {
      this.loading = true
      this.error = null
      
      try {
        const articleId = this.$route.params.id
        const response = await articleAPI.getArticleById(articleId)
        
        if (response.data.success) {
          this.article = response.data.data
        } else {
          this.error = response.data.error || '文章不存在'
        }
      } catch (error) {
        console.error('加载文章失败:', error)
        this.error = '加载文章失败，请稍后重试'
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
    
    async loadRelatedArticles() {
      try {
        const response = await articleAPI.getAllArticles()
        if (response.data.success) {
          // 获取除当前文章外的其他已发布文章作为相关文章
          this.relatedArticles = response.data.data
            .filter(article => 
              article.id !== this.article?.id && 
              article.status === 'PUBLISHED'
            )
            .slice(0, 3) // 只显示3篇相关文章
        }
      } catch (error) {
        console.error('加载相关文章失败:', error)
      }
    },
    
    getAuthorName(authorId) {
      const user = this.users.find(u => u.id === authorId)
      return user ? (user.fullName || user.username) : '未知作者'
    },
    
    formatDate(dateString) {
      return new Date(dateString).toLocaleDateString('zh-CN', {
        year: 'numeric',
        month: 'long',
        day: 'numeric',
        hour: '2-digit',
        minute: '2-digit'
      })
    },
    
    getStatusText(status) {
      const statusMap = {
        'PUBLISHED': '已发布',
        'DRAFT': '草稿',
        'ARCHIVED': '已归档'
      }
      return statusMap[status] || status
    },
    
    shareArticle() {
      if (navigator.share) {
        navigator.share({
          title: this.article.title,
          text: this.article.content.substring(0, 100),
          url: window.location.href
        })
      } else {
        // 复制链接到剪贴板
        navigator.clipboard.writeText(window.location.href).then(() => {
          alert('文章链接已复制到剪贴板')
        })
      }
    },
    
    viewArticle(articleId) {
      console.log('点击相关文章，文章ID:', articleId)
      
      // 确保articleId是有效的
      if (!articleId) {
        console.error('文章ID无效:', articleId)
        return
      }
      
      // 使用简单的路径跳转
      this.$router.push(`/article/${articleId}`)
    },
    
    highlightCode() {
      this.$nextTick(() => {
        document.querySelectorAll('pre code').forEach((block) => {
          hljs.highlightElement(block)
        })
      })
    }
  }
}
</script>

<style scoped>
.article-detail {
  min-height: calc(100vh - 64px);
}

.article-layout {
  display: flex;
  max-width: 1200px;
  margin: 0 auto;
  padding: 1.5rem 1rem;
  gap: 1.5rem;
  align-items: flex-start;
}

.main-content {
  flex: 1;
  max-width: 800px;
  background: #3c3c3c;
  border-radius: 10px;
  box-shadow: 0 4px 15px rgba(0,0,0,0.3);
  border: 1px solid #5a5a5a;
  padding: 1.5rem;
}

.sidebar-content {
  width: 380px;
  position: sticky;
  top: 2rem;
}

.desktop-only {
  display: block;
}

.mobile-only {
  display: none;
}

.loading {
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 4rem;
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

.error {
  text-align: center;
  padding: 4rem 2rem;
  color: #666;
}

.error h2 {
  color: #e74c3c;
  margin-bottom: 1rem;
}

.back-btn {
  background: #667eea;
  color: white;
  border: none;
  padding: 0.8rem 1.5rem;
  border-radius: 5px;
  cursor: pointer;
  margin-top: 1rem;
}

.article-header {
  border-bottom: 1px solid #5a5a5a;
  padding-bottom: 1.5rem;
  margin-bottom: 1.5rem;
}

.breadcrumb {
  margin-bottom: 1rem;
  font-size: 0.9rem;
  color: #7cb3ff;
}

.breadcrumb-link {
  color: #4fc1ff;
  text-decoration: none;
}

.breadcrumb-link:hover {
  text-decoration: underline;
}

.breadcrumb-separator {
  margin: 0 0.5rem;
}

.breadcrumb-current {
  color: #e8e8e8;
  font-weight: 500;
}

.article-title {
  font-size: 2.5rem;
  font-weight: 700;
  background: var(--gradient-rainbow);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  margin-bottom: var(--spacing-lg);
  line-height: 1.3;
  filter: drop-shadow(0 2px 10px rgba(92, 225, 255, 0.4));
  animation: titleShine 4s ease-in-out infinite;
}

@keyframes titleShine {
  0%, 100% { filter: drop-shadow(0 2px 10px rgba(92, 225, 255, 0.4)); }
  50% { filter: drop-shadow(0 4px 20px rgba(255, 235, 59, 0.5)); }
}

.article-meta {
  display: flex;
  gap: 2rem;
  margin-bottom: 2rem;
  flex-wrap: wrap;
}

.meta-item {
  display: flex;
  align-items: center;
  gap: 0.5rem;
}

.meta-label {
  color: var(--color-secondary);
  font-weight: 600;
}

.meta-value {
  color: var(--text-primary);
  font-weight: 700;
  background: var(--gradient-primary);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.meta-status {
  padding: 0.3rem 0.8rem;
  border-radius: 15px;
  font-size: 0.8rem;
  font-weight: 500;
}

.meta-status.published {
  background: #88c057;
  color: #ffffff;
}

.meta-status.draft {
  background: #fff3cd;
  color: #856404;
}

.meta-status.archived {
  background: #f8d7da;
  color: #721c24;
}

.article-actions {
  display: flex;
  gap: 1rem;
  flex-wrap: wrap;
}

.action-btn {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  padding: 0.8rem 1.5rem;
  border: none;
  border-radius: 5px;
  font-size: 0.9rem;
  cursor: pointer;
  transition: all 0.3s ease;
}

.action-btn.secondary {
  background: #6c757d;
  color: white;
}

.action-btn.secondary:hover {
  background: #5a6268;
}

.action-btn.primary {
  background: linear-gradient(135deg, #0098ff 0%, #4fc1ff 100%);
  color: #ffffff;
  font-weight: 600;
}

.action-btn.primary:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(0, 122, 204, 0.6);
}

.article-body {
  margin-bottom: 3rem;
}

.content {
  line-height: 1.8;
  color: #e8e8e8;
  font-size: 1.1rem;
}

.content :deep(h1) {
  font-size: 2rem;
  margin: 2rem 0 1rem 0;
  background: var(--gradient-rainbow);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  border-bottom: 3px solid;
  border-image: var(--gradient-rainbow) 1;
  padding-bottom: var(--spacing-sm);
  position: relative;
  filter: drop-shadow(0 0 10px rgba(92, 225, 255, 0.3));
}

.content :deep(h1)::before {
  content: '🌟 ';
  -webkit-text-fill-color: var(--color-accent-yellow);
  filter: drop-shadow(0 0 10px rgba(255, 235, 59, 0.6));
}

.content :deep(h2) {
  font-size: 1.6rem;
  margin: 1.5rem 0 1rem 0;
  background: var(--gradient-secondary);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  position: relative;
  padding-left: 1rem;
  font-weight: 700;
}

.content :deep(h2)::before {
  content: '';
  position: absolute;
  left: 0;
  top: 0;
  bottom: 0;
  width: 5px;
  background: var(--gradient-warm);
  border-radius: var(--radius-sm);
  box-shadow: var(--shadow-glow-green);
}

.content :deep(h3) {
  font-size: 1.3rem;
  margin: 1.2rem 0 0.8rem 0;
  color: var(--color-accent-orange);
  font-weight: 700;
}

.content :deep(h3)::before {
  content: '⚡ ';
  color: var(--color-accent-yellow);
  margin-right: 0.3rem;
  filter: drop-shadow(0 0 8px rgba(255, 235, 59, 0.6));
}

.content :deep(p) {
  margin-bottom: 1rem;
}

.content :deep(code) {
  background: linear-gradient(135deg, #2d1f3f 0%, #1e1e1e 100%);
  padding: 0.25rem 0.5rem;
  border-radius: 4px;
  font-family: 'Courier New', monospace;
  color: #ff6b9d;
  border: 1px solid rgba(255, 107, 157, 0.2);
  font-weight: 500;
}

.content :deep(pre) {
  background: linear-gradient(135deg, #1a1a2e 0%, #16213e 100%);
  padding: 1.2rem;
  border-radius: 8px;
  border-left: 4px solid;
  border-image: linear-gradient(180deg, #4fc1ff 0%, #88c057 100%) 1;
  overflow-x: auto;
  margin: 1.5rem 0;
  box-shadow: 0 4px 15px rgba(0, 152, 255, 0.2);
  position: relative;
}

.content :deep(pre)::before {
  content: '💻 Code';
  position: absolute;
  top: 0.5rem;
  right: 1rem;
  font-size: 0.75rem;
  color: #88c057;
  font-family: 'Segoe UI', sans-serif;
  opacity: 0.7;
}

.content :deep(pre code) {
  background: none;
  padding: 0;
  display: block;
  font-family: 'Consolas', 'Monaco', 'Courier New', monospace;
  font-size: 0.95rem;
  line-height: 1.5;
}

.content :deep(ul) {
  margin: 1rem 0;
  padding-left: 2rem;
}

.content :deep(li) {
  margin-bottom: 0.7rem;
  position: relative;
  color: #e8e8e8;
}

.content :deep(li)::marker {
  color: var(--color-accent-orange);
  font-size: 1.3em;
}

.content :deep(strong) {
  font-weight: 700;
  background: var(--gradient-warm);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  filter: drop-shadow(0 0 8px rgba(255, 235, 59, 0.4));
}

.content :deep(em) {
  font-style: italic;
  color: #a8dadc;
  font-weight: 500;
}

.content :deep(a) {
  color: var(--color-primary-light);
  text-decoration: none;
  border-bottom: 2px solid rgba(92, 225, 255, 0.4);
  transition: all var(--transition-normal);
  font-weight: 600;
}

.content :deep(a):hover {
  background: var(--gradient-secondary);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  border-bottom-color: var(--color-secondary);
  filter: drop-shadow(0 0 12px rgba(160, 226, 95, 0.6));
}

.content :deep(blockquote) {
  margin: 1.5rem 0;
  padding: 1rem 1.5rem;
  border-left: 4px solid #88c057;
  background: linear-gradient(135deg, rgba(136, 192, 87, 0.1) 0%, rgba(79, 193, 255, 0.05) 100%);
  border-radius: 0 8px 8px 0;
  font-style: italic;
  color: #d0d0d0;
}

.content :deep(blockquote)::before {
  content: '"';
  font-size: 3rem;
  color: #88c057;
  opacity: 0.3;
  position: absolute;
  margin-left: -1rem;
  margin-top: -1rem;
}

.article-footer {
  border-top: 1px solid #5a5a5a;
  padding-top: 1.5rem;
}

.tags {
  margin-bottom: 1rem;
}

.tag {
  display: inline-block;
  background: linear-gradient(135deg, rgba(92, 225, 255, 0.2) 0%, rgba(160, 226, 95, 0.2) 100%);
  color: var(--color-primary-light);
  padding: 0.4rem 1rem;
  border-radius: var(--radius-xl);
  font-size: 0.85rem;
  margin-right: var(--spacing-sm);
  margin-bottom: var(--spacing-sm);
  border: 1px solid rgba(92, 225, 255, 0.4);
  font-weight: 600;
  transition: all var(--transition-normal);
  position: relative;
  overflow: hidden;
}

.tag::before {
  content: '';
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
  transition: left var(--transition-slow);
}

.tag:hover::before {
  left: 100%;
}

.tag:hover {
  background: var(--gradient-rainbow);
  color: var(--text-white);
  border-color: var(--color-accent-yellow);
  transform: translateY(-2px) scale(1.05);
  box-shadow: var(--shadow-glow-rainbow);
}

.related-articles {
  background: #2b2d30;
  border-radius: 10px;
  box-shadow: 0 4px 15px rgba(0,0,0,0.3);
  border: 1px solid #5a5a5a;
  padding: 1.2rem;
}

.related-articles h3 {
  font-size: 1.3rem;
  background: linear-gradient(135deg, #4fc1ff 0%, #88c057 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  margin-bottom: 1rem;
  text-align: center;
  border-bottom: 2px solid;
  border-image: linear-gradient(90deg, #4fc1ff 0%, #88c057 100%) 1;
  padding-bottom: 0.5rem;
  font-weight: 700;
}

.related-list {
  display: flex;
  flex-direction: column;
  gap: 0.8rem;
}

.related-list.scrollable {
  max-height: 500px;
  overflow-y: auto;
  padding-right: 0.5rem;
}

.related-list.scrollable::-webkit-scrollbar {
  width: 6px;
}

.related-list.scrollable::-webkit-scrollbar-track {
  background: #f1f1f1;
  border-radius: 3px;
}

.related-list.scrollable::-webkit-scrollbar-thumb {
  background: #c1c1c1;
  border-radius: 3px;
}

.related-list.scrollable::-webkit-scrollbar-thumb:hover {
  background: #a8a8a8;
}

.related-item {
  background: linear-gradient(135deg, #3c3c3c 0%, #2b2d30 100%);
  padding: 1rem;
  border-radius: 10px;
  cursor: pointer;
  transition: all 0.3s ease;
  border: 1px solid #5a5a5a;
  flex-shrink: 0;
  position: relative;
  overflow: hidden;
}

.related-item::before {
  content: '';
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(90deg, transparent, rgba(79, 193, 255, 0.1), transparent);
  transition: left 0.5s ease;
}

.related-item:hover::before {
  left: 100%;
}

.related-item:hover {
  background: linear-gradient(135deg, #4a4a4a 0%, #3c3c3c 100%);
  transform: translateY(-3px);
  box-shadow: 0 8px 20px rgba(79, 193, 255, 0.3);
  border-color: #4fc1ff;
}

.related-item h4 {
  font-size: 0.95rem;
  color: #ffffff;
  margin-bottom: 0.5rem;
  line-height: 1.4;
  font-weight: 700;
  position: relative;
  z-index: 1;
}

.related-item p {
  color: #a8dadc;
  font-size: 0.85rem;
  margin: 0;
  line-height: 1.5;
  position: relative;
  z-index: 1;
}

.no-related {
  color: #666;
  font-style: italic;
}

@media (max-width: 768px) {
  .article-layout {
    flex-direction: column;
    padding: 1rem;
    gap: 0.8rem;
  }
  
  .main-content {
    max-width: 100%;
    padding: 1rem;
  }
  
  .sidebar-content {
    width: 100%;
    position: static;
  }
  
  .desktop-only {
    display: none;
  }
  
  .mobile-only {
    display: block;
  }
  
  .article-title {
    font-size: 2rem;
  }
  
  .article-meta {
    flex-direction: column;
    gap: 0.8rem;
  }
  
  .article-actions {
    flex-direction: column;
  }
  
  .action-btn {
    justify-content: center;
  }
}
</style>
