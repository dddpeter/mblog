# Container 组件使用指南

## 问题修复

修复了Container组件水平方向无法包住子元素的问题，现在支持以下功能：

### 基础修复
- 添加了 `max-width: 100%` 确保容器不会超出父元素
- 添加了 `overflow-x: auto` 处理水平溢出
- 添加了 `position: relative` 确保定位上下文
- 添加了 `display: block` 确保块级显示

### 新增功能

#### 1. 布局类型 (layout prop)
```vue
<!-- 默认块级布局 -->
<Container type="page">内容</Container>

<!-- 弹性布局 -->
<Container type="page" layout="flex">弹性内容</Container>

<!-- 弹性布局不换行 -->
<Container type="page" layout="flex-nowrap">不换行内容</Container>

<!-- 网格布局 -->
<Container type="page" layout="grid">网格内容</Container>

<!-- 内联块 -->
<Container type="page" layout="inline-block">内联块内容</Container>

<!-- 内联弹性布局 -->
<Container type="page" layout="inline-flex">内联弹性内容</Container>
```

#### 2. 溢出处理 (overflow prop)
```vue
<!-- 自动溢出处理（默认） -->
<Container type="page" overflow="auto">内容</Container>

<!-- 隐藏溢出 -->
<Container type="page" overflow="hidden">内容</Container>

<!-- 显示溢出 -->
<Container type="page" overflow="visible">内容</Container>

<!-- 滚动条 -->
<Container type="page" overflow="scroll">内容</Container>
```

## 使用示例

### 1. 页面容器（推荐用于页面级内容）
```vue
<Container type="page">
  <h1>页面标题</h1>
  <p>页面内容...</p>
</Container>
```

### 2. 区块容器（用于页面内的区块）
```vue
<Container type="section" bordered>
  <h2>区块标题</h2>
  <p>区块内容...</p>
</Container>
```

### 3. 表格容器（处理宽表格）
```vue
<Container type="compact" layout="block" overflow="auto">
  <table>
    <!-- 宽表格内容 -->
  </table>
</Container>
```

### 4. 弹性布局容器
```vue
<Container type="section" layout="flex">
  <div>项目1</div>
  <div>项目2</div>
  <div>项目3</div>
</Container>
```

### 5. 模态框容器
```vue
<Container type="modal" layout="block" overflow="auto">
  <h3>模态框标题</h3>
  <p>模态框内容...</p>
</Container>
```

### 6. 复杂布局示例
```vue
<!-- 带边框的弹性布局容器 -->
<Container 
  type="section" 
  layout="flex" 
  overflow="hidden" 
  bordered 
  background="gray"
>
  <div class="flex-item">项目1</div>
  <div class="flex-item">项目2</div>
  <div class="flex-item">项目3</div>
</Container>
```

## 常见问题解决方案

### 1. 表格超出容器宽度
```vue
<Container type="page" overflow="auto">
  <table class="wide-table">
    <!-- 表格内容 -->
  </table>
</Container>
```

### 2. 子元素浮动导致容器高度塌陷
```vue
<Container type="section" layout="block" overflow="hidden">
  <div class="float-left">浮动元素1</div>
  <div class="float-right">浮动元素2</div>
</Container>
```

### 3. 弹性布局项目换行
```vue
<Container type="section" layout="flex">
  <div class="flex-item">项目1</div>
  <div class="flex-item">项目2</div>
  <div class="flex-item">项目3</div>
</Container>
```

### 4. 内联元素对齐
```vue
<Container type="section" layout="inline-flex" background="transparent">
  <span>标签1</span>
  <span>标签2</span>
  <span>标签3</span>
</Container>
```

## Props 完整列表

| Prop | 类型 | 默认值 | 说明 |
|------|------|--------|------|
| type | String | 'page' | 容器类型：'page', 'section', 'modal', 'compact' |
| bordered | Boolean | false | 是否显示边框 |
| background | String | 'white' | 背景色：'white', 'gray', 'transparent' |
| layout | String | 'block' | 布局类型：'block', 'flex', 'flex-nowrap', 'grid', 'inline-block', 'inline-flex' |
| overflow | String | 'auto' | 溢出处理：'auto', 'hidden', 'visible', 'scroll' |

## 注意事项

1. **宽度控制**：所有容器类型都设置了 `max-width: 100%`，确保不会超出父元素
2. **溢出处理**：默认使用 `overflow-x: auto`，可以根据需要调整
3. **定位上下文**：所有容器都设置了 `position: relative`，为子元素的绝对定位提供参考
4. **响应式设计**：在不同屏幕尺寸下会自动调整内边距
5. **兼容性**：支持现代浏览器，IE11+需要polyfill支持flexbox和grid
