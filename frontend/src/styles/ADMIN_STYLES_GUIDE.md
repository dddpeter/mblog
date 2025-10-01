# 后台管理系统样式指南

## 📦 文件说明

`index-admin.scss` 包含所有后台管理页面的公共样式，采用 SCSS 编写，支持变量、嵌套等高级特性。

## 🚀 使用方法

### 1. 在 Vue 组件中引入

```vue
<style scoped lang="scss">
@import '@/styles/index-admin.scss';

/* 你的自定义样式 */
</style>
```

### 2. 使用预定义的类

#### 按钮类

```html
<!-- 基础按钮 -->
<button class="btn btn-primary">主要按钮</button>
<button class="btn btn-secondary">次要按钮</button>
<button class="btn btn-success">成功按钮</button>
<button class="btn btn-warning">警告按钮</button>
<button class="btn btn-danger">危险按钮</button>
<button class="btn btn-info">信息按钮</button>

<!-- 小型按钮 -->
<button class="btn btn-sm btn-primary">小按钮</button>

<!-- 大型按钮 -->
<button class="btn btn-lg btn-primary">大按钮</button>

<!-- 轮廓按钮 -->
<button class="btn btn-outline">轮廓按钮</button>

<!-- 禁用状态 -->
<button class="btn btn-primary" disabled>禁用按钮</button>
```

#### 表格类

```html
<div class="admin-table">
  <table>
    <thead>
      <tr>
        <th>列1</th>
        <th>列2</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td>数据1</td>
        <td>数据2</td>
      </tr>
    </tbody>
  </table>
</div>
```

#### 表单类

```html
<form class="admin-form">
  <div class="form-group">
    <label>用户名</label>
    <input type="text" placeholder="请输入用户名" />
    <span class="form-help">这是帮助文本</span>
  </div>
  
  <div class="form-group">
    <label>描述</label>
    <textarea placeholder="请输入描述"></textarea>
  </div>
  
  <div class="form-group">
    <div class="checkbox-group">
      <label class="checkbox-label">
        <input type="checkbox" />
        选项1
      </label>
      <label class="checkbox-label">
        <input type="checkbox" />
        选项2
      </label>
    </div>
  </div>
</form>
```

#### 状态徽章类

```html
<span class="badge badge-draft">草稿</span>
<span class="badge badge-published">已发布</span>
<span class="badge badge-archived">已归档</span>
<span class="badge badge-enabled">启用</span>
<span class="badge badge-disabled">禁用</span>
<span class="badge badge-admin">管理员</span>
<span class="badge badge-user">用户</span>
```

#### 卡片类

```html
<div class="admin-card">
  <div class="card-header">
    <h3>卡片标题</h3>
  </div>
  <div class="card-body">
    <!-- 卡片内容 -->
  </div>
  <div class="card-footer">
    <button class="btn btn-primary">保存</button>
  </div>
</div>
```

#### 页面头部类

```html
<div class="page-header">
  <h2>页面标题</h2>
  <div class="header-actions">
    <button class="btn btn-primary">新建</button>
    <button class="btn btn-secondary">刷新</button>
  </div>
</div>
```

#### 筛选和搜索类

```html
<div class="admin-filters">
  <select class="filter-select">
    <option>全部</option>
    <option>选项1</option>
  </select>
  <input type="text" class="search-input" placeholder="搜索..." />
</div>
```

#### 模态框类

```html
<div class="modal-overlay" v-if="showModal">
  <div class="modal-content">
    <h3>模态框标题</h3>
    <!-- 模态框内容 -->
    <div class="modal-actions">
      <button class="btn btn-secondary">取消</button>
      <button class="btn btn-primary">确认</button>
    </div>
  </div>
</div>
```

## 🎨 颜色变量

SCSS 变量可以在你的组件中使用：

```scss
// 导入公共样式
@import '@/styles/index-admin.scss';

.custom-element {
  // 使用预定义颜色
  color: map-get($admin-grays, 900);
  background: map-get($admin-colors, primary);
}
```

### 颜色映射

**$admin-colors**:
- `primary`: #0d6efd (蓝色)
- `secondary`: #6c757d (灰色)
- `success`: #198754 (绿色)
- `warning`: #ffc107 (黄色)
- `danger`: #dc3545 (红色)
- `info`: #0dcaf0 (青色)

**$admin-grays**:
- `50` - `900`: 从最浅到最深的灰色

## 🛠️ 工具类

```html
<!-- 文本对齐 -->
<div class="text-center">居中文本</div>
<div class="text-right">右对齐文本</div>

<!-- 文本样式 -->
<span class="text-muted">次要文本</span>
<span class="text-small">小号文本</span>

<!-- 间距 -->
<div class="mb-2">下边距</div>
<div class="mt-3">上边距</div>
```

## 📱 响应式设计

所有样式都包含响应式设计，在移动设备上会自动调整布局。

## 🔧 自定义样式

如果需要覆盖默认样式，在引入公共样式后添加你的自定义样式：

```scss
@import '@/styles/index-admin.scss';

// 覆盖按钮颜色
.btn-primary {
  background: #custom-color;
}

// 添加自定义样式
.my-custom-class {
  // 使用 SCSS 变量
  color: map-get($admin-grays, 700);
  padding: 1rem;
}
```

## 📋 最佳实践

1. **优先使用公共类**：尽量使用 `index-admin.scss` 中定义的类，减少重复代码
2. **语义化命名**：使用有意义的类名，如 `btn-primary` 而不是 `btn-blue`
3. **保持一致性**：整个后台系统使用统一的样式规范
4. **避免深层嵌套**：SCSS 嵌套不要超过 3 层
5. **使用 scoped 样式**：组件特定样式使用 `<style scoped>` 避免污染全局

## 🐛 常见问题

### Q: 为什么样式没有生效？
A: 确保：
1. 已安装 sass 依赖：`npm install -D sass`
2. 使用 `lang="scss"` 属性：`<style scoped lang="scss">`
3. 正确引入样式：`@import '@/styles/index-admin.scss';`

### Q: 如何自定义颜色主题？
A: 修改 `index-admin.scss` 中的 `$admin-colors` 和 `$admin-grays` 变量。

### Q: 可以在非后台页面使用这些样式吗？
A: 可以，但建议只在后台管理页面使用，前台页面使用 `index.css` 中的样式。

