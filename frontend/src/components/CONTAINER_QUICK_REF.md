# Container 组件快速参考

## 🚀 快速开始

```vue
<template>
  <!-- 基础用法 -->
  <Container>内容</Container>
  
  <!-- 白色背景 + 大内边距 -->
  <Container background="white" padding="lg">
    内容
  </Container>
</template>

<script>
import Container from '@/components/Container.vue'

export default {
  components: { Container }
}
</script>
```

## 📋 属性速查

### background（背景色）
| 值 | 说明 | 颜色值 |
|----|------|--------|
| `transparent` | 透明（**默认**） | - |
| `white` | 白色 | `white` |
| `gray` | 灰色 | `#f8f9fa` |
| `dark` | 深色 | `#2f3136` |
| 自定义 | CSS 颜色值 | `#f0f0f0`, `rgba(...)` |

### padding（内边距）⭐
| 值 | 尺寸 | px 值 |
|----|------|-------|
| `none` | 无 | 0px |
| `xs` | 超小 | 4px |
| `sm` | 小 | 8px |
| `md` | 中等 | 16px |
| `lg` | 大 | 24px |
| `xl` | 超大 | 32px |
| 自定义 | CSS 值 | `20px`, `1.5rem` |

### margin（外边距）⭐ 新增
| 值 | 尺寸 | px 值 |
|----|------|-------|
| `default` | 默认（**默认值**） | **10px** |
| `none` | 无 | 0px |
| `xs` | 超小 | 4px |
| `sm` | 小 | 8px |
| `md` | 中等 | 16px |
| `lg` | 大 | 24px |
| `xl` | 超大 | 32px |
| `auto` | 自动居中 | `0 auto` |
| 自定义 | CSS 值 | `20px`, `1.5rem` |

### type（容器类型）
- `page`: 页面容器（默认 padding: 1rem）
- `section`: 区块容器（默认 padding: 1.5rem）
- `modal`: 模态框容器（默认 padding: 2rem）
- `compact`: 紧凑容器（默认 padding: 1rem）

### 其他属性
- `bordered`: 显示边框（`true`/`false`）
- `layout`: 布局（`block`/`flex`/`grid`）
- `overflow`: 溢出（`auto`/`hidden`/`visible`/`scroll`）

## ⚡ 重要变更

### margin 默认值
所有 Container 组件现在**默认有 10px 的外边距**。

```vue
<!-- 默认有 10px margin -->
<Container>内容</Container>

<!-- 如需无 margin -->
<Container margin="none">内容</Container>

<!-- 自动居中 -->
<Container margin="auto">内容</Container>
```

## 💡 常用组合

```vue
<!-- 卡片样式 -->
<Container background="white" padding="lg" bordered>
  卡片内容
</Container>

<!-- 紧凑列表 -->
<Container background="gray" padding="sm">
  列表内容
</Container>

<!-- 无内外边距图片容器 -->
<Container padding="none" margin="none" overflow="hidden">
  <img src="..." />
</Container>

<!-- 居中容器 -->
<Container margin="auto" style="max-width: 1200px;">
  居中内容
</Container>

<!-- 提示框 -->
<Container background="rgba(13, 110, 253, 0.1)" padding="md">
  提示信息
</Container>
```

## ⚠️ 重要变更

**默认背景色已改为 `transparent`**

```vue
<!-- 旧版本（默认白色） -->
<Container>内容</Container>

<!-- 新版本（默认透明） -->
<Container>内容</Container>

<!-- 如需白色背景，请显式指定 -->
<Container background="white">内容</Container>
```

## 📖 完整文档

查看 `CONTAINER_GUIDE.md` 获取完整使用指南。

