-- 数据库初始化脚本
-- 包含所有表结构、索引、初始数据和示例数据

-- =============================================
-- 1. 用户表
-- =============================================
CREATE TABLE IF NOT EXISTS users (
    id BIGINT PRIMARY KEY NOT NULL,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(100),
    password VARCHAR(255),
    can_login BOOLEAN DEFAULT 0,
    is_admin BOOLEAN DEFAULT 0,
    created_at DATETIME NOT NULL,
    updated_at DATETIME
);

-- =============================================
-- 2. 文章表
-- =============================================
CREATE TABLE IF NOT EXISTS articles (
    id BIGINT PRIMARY KEY NOT NULL,
    title VARCHAR(200) NOT NULL,
    content TEXT,
    author_id BIGINT NOT NULL,
    status VARCHAR(20) DEFAULT 'DRAFT',
    categories VARCHAR(500) DEFAULT '',
    created_at DATETIME NOT NULL,
    updated_at DATETIME,
    FOREIGN KEY (author_id) REFERENCES users(id)
);

-- =============================================
-- 3. 字典类型表
-- =============================================
CREATE TABLE IF NOT EXISTS sys_dict_type (
    dict_id BIGINT PRIMARY KEY,
    dict_name VARCHAR(100) DEFAULT '',
    dict_type VARCHAR(100) DEFAULT '',
    status CHAR(1) DEFAULT '0',
    create_by VARCHAR(64) DEFAULT '',
    create_time TIMESTAMP,
    update_by VARCHAR(64) DEFAULT '',
    update_time TIMESTAMP,
    remark VARCHAR(500) DEFAULT NULL,
    UNIQUE (dict_type)
);

-- =============================================
-- 4. 字典数据表
-- =============================================
CREATE TABLE IF NOT EXISTS sys_dict_data (
    dict_code BIGINT PRIMARY KEY,
    dict_sort INTEGER DEFAULT 0,
    dict_label VARCHAR(100) DEFAULT '',
    dict_value VARCHAR(100) DEFAULT '',
    dict_type VARCHAR(100) DEFAULT '',
    css_class VARCHAR(100) DEFAULT NULL,
    list_class VARCHAR(100) DEFAULT NULL,
    is_default CHAR(1) DEFAULT 'N',
    status CHAR(1) DEFAULT '0',
    create_by VARCHAR(64) DEFAULT '',
    create_time TIMESTAMP,
    update_by VARCHAR(64) DEFAULT '',
    update_time TIMESTAMP,
    remark VARCHAR(500) DEFAULT NULL
);

-- =============================================
-- 5. 创建索引
-- =============================================
CREATE INDEX IF NOT EXISTS idx_users_username ON users(username);
CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);
CREATE INDEX IF NOT EXISTS idx_articles_author_id ON articles(author_id);
CREATE INDEX IF NOT EXISTS idx_articles_status ON articles(status);
CREATE INDEX IF NOT EXISTS idx_articles_created_at ON articles(created_at);
CREATE INDEX IF NOT EXISTS idx_dict_type ON sys_dict_type(dict_type);
CREATE INDEX IF NOT EXISTS idx_dict_data_type ON sys_dict_data(dict_type);
CREATE INDEX IF NOT EXISTS idx_dict_data_value ON sys_dict_data(dict_value);

-- =============================================
-- 6. 插入默认用户数据
-- =============================================
INSERT OR IGNORE INTO users (id, username, email, full_name, password, can_login, is_admin, created_at, updated_at) 
VALUES (
    10000001, 
    'admin', 
    'admin@example.com', 
    '系统管理员', 
    '$2a$10$NrkRIdY0wrDLe8SJrqv7iuXCnZlT6fRJPAkGNW0e.JjaGkVzTgeYK', -- 密码: admin123
    1, 
    1, 
    datetime('now'), 
    datetime('now')
);

INSERT OR IGNORE INTO users (id, username, email, full_name, password, can_login, is_admin, created_at, updated_at) 
VALUES (
    10000002, 
    'testuser', 
    'test@example.com', 
    '测试用户', 
    '$2a$10$NrkRIdY0wrDLe8SJrqv7iuXCnZlT6fRJPAkGNW0e.JjaGkVzTgeYK', -- 密码: admin123
    1, 
    0, 
    datetime('now'), 
    datetime('now')
);

-- =============================================
-- 7. 插入字典数据
-- =============================================
-- 初始化字典类型
INSERT OR IGNORE INTO sys_dict_type (dict_id, dict_name, dict_type, status, remark, create_time) VALUES
(1, '文章分类', 'article_category', '0', '文章分类字典', datetime('now'));

-- 初始化字典数据（文章分类）
INSERT OR IGNORE INTO sys_dict_data (dict_code, dict_sort, dict_label, dict_value, dict_type, status, create_time) VALUES
(1, 1, 'AI&大模型', 'ai_llm', 'article_category', '0', datetime('now')),
(2, 2, '后端', 'backend', 'article_category', '0', datetime('now')),
(3, 3, '芯片&算力', 'chip_computing', 'article_category', '0', datetime('now')),
(4, 4, '架构', 'architecture', 'article_category', '0', datetime('now')),
(5, 5, '大数据', 'bigdata', 'article_category', '0', datetime('now')),
(6, 6, '软件工程', 'software_engineering', 'article_category', '0', datetime('now')),
(7, 7, '云计算', 'cloud_computing', 'article_category', '0', datetime('now')),
(8, 8, '大前端', 'frontend', 'article_category', '0', datetime('now')),
(9, 9, '管理/文化', 'management', 'article_category', '0', datetime('now'));

-- =============================================
-- 8. 插入示例文章数据
-- =============================================
-- AI&大模型分类文章
INSERT OR IGNORE INTO articles (id, title, content, author_id, status, categories, created_at, updated_at) VALUES (
    100000001,
    'ChatGPT与AI大模型的发展趋势',
    '## 引言

人工智能大模型正在改变我们的世界。从ChatGPT的横空出世到GPT-4的惊艳表现，AI大模型技术正在以惊人的速度发展。

## 技术突破

### 1. 模型规模的增长
- **参数数量**：从GPT-1的1.17亿参数到GPT-4的万亿级参数
- **训练数据**：从GB级别到TB级别的海量数据
- **计算资源**：需要数千张GPU的集群进行训练

### 2. 能力边界的扩展
- **多模态理解**：文本、图像、音频的综合处理
- **推理能力**：从简单问答到复杂逻辑推理
- **创造性**：代码生成、创意写作、艺术创作

## 应用场景

### 企业级应用
- **客服系统**：智能问答、情感分析
- **内容创作**：营销文案、技术文档
- **代码助手**：GitHub Copilot、Cursor

### 个人使用
- **学习助手**：知识问答、学习计划
- **创作工具**：写作辅助、创意激发
- **生活助手**：日程管理、决策支持

## 未来展望

AI大模型将继续朝着更智能、更高效、更安全的方向发展。我们正站在AI时代的门槛上，未来充满了无限可能。

## 结语

大模型技术正在重塑我们的工作和生活方式。作为技术从业者，我们需要持续学习，拥抱变化，在AI时代中找到自己的位置。',
    10000001,
    'PUBLISHED',
    'ai_llm',
    datetime('now'),
    datetime('now')
);

-- 后端分类文章
INSERT OR IGNORE INTO articles (id, title, content, author_id, status, categories, created_at, updated_at) VALUES (
    100000002,
    'Spring Boot 3.0 新特性深度解析',
    '## Spring Boot 3.0 概述

Spring Boot 3.0 是一个重要的里程碑版本，基于Spring Framework 6.0，并引入了许多令人兴奋的新特性。

## 主要新特性

### 1. Java 17+ 支持
- **最低版本要求**：Java 17
- **性能提升**：利用JVM的新特性
- **内存优化**：更好的垃圾回收机制

### 2. 原生镜像支持
```java
@SpringBootApplication
public class MyApplication {
    public static void main(String[] args) {
        SpringApplication.run(MyApplication.class, args);
    }
}
```

### 3. 可观测性增强
- **Micrometer集成**：更好的指标收集
- **分布式追踪**：OpenTelemetry支持
- **健康检查**：更详细的健康状态

## 性能优化

### 启动时间优化
- **延迟初始化**：按需加载Bean
- **编译时优化**：AOT编译支持
- **内存使用**：更高效的资源管理

### 运行时性能
- **响应时间**：更快的请求处理
- **吞吐量**：更高的并发处理能力
- **资源消耗**：更低的CPU和内存使用

## 迁移指南

### 从2.x升级
1. **Java版本升级**：确保使用Java 17+
2. **依赖更新**：检查第三方库兼容性
3. **配置调整**：更新配置文件格式
4. **测试验证**：全面测试应用功能

## 最佳实践

- **模块化设计**：合理划分应用模块
- **配置管理**：使用外部化配置
- **监控集成**：添加必要的监控指标
- **安全加固**：实施安全最佳实践

## 总结

Spring Boot 3.0 为现代Java应用开发提供了更强大的工具和更好的性能。升级到新版本将带来显著的性能提升和开发体验改善。',
    10000001,
    'PUBLISHED',
    'backend',
    datetime('now'),
    datetime('now')
);

-- 大前端分类文章
INSERT OR IGNORE INTO articles (id, title, content, author_id, status, categories, created_at, updated_at) VALUES (
    100000003,
    'Vue 3 Composition API 深度解析',
    '## Vue 3 新特性概述

Vue 3 带来了许多令人兴奋的新特性，其中最重要的就是 Composition API，它提供了更灵活的组合式逻辑复用方式。

## Composition API 核心概念

### 1. setup() 函数
```javascript
// 基本用法
export default {
  setup() {
    // 响应式数据
    const count = ref(0)
    const name = reactive({ first: 'John', last: 'Doe' })
    
    // 计算属性
    const fullName = computed(() => `${name.first} ${name.last}`)
    
    // 方法
    const increment = () => count.value++
    
    return {
      count,
      name,
      fullName,
      increment
    }
  }
}
```

### 2. 响应式系统
- **ref()**：基本类型的响应式引用
- **reactive()**：对象的响应式代理
- **computed()**：计算属性
- **watch()**：侦听器

## 组合式函数

### 1. 自定义 Hooks
```javascript
// useCounter.js
import { ref, computed } from 'vue'

export function useCounter(initialValue = 0) {
  const count = ref(initialValue)
  
  const increment = () => count.value++
  const decrement = () => count.value--
  const reset = () => count.value = initialValue
  
  const isEven = computed(() => count.value % 2 === 0)
  
  return {
    count,
    increment,
    decrement,
    reset,
    isEven
  }
}
```

## 与 Options API 对比

### 1. 逻辑组织
- **Options API**：按选项组织代码
- **Composition API**：按逻辑功能组织代码

### 2. 代码复用
- **Mixin问题**：命名冲突、来源不明确
- **Composition优势**：明确的依赖关系、更好的类型推断

## 实际应用场景

### 1. 表单处理
- 响应式表单数据管理
- 表单验证逻辑复用
- 表单状态管理

### 2. API 调用
- 异步数据获取
- 加载状态管理
- 错误处理

## 性能优化

### 1. 响应式优化
- **shallowRef**：浅层响应式
- **shallowReactive**：浅层响应式对象
- **markRaw**：标记为非响应式

### 2. 组件优化
- **defineAsyncComponent**：异步组件
- **keep-alive**：组件缓存
- **v-memo**：条件渲染优化

## 最佳实践

### 1. 命名约定
- **组合式函数**：use 开头
- **响应式变量**：描述性命名
- **方法**：动词开头

### 2. 代码组织
- **单一职责**：每个组合式函数专注一个功能
- **依赖明确**：明确函数依赖关系
- **类型安全**：使用 TypeScript 增强类型安全

## 总结

Composition API 为 Vue 3 带来了更强大的逻辑复用能力，通过组合式函数可以更好地组织和管理组件逻辑。虽然学习曲线较陡，但掌握后能显著提升开发效率和代码质量。',
    10000001,
    'PUBLISHED',
    'frontend',
    datetime('now'),
    datetime('now')
);

-- =============================================
-- 7. 评论表
-- =============================================
CREATE TABLE IF NOT EXISTS comments (
    id BIGINT PRIMARY KEY NOT NULL,
    article_id BIGINT NOT NULL,
    parent_id BIGINT,
    nickname VARCHAR(50) NOT NULL,
    avatar VARCHAR(255),
    content TEXT NOT NULL,
    like_count INTEGER DEFAULT 0,
    is_anonymous BOOLEAN DEFAULT 1,
    created_at DATETIME NOT NULL,
    updated_at DATETIME,
    FOREIGN KEY (article_id) REFERENCES articles(id),
    FOREIGN KEY (parent_id) REFERENCES comments(id)
);

-- =============================================
-- 8. 评论点赞表
-- =============================================
CREATE TABLE IF NOT EXISTS comment_likes (
    id BIGINT PRIMARY KEY NOT NULL,
    comment_id BIGINT NOT NULL,
    nickname VARCHAR(50) NOT NULL,
    created_at DATETIME NOT NULL,
    FOREIGN KEY (comment_id) REFERENCES comments(id),
    UNIQUE(comment_id, nickname)
);

-- =============================================
-- 9. 文章点赞表
-- =============================================
CREATE TABLE IF NOT EXISTS article_likes (
    id BIGINT PRIMARY KEY NOT NULL,
    article_id BIGINT NOT NULL,
    nickname VARCHAR(50) NOT NULL,
    created_at DATETIME NOT NULL,
    FOREIGN KEY (article_id) REFERENCES articles(id),
    UNIQUE(article_id, nickname)
);

-- =============================================
-- 10. 添加评论相关索引
-- =============================================
CREATE INDEX IF NOT EXISTS idx_comments_article_id ON comments(article_id);
CREATE INDEX IF NOT EXISTS idx_comments_parent_id ON comments(parent_id);
CREATE INDEX IF NOT EXISTS idx_comment_likes_comment_id ON comment_likes(comment_id);
CREATE INDEX IF NOT EXISTS idx_article_likes_article_id ON article_likes(article_id);
