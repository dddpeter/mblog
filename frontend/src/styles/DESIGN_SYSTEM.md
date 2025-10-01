# 🎨 设计系统 - CSS 变量使用指南

本项目使用统一的 CSS 变量系统来管理配色、间距、阴影等设计元素，确保整个网站风格一致。

## 📚 目录

- [颜色系统](#颜色系统)
- [背景色](#背景色)
- [文字颜色](#文字颜色)
- [边框颜色](#边框颜色)
- [渐变色](#渐变色)
- [阴影](#阴影)
- [圆角](#圆角)
- [间距](#间距)
- [过渡动画](#过渡动画)
- [实用工具类](#实用工具类)

---

## 🎨 颜色系统

### 主色调 - 蓝色系
```css
--color-primary: #0098ff;          /* 主蓝色 */
--color-primary-light: #4fc1ff;    /* 浅蓝色 */
--color-primary-lighter: #7cb3ff;  /* 更浅的蓝色 */
--color-primary-dark: #007acc;     /* 深蓝色 */
```

**使用场景**: 按钮、链接、标题强调

### 辅助色 - 绿色系
```css
--color-secondary: #88c057;         /* 主绿色 */
--color-secondary-light: #a8dadc;   /* 浅绿蓝色 */
--color-secondary-lighter: #c9eb8a; /* 浅黄绿色 */
```

**使用场景**: 成功状态、标签、副标题

### 强调色
```css
--color-accent-yellow: #ffd93d;  /* 金黄色 - 用于重要强调 */
--color-accent-pink: #ff6b9d;    /* 粉红色 - 用于代码、警告 */
--color-accent-purple: #bd93f9;  /* 紫色 - 用于特殊元素 */
```

### 状态颜色
```css
--color-success: #88c057;  /* 成功 */
--color-warning: #ffd93d;  /* 警告 */
--color-error: #ff6b9d;    /* 错误 */
--color-info: #4fc1ff;     /* 信息 */
```

---

## 🖼️ 背景色

```css
--bg-primary: #2b2d30;     /* 主背景色 */
--bg-secondary: #3c3c3c;   /* 次要背景色 */
--bg-tertiary: #1e1e1e;    /* 第三背景色 */
--bg-card: #3c3c3c;        /* 卡片背景 */
--bg-hover: #4a4a4a;       /* 悬停背景 */
```

### 代码块专用背景
```css
--bg-code-inline: linear-gradient(135deg, #2d1f3f 0%, #1e1e1e 100%);
--bg-code-block: linear-gradient(135deg, #1a1a2e 0%, #16213e 100%);
```

---

## 📝 文字颜色

```css
--text-primary: #e8e8e8;    /* 主要文字 */
--text-secondary: #d0d0d0;  /* 次要文字 */
--text-tertiary: #a8a8a8;   /* 第三级文字 */
--text-white: #ffffff;      /* 纯白色文字 */
--text-muted: #888888;      /* 弱化文字 */
```

---

## 🔲 边框颜色

```css
--border-primary: #5a5a5a;    /* 主边框 */
--border-secondary: #3e3e42;  /* 次要边框 */
--border-light: #464647;      /* 浅色边框 */
```

---

## 🌈 渐变色

```css
--gradient-primary: linear-gradient(135deg, #4fc1ff 0%, #0098ff 100%);
--gradient-secondary: linear-gradient(135deg, #88c057 0%, #4fc1ff 100%);
--gradient-rainbow: linear-gradient(135deg, #4fc1ff 0%, #0098ff 50%, #88c057 100%);
--gradient-warm: linear-gradient(135deg, #0098ff 0%, #4fc1ff 100%);
```

**使用示例**:
```css
.my-button {
  background: var(--gradient-primary);
}

.my-title {
  background: var(--gradient-rainbow);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
}
```

---

## 🌟 阴影

```css
--shadow-sm: 0 2px 8px rgba(0, 0, 0, 0.2);
--shadow-md: 0 4px 15px rgba(0, 0, 0, 0.3);
--shadow-lg: 0 8px 25px rgba(0, 0, 0, 0.4);
--shadow-glow-blue: 0 4px 12px rgba(79, 193, 255, 0.3);
--shadow-glow-green: 0 4px 12px rgba(136, 192, 87, 0.3);
--shadow-glow-pink: 0 4px 12px rgba(255, 107, 157, 0.3);
```

---

## 🔘 圆角

```css
--radius-sm: 4px;    /* 小圆角 */
--radius-md: 8px;    /* 中圆角 */
--radius-lg: 12px;   /* 大圆角 */
--radius-xl: 20px;   /* 超大圆角 */
--radius-full: 50%;  /* 完全圆形 */
```

---

## 📏 间距

```css
--spacing-xs: 0.25rem;  /* 4px */
--spacing-sm: 0.5rem;   /* 8px */
--spacing-md: 1rem;     /* 16px */
--spacing-lg: 1.5rem;   /* 24px */
--spacing-xl: 2rem;     /* 32px */
```

---

## ⚡ 过渡动画

```css
--transition-fast: 0.15s ease;
--transition-normal: 0.3s ease;
--transition-slow: 0.5s ease;
```

---

## 🛠️ 实用工具类

### 文字颜色
```html
<p class="text-primary">主色文字</p>
<p class="text-secondary">辅助色文字</p>
<p class="text-success">成功状态文字</p>
```

### 背景色
```html
<div class="bg-card">卡片背景</div>
<div class="bg-gradient-primary">渐变背景</div>
```

### 阴影
```html
<div class="shadow-md">中等阴影</div>
<div class="shadow-glow-blue">蓝色发光</div>
```

### 圆角
```html
<div class="rounded-md">中等圆角</div>
<div class="rounded-full">圆形</div>
```

### 渐变文字
```html
<h1 class="text-gradient-primary">渐变标题</h1>
<h2 class="text-gradient-rainbow">彩虹渐变标题</h2>
```

### 发光效果
```html
<span class="glow-blue">蓝色发光文字</span>
<span class="glow-green">绿色发光文字</span>
```

---

## 💡 最佳实践

### ✅ 推荐做法

```css
/* 使用 CSS 变量 */
.my-component {
  color: var(--text-primary);
  background: var(--bg-card);
  border: 1px solid var(--border-primary);
  border-radius: var(--radius-md);
  box-shadow: var(--shadow-md);
  transition: all var(--transition-normal);
}

.my-component:hover {
  background: var(--bg-hover);
  box-shadow: var(--shadow-glow-blue);
}
```

### ❌ 不推荐做法

```css
/* 不要硬编码颜色值 */
.my-component {
  color: #e8e8e8;  /* ❌ 应该使用 var(--text-primary) */
  background: #3c3c3c;  /* ❌ 应该使用 var(--bg-card) */
}
```

---

## 🎯 常见使用场景

### 卡片组件
```css
.card {
  background: var(--bg-card);
  border: 1px solid var(--border-primary);
  border-radius: var(--radius-lg);
  box-shadow: var(--shadow-md);
  padding: var(--spacing-lg);
}
```

### 按钮组件
```css
.btn-primary {
  background: var(--gradient-primary);
  color: var(--text-white);
  border-radius: var(--radius-md);
  padding: var(--spacing-sm) var(--spacing-lg);
  transition: all var(--transition-normal);
}

.btn-primary:hover {
  box-shadow: var(--shadow-glow-blue);
  transform: translateY(-2px);
}
```

### 标题样式
```css
h1 {
  background: var(--gradient-rainbow);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

h2 {
  color: var(--color-secondary);
  border-left: 4px solid var(--color-secondary);
  padding-left: var(--spacing-md);
}
```

---

## 🔄 更新建议

如果需要修改网站的整体配色，只需在 `src/styles/index.css` 的 `:root` 中修改对应的 CSS 变量值，整个网站的颜色会自动更新。

---

**最后更新**: 2025-10-01
**维护者**: 烈焰之雨的Blog 开发团队

