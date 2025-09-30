-- 插入默认管理员用户
INSERT OR IGNORE INTO users (id, username, email, full_name, password, can_login, is_admin, created_at, updated_at) 
VALUES (
    1, 
    'admin', 
    'admin@example.com', 
    '系统管理员', 
    '$2a$10$NrkRIdY0wrDLe8SJrqv7iuXCnZlT6fRJPAkGNW0e.JjaGkVzTgeYK', -- 密码: admin123
    1, 
    1, 
    CURRENT_TIMESTAMP, 
    CURRENT_TIMESTAMP
);

-- 插入测试用户
INSERT OR IGNORE INTO users (id, username, email, full_name, password, can_login, is_admin, created_at, updated_at) 
VALUES (
    2, 
    'testuser', 
    'test@example.com', 
    '测试用户', 
    '$2a$10$NrkRIdY0wrDLe8SJrqv7iuXCnZlT6fRJPAkGNW0e.JjaGkVzTgeYK', -- 密码: admin123
    1, 
    0, 
    CURRENT_TIMESTAMP, 
    CURRENT_TIMESTAMP
);
