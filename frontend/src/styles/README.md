# 样式系统文档

本项目使用模块化的CSS样式系统，提供了一套完整的UI组件样式和工具类。

## 目录结构

```
styles/
├── index.css              # 样式入口文件
├── components/            # 组件样式
│   ├── buttons.css        # 按钮组件样式
│   ├── forms.css          # 表单组件样式
│   ├── tables.css         # 表格组件样式
│   └── modals.css         # 模态框组件样式
├── layout/               # 布局样式
│   └── container.css      # 容器布局样式
├── utilities/            # 工具类样式
│   ├── spacing.css        # 间距工具类
│   ├── typography.css     # 排版工具类
│   └── display.css        # 显示工具类
└── README.md             # 样式系统文档
```

## 使用方式

### 1. 全局导入

在 `main.js` 中已经导入了完整的样式系统：

```javascript
import './styles/index.css'
```

### 2. 组件样式

所有组件样式都是全局可用的，无需额外导入。

## 组件样式

### 按钮 (Buttons)

#### 基础按钮
```html
<button class="btn">基础按钮</button>
```

#### 按钮尺寸
```html
<button class="btn btn-sm">小按钮</button>
<button class="btn">普通按钮</button>
<button class="btn btn-lg">大按钮</button>
<button class="btn btn-xl">超大按钮</button>
```

#### 按钮颜色
```html
<button class="btn btn-primary">主要按钮</button>
<button class="btn btn-secondary">次要按钮</button>
<button class="btn btn-success">成功按钮</button>
<button class="btn btn-warning">警告按钮</button>
<button class="btn btn-danger">危险按钮</button>
<button class="btn btn-info">信息按钮</button>
<button class="btn btn-light">浅色按钮</button>
<button class="btn btn-dark">深色按钮</button>
```

#### 按钮变体
```html
<button class="btn btn-outline-primary">轮廓主要按钮</button>
<button class="btn btn-outline-secondary">轮廓次要按钮</button>
```

#### 按钮状态
```html
<button class="btn btn-primary" disabled>禁用按钮</button>
<button class="btn btn-primary btn-loading">加载中</button>
```

#### 图标按钮
```html
<button class="btn btn-primary btn-icon">📝</button>
<button class="btn btn-primary btn-icon-sm">📝</button>
<button class="btn btn-primary btn-icon-lg">📝</button>
```

#### 按钮组
```html
<div class="btn-group">
  <button class="btn btn-primary">左</button>
  <button class="btn btn-primary">中</button>
  <button class="btn btn-primary">右</button>
</div>
```

#### 按钮间距
相邻的按钮会自动添加8px间距：
```html
<button class="btn btn-primary">保存</button>
<button class="btn btn-secondary">取消</button>
```

### 表单 (Forms)

#### 表单组
```html
<div class="form-group">
  <label class="form-label required">用户名</label>
  <input type="text" class="form-input" placeholder="请输入用户名">
  <small class="form-help">用户名长度3-20个字符</small>
</div>
```

#### 输入框状态
```html
<input type="text" class="form-input" placeholder="正常状态">
<input type="text" class="form-input error" placeholder="错误状态">
<input type="text" class="form-input success" placeholder="成功状态">
<input type="text" class="form-input" disabled placeholder="禁用状态">
```

#### 表单布局
```html
<!-- 内联表单 -->
<div class="form-inline">
  <div class="form-group">
    <label class="form-label">用户名</label>
    <input type="text" class="form-input">
  </div>
  <div class="form-group">
    <label class="form-label">密码</label>
    <input type="password" class="form-input">
  </div>
</div>

<!-- 网格表单 -->
<div class="form-grid form-grid-2">
  <div class="form-group">
    <label class="form-label">用户名</label>
    <input type="text" class="form-input">
  </div>
  <div class="form-group">
    <label class="form-label">邮箱</label>
    <input type="email" class="form-input">
  </div>
</div>
```

### 表格 (Tables)

#### 基础表格
```html
<div class="table-container">
  <table class="table">
    <thead>
      <tr>
        <th class="sortable">ID</th>
        <th class="sortable">用户名</th>
        <th>操作</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td>1</td>
        <td>admin</td>
        <td class="table-cell-actions">
          <button class="btn btn-sm btn-primary">编辑</button>
          <button class="btn btn-sm btn-danger">删除</button>
        </td>
      </tr>
    </tbody>
  </table>
</div>
```

#### 状态徽章
```html
<span class="status-badge enabled">启用</span>
<span class="status-badge disabled">禁用</span>
<span class="status-badge published">已发布</span>
<span class="status-badge draft">草稿</span>
<span class="status-badge admin">管理员</span>
```

### 模态框 (Modals)

#### 基础模态框
```html
<div class="modal-overlay">
  <div class="modal-content">
    <div class="modal-header">
      <h3 class="modal-title">标题</h3>
      <button class="modal-close">×</button>
    </div>
    <div class="modal-body">
      模态框内容
    </div>
    <div class="modal-footer">
      <button class="btn btn-secondary">取消</button>
      <button class="btn btn-primary">确定</button>
    </div>
  </div>
</div>
```

#### 模态框尺寸
```html
<div class="modal-content small">小模态框</div>
<div class="modal-content">普通模态框</div>
<div class="modal-content large">大模态框</div>
<div class="modal-content fullscreen">全屏模态框</div>
```

## 工具类

### 间距工具类

#### 外边距
```html
<div class="m-4">四周外边距</div>
<div class="mt-4">上外边距</div>
<div class="mr-4">右外边距</div>
<div class="mb-4">下外边距</div>
<div class="ml-4">左外边距</div>
<div class="mx-4">水平外边距</div>
<div class="my-4">垂直外边距</div>
```

#### 内边距
```html
<div class="p-4">四周内边距</div>
<div class="pt-4">上内边距</div>
<div class="pr-4">右内边距</div>
<div class="pb-4">下内边距</div>
<div class="pl-4">左内边距</div>
<div class="px-4">水平内边距</div>
<div class="py-4">垂直内边距</div>
```

### 排版工具类

#### 字体大小
```html
<h1 class="text-4xl">大标题</h1>
<h2 class="text-2xl">中标题</h2>
<p class="text-lg">大段落</p>
<p class="text-base">普通段落</p>
<small class="text-sm">小字</small>
```

#### 字体粗细
```html
<p class="font-normal">正常</p>
<p class="font-medium">中等</p>
<p class="font-semibold">半粗</p>
<p class="font-bold">粗体</p>
```

#### 文字对齐
```html
<p class="text-left">左对齐</p>
<p class="text-center">居中</p>
<p class="text-right">右对齐</p>
<p class="text-justify">两端对齐</p>
```

### 显示工具类

#### 显示类型
```html
<div class="d-none">隐藏</div>
<div class="d-block">块级</div>
<div class="d-inline">内联</div>
<div class="d-flex">弹性</div>
<div class="d-grid">网格</div>
```

#### 弹性布局
```html
<div class="d-flex justify-content-center align-items-center">
  <div>居中内容</div>
</div>
```

## 响应式设计

所有样式都支持响应式设计，使用标准的断点：

- `sm`: 576px+
- `md`: 768px+
- `lg`: 992px+
- `xl`: 1200px+
- `xxl`: 1400px+

### 响应式示例

```html
<!-- 在移动端隐藏，桌面端显示 -->
<div class="d-none d-md-block">桌面端可见</div>

<!-- 在移动端垂直布局，桌面端水平布局 -->
<div class="flex-col flex-md-row">响应式布局</div>
```

## 自定义和扩展

### 添加新的工具类

在对应的工具类文件中添加新的样式：

```css
/* utilities/spacing.css */
.m-24 { margin: 6rem !important; }
```

### 添加新的组件样式

在 `components/` 目录下创建新的CSS文件，并在 `index.css` 中导入：

```css
/* components/cards.css */
.card {
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  padding: 1.5rem;
}
```

```css
/* index.css */
@import './components/cards.css';
```

## 最佳实践

1. **优先使用工具类**：对于简单的样式需求，优先使用工具类
2. **组件样式复用**：对于复杂的组件，使用组件样式
3. **响应式优先**：设计时优先考虑移动端体验
4. **语义化类名**：使用有意义的类名，便于维护
5. **避免内联样式**：尽量使用CSS类而不是内联样式

## 浏览器支持

- Chrome 60+
- Firefox 60+
- Safari 12+
- Edge 79+

## 性能优化

- 使用CSS变量减少重复代码
- 合理使用`!important`避免样式冲突
- 响应式设计减少不必要的样式加载
- 使用CSS Grid和Flexbox提高布局性能
