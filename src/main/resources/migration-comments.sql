-- 评论功能增量更新脚本
-- 只添加新表，不删除现有数据

-- =============================================
-- 1. 评论表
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
-- 2. 评论点赞表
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
-- 3. 文章点赞表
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
-- 4. 添加索引
-- =============================================
CREATE INDEX IF NOT EXISTS idx_comments_article_id ON comments(article_id);
CREATE INDEX IF NOT EXISTS idx_comments_parent_id ON comments(parent_id);
CREATE INDEX IF NOT EXISTS idx_comment_likes_comment_id ON comment_likes(comment_id);
CREATE INDEX IF NOT EXISTS idx_article_likes_article_id ON article_likes(article_id);

-- =============================================
-- 5. 为文章表添加点赞数字段（如果不存在）
-- =============================================
-- 注意：SQLite不支持ALTER TABLE ADD COLUMN IF NOT EXISTS
-- 需要先检查列是否存在，如果不存在则添加
-- 这里使用PRAGMA table_info来检查列是否存在
-- 由于SQLite的限制，我们通过应用层来处理这个字段

-- =============================================
-- 6. 插入一些示例评论数据（可选）
-- =============================================
INSERT OR IGNORE INTO comments (id, article_id, parent_id, nickname, avatar, content, like_count, is_anonymous, created_at, updated_at) 
VALUES (
    20000001,
    10000001,
    NULL,
    '技术达人',
    'https://api.dicebear.com/7.x/avataaars/svg?seed=1',
    '这篇文章写得很好，学到了很多！',
    0,
    1,
    datetime('now'),
    datetime('now')
);

INSERT OR IGNORE INTO comments (id, article_id, parent_id, nickname, avatar, content, like_count, is_anonymous, created_at, updated_at) 
VALUES (
    20000002,
    10000001,
    20000001,
    '程序员',
    'https://api.dicebear.com/7.x/avataaars/svg?seed=2',
    '同感！特别是关于Composition API的部分，解释得很清楚。',
    0,
    1,
    datetime('now'),
    datetime('now')
);

INSERT OR IGNORE INTO comments (id, article_id, parent_id, nickname, avatar, content, like_count, is_anonymous, created_at, updated_at) 
VALUES (
    20000003,
    10000001,
    NULL,
    '前端小白',
    'https://api.dicebear.com/7.x/avataaars/svg?seed=3',
    '请问有没有更详细的Vue 3教程推荐？',
    0,
    1,
    datetime('now'),
    datetime('now')
);
