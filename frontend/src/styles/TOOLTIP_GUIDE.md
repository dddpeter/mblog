# Tooltip 使用指南

## 📋 功能说明

Tooltip 指令用于在表格单元格内容溢出时，hover 显示完整内容。

## 🚀 使用方法

### 1. 导入指令

```vue
<script>
import tooltip from '@/directives/tooltip'

export default {
  directives: {
    tooltip
  }
}
</script>
```

### 2. 在模板中使用

```vue
<template>
  <table>
    <tbody>
      <tr>
        <!-- 添加 v-tooltip 指令 -->
        <td v-tooltip>这是一段很长的文字内容...</td>
        <td v-tooltip>{{ user.email }}</td>
        <td v-tooltip>{{ article.title }}</td>
      </tr>
    </tbody>
  </table>
</template>
```

### 3. 在嵌套元素中使用

```vue
<td class="title-cell">
  <!-- 可以在嵌套的 div 上使用 -->
  <div class="title" v-tooltip>{{ article.title }}</div>
  <div class="content-preview" v-tooltip>{{ article.content }}</div>
</td>
```

## ✨ 特性

### 智能检测
- ✅ 自动检测内容是否溢出
- ✅ 只有溢出时才显示 tooltip
- ✅ 内容未溢出时不显示 tooltip

### 定位优化
- ✅ 自动计算最佳位置
- ✅ 防止 tooltip 超出屏幕
- ✅ 居中对齐

### 样式美化
- ✅ 深色半透明背景
- ✅ 小箭头指示
- ✅ 平滑淡入淡出动画
- ✅ 支持换行显示

### 性能优化
- ✅ 只在需要时创建 DOM
- ✅ 自动清理，避免内存泄漏
- ✅ 事件正确解绑

## 🎨 样式定制

Tooltip 样式定义在 `index-admin.scss` 中：

```scss
.cell-tooltip {
  position: fixed;
  background: rgba(0, 0, 0, 0.9);
  color: white;
  padding: 0.5rem 0.75rem;
  border-radius: 4px;
  font-size: 0.85rem;
  z-index: 10000;
  max-width: 400px;
  // ...更多样式
}
```

你可以通过修改这些样式来自定义 tooltip 的外观。

## 📊 示例

### 用户管理表格

```vue
<template>
  <table class="users-table">
    <tbody>
      <tr v-for="user in users" :key="user.id">
        <td v-tooltip>{{ user.id }}</td>
        <td v-tooltip>{{ user.username }}</td>
        <td v-tooltip>{{ user.email }}</td>
        <td v-tooltip>{{ user.fullName || '-' }}</td>
      </tr>
    </tbody>
  </table>
</template>
```

### 文章管理表格

```vue
<template>
  <table class="articles-table">
    <tbody>
      <tr v-for="article in articles" :key="article.id">
        <td v-tooltip>{{ article.id }}</td>
        <td class="title-cell">
          <div class="title" v-tooltip>{{ article.title }}</div>
          <div class="content-preview" v-tooltip>
            {{ article.content.substring(0, 100) }}...
          </div>
        </td>
        <td v-tooltip>{{ article.author }}</td>
      </tr>
    </tbody>
  </table>
</template>
```

## ⚙️ 工作原理

1. **挂载时**: 
   - 检查元素内容是否溢出
   - 设置鼠标事件监听

2. **鼠标进入时**:
   - 再次检查是否溢出（内容可能动态变化）
   - 如果溢出，创建 tooltip DOM
   - 计算并设置最佳位置
   - 显示淡入动画

3. **鼠标离开时**:
   - 显示淡出动画
   - 移除 tooltip DOM

4. **卸载时**:
   - 清理所有事件监听
   - 移除残留的 tooltip

## 🔧 高级配置

如需更多自定义，可以修改 `directives/tooltip.js`:

```javascript
// 自定义最大宽度
const MAX_WIDTH = 400; // 默认 400px

// 自定义位置偏移
const OFFSET_Y = 10; // 默认 10px

// 自定义动画时间
const ANIMATION_DURATION = 200; // 默认 200ms
```

## 🐛 注意事项

1. **CSS 要求**: 确保表格单元格有以下样式：
   ```css
   td {
     overflow: hidden;
     text-overflow: ellipsis;
     white-space: nowrap;
   }
   ```

2. **性能考虑**: 
   - 避免在非常大的表格（1000+ 行）中使用
   - 如有性能问题，可以只在关键列使用

3. **兼容性**:
   - 现代浏览器完全支持
   - IE11 需要 polyfill

## 📚 相关文件

- **指令定义**: `src/directives/tooltip.js`
- **样式定义**: `src/styles/index-admin.scss`
- **使用示例**: 
  - `src/views/admin/UserManagement.vue`
  - `src/views/admin/ArticleManagement.vue`

---

**创建日期**: 2025-10-01  
**版本**: 1.0.0  
**维护者**: 开发团队

