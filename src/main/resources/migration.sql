-- 数据库迁移脚本：修改ID字段类型为BIGINT
-- 注意：SQLite不支持直接修改列类型，需要重建表

-- 1. 备份现有数据
CREATE TABLE users_backup AS SELECT * FROM users;
CREATE TABLE articles_backup AS SELECT * FROM articles;

-- 2. 删除现有表
DROP TABLE IF EXISTS articles;
DROP TABLE IF EXISTS users;

-- 3. 重新创建表结构（使用BIGINT）
CREATE TABLE users (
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

CREATE TABLE articles (
    id BIGINT PRIMARY KEY NOT NULL,
    title VARCHAR(200) NOT NULL,
    content TEXT,
    author_id BIGINT NOT NULL,
    status VARCHAR(20) DEFAULT 'DRAFT',
    created_at DATETIME NOT NULL,
    updated_at DATETIME,
    FOREIGN KEY (author_id) REFERENCES users(id)
);

-- 4. 恢复数据（需要重新设置ID）
-- 更新用户ID为8位数字格式
INSERT INTO users (id, username, email, full_name, password, can_login, is_admin, created_at, updated_at)
SELECT 
    CASE 
        WHEN id = 1 THEN 10000001
        WHEN id = 2 THEN 10000002
        ELSE 10000000 + id
    END as new_id,
    username, email, full_name, password, can_login, is_admin, created_at, updated_at
FROM users_backup;

-- 更新文章数据，需要映射新的author_id
INSERT INTO articles (id, title, content, author_id, status, created_at, updated_at)
SELECT 
    10000000 + id as new_id,
    title, content, 
    CASE 
        WHEN author_id = 1 THEN 10000001
        WHEN author_id = 2 THEN 10000002
        ELSE 10000000 + author_id
    END as new_author_id,
    status, created_at, updated_at
FROM articles_backup;

-- 5. 重新创建索引
CREATE INDEX IF NOT EXISTS idx_users_username ON users(username);
CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);
CREATE INDEX IF NOT EXISTS idx_articles_author_id ON articles(author_id);
CREATE INDEX IF NOT EXISTS idx_articles_status ON articles(status);
CREATE INDEX IF NOT EXISTS idx_articles_created_at ON articles(created_at);

-- 6. 清理备份表
DROP TABLE users_backup;
DROP TABLE articles_backup;
