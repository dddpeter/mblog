# Container 组件使用指南

## 📦 组件说明

`Container` 是一个灵活的布局容器组件，提供了丰富的配置选项。

## 🎯 主要改进

### 1. 背景色控制 ✅
- **默认值改为透明**：现在默认是 `transparent`（无背景色）
- **支持预设颜色**：`transparent`、`white`、`gray`、`dark`
- **支持自定义颜色**：可以传入任何有效的 CSS 颜色值

### 2. Padding 控制 ✅
- **预设尺寸**：`none`、`xs`、`sm`、`md`、`lg`、`xl`
- **自定义值**：可以传入任何有效的 CSS padding 值
- **优先级**：padding 属性会覆盖 type 的默认 padding

### 3. Margin 控制 ✅ 新增
- **默认 margin 为 10px**：基础容器有默认外边距
- **type 会覆盖默认 margin**：`page`、`modal`、`compact` 类型无外边距
- **预设尺寸**：`none`、`xs`、`sm`、`md`、`lg`、`xl`、`default`、`auto`
- **自定义值**：可以传入任何有效的 CSS margin 值
- **不会溢出父容器**：移除了固定宽度，自动适应可用空间

## 📝 Props 属性

### type (容器类型)
- `page`: 页面容器（默认）
- `section`: 区块容器
- `modal`: 模态框容器
- `compact`: 紧凑容器

### background (背景色) - **新增自定义支持**
**预设值**:
- `transparent`: 透明背景（**默认**）
- `white`: 白色背景
- `gray`: 灰色背景 (#f8f9fa)
- `dark`: 深色背景 (#2f3136)

**自定义值**:
- 十六进制：`#f0f0f0`
- RGB/RGBA：`rgb(255, 255, 255)`, `rgba(0, 0, 0, 0.5)`
- HSL/HSLA：`hsl(0, 0%, 100%)`, `hsla(0, 0%, 0%, 0.5)`

### padding (内边距) - **新增属性** ⭐
**预设尺寸**:
- `none`: 无内边距（0）
- `xs`: 超小（0.25rem / 4px）
- `sm`: 小（0.5rem / 8px）
- `md`: 中等（1rem / 16px）
- `lg`: 大（1.5rem / 24px）
- `xl`: 超大（2rem / 32px）

**自定义值**:
- 像素：`20px`, `30px`
- rem：`1.5rem`, `2.5rem`
- em：`1em`, `2em`
- 百分比：`5%`
- 多值：`10px 20px`, `1rem 2rem 1rem 2rem`

### 其他属性
- `bordered`: 是否显示边框（Boolean）
- `layout`: 布局类型（`block`、`flex`、`flex-nowrap`、`grid`等）
- `overflow`: 溢出处理（`auto`、`hidden`、`visible`、`scroll`）

## 🚀 使用示例

### 基础使用

```vue
<template>
  <!-- 默认：透明背景，type 决定 padding -->
  <Container>
    <h1>内容</h1>
  </Container>
</template>
```

### 预设背景色

```vue
<template>
  <!-- 白色背景 -->
  <Container background="white">
    <p>白色背景内容</p>
  </Container>
  
  <!-- 灰色背景 -->
  <Container background="gray">
    <p>灰色背景内容</p>
  </Container>
  
  <!-- 深色背景 -->
  <Container background="dark">
    <p style="color: white;">深色背景内容</p>
  </Container>
  
  <!-- 透明背景（默认） -->
  <Container>
    <p>透明背景内容</p>
  </Container>
</template>
```

### 自定义背景色

```vue
<template>
  <!-- 十六进制颜色 -->
  <Container background="#e3f2fd">
    <p>浅蓝色背景</p>
  </Container>
  
  <!-- RGBA 半透明 -->
  <Container background="rgba(255, 0, 0, 0.1)">
    <p>半透明红色背景</p>
  </Container>
  
  <!-- HSL 颜色 -->
  <Container background="hsl(120, 100%, 95%)">
    <p>浅绿色背景</p>
  </Container>
</template>
```

### Padding 控制

```vue
<template>
  <!-- 无内边距 -->
  <Container padding="none">
    <p>没有内边距</p>
  </Container>
  
  <!-- 预设尺寸 -->
  <Container padding="xs">
    <p>超小内边距（4px）</p>
  </Container>
  
  <Container padding="sm">
    <p>小内边距（8px）</p>
  </Container>
  
  <Container padding="md">
    <p>中等内边距（16px）</p>
  </Container>
  
  <Container padding="lg">
    <p>大内边距（24px）</p>
  </Container>
  
  <Container padding="xl">
    <p>超大内边距（32px）</p>
  </Container>
  
  <!-- 自定义值 -->
  <Container padding="50px">
    <p>自定义 50px 内边距</p>
  </Container>
  
  <Container padding="2rem 3rem">
    <p>上下 2rem，左右 3rem</p>
  </Container>
</template>
```

### 组合使用

```vue
<template>
  <!-- 白色背景 + 大内边距 + 边框 -->
  <Container 
    background="white" 
    padding="lg" 
    bordered
  >
    <h2>标题</h2>
    <p>内容</p>
  </Container>
  
  <!-- 自定义背景 + 自定义 padding + 弹性布局 -->
  <Container 
    background="#f0f4f8"
    padding="20px 30px"
    layout="flex"
  >
    <div>项目 1</div>
    <div>项目 2</div>
  </Container>
  
  <!-- 深色背景 + 无内边距 + 隐藏溢出 -->
  <Container 
    background="dark"
    padding="none"
    overflow="hidden"
  >
    <img src="image.jpg" alt="图片" />
  </Container>
</template>
```

### 实际应用场景

#### 卡片容器
```vue
<Container 
  type="section"
  background="white"
  padding="lg"
  bordered
>
  <h3>卡片标题</h3>
  <p>卡片内容...</p>
</Container>
```

#### 页面主容器
```vue
<Container type="page">
  <!-- 页面内容 -->
</Container>
```

#### 紧凑列表容器
```vue
<Container 
  type="compact"
  background="gray"
  padding="sm"
>
  <ul>
    <li>列表项 1</li>
    <li>列表项 2</li>
  </ul>
</Container>
```

#### 图片容器（无 padding）
```vue
<Container 
  padding="none"
  overflow="hidden"
  bordered
>
  <img src="image.jpg" style="width: 100%;" />
</Container>
```

#### 彩色提示框
```vue
<!-- 蓝色提示 -->
<Container 
  background="rgba(13, 110, 253, 0.1)"
  padding="md"
  bordered
>
  <i class="fas fa-info-circle"></i>
  <span>这是一条提示信息</span>
</Container>

<!-- 黄色警告 -->
<Container 
  background="rgba(255, 193, 7, 0.1)"
  padding="md"
  bordered
>
  <i class="fas fa-exclamation-triangle"></i>
  <span>这是一条警告信息</span>
</Container>

<!-- 绿色成功 -->
<Container 
  background="rgba(25, 135, 84, 0.1)"
  padding="md"
  bordered
>
  <i class="fas fa-check-circle"></i>
  <span>操作成功！</span>
</Container>
```

## 🎨 样式优先级

1. **自定义 padding** > 预设 padding > type 默认 padding
2. **自定义 background** > 预设 background > 默认透明

## 💡 最佳实践

### 1. 使用预设值
预设值会生成 CSS 类，性能更好：
```vue
<!-- 推荐 -->
<Container background="white" padding="lg" />

<!-- 也可以，但稍慢 -->
<Container background="#ffffff" padding="1.5rem" />
```

### 2. 合理使用 padding
```vue
<!-- 紧凑布局 -->
<Container padding="sm">...</Container>

<!-- 普通布局 -->
<Container padding="md">...</Container>

<!-- 宽松布局 -->
<Container padding="lg">...</Container>

<!-- 无内边距（如图片容器） -->
<Container padding="none">...</Container>
```

### 3. 背景色与内容对比度
```vue
<!-- 深色背景，浅色文字 -->
<Container background="dark">
  <p style="color: white;">浅色文字</p>
</Container>

<!-- 浅色背景，深色文字 -->
<Container background="gray">
  <p style="color: #212529;">深色文字</p>
</Container>
```

### 4. 响应式设计
Container 组件已内置响应式设计，会在移动端自动调整 padding。

## 📊 尺寸对照表

| 预设值 | rem 值 | px 值（基于 16px） |
|--------|--------|-------------------|
| none   | 0      | 0px               |
| xs     | 0.25   | 4px               |
| sm     | 0.5    | 8px               |
| md     | 1      | 16px              |
| lg     | 1.5    | 24px              |
| xl     | 2      | 32px              |

## 🔧 迁移指南

### 从旧版本迁移

如果你的代码使用了默认的白色背景，现在需要显式指定：

**旧代码**:
```vue
<Container>内容</Container>
<!-- 之前默认是白色背景 -->
```

**新代码**:
```vue
<Container background="white">内容</Container>
<!-- 现在需要显式指定白色背景 -->

<!-- 或者使用新的默认透明背景 -->
<Container>内容</Container>
<!-- 现在默认是透明背景 -->
```

## 🐛 常见问题

### Q: 为什么我的背景色没有生效？
A: 检查颜色值格式是否正确，必须是有效的 CSS 颜色值。

### Q: padding 属性和 type 属性的 padding 冲突吗？
A: padding 属性会覆盖 type 的默认 padding。使用 `padding="none"` 可以完全移除内边距。

### Q: 可以同时使用多个背景色吗？
A: 不可以，background 属性只能设置一个值。如需复杂背景，请使用自定义 CSS。

## 📚 相关文档

- Vue 组件文档: https://vuejs.org/guide/components/
- CSS 颜色值: https://developer.mozilla.org/en-US/docs/Web/CSS/color_value
- CSS padding: https://developer.mozilla.org/en-US/docs/Web/CSS/padding

---

**更新日期**: 2025-10-01  
**版本**: 2.0.0  
**维护者**: 开发团队

