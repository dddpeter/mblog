# Container 组件更新日志

## v2.1.0 - 2025-10-01

### 🐛 Bug 修复
- **修复 margin 导致容器超出父容器宽度的问题**
  - 移除了 `width: 100%` 属性
  - 让容器自动填充可用空间（减去 margin）
  - 不再产生横向滚动条

### 🔧 技术改进
**之前的问题**:
```css
.container {
  width: 100%;  /* 占满父容器 */
  margin: 10px; /* 额外的 margin */
}
/* 总宽度 = 100% + 20px（左右 margin）→ 超出！ */
```

**修复后**:
```css
.container {
  /* 不设置 width，自动填充 */
  margin: 10px;
}
/* 容器宽度 = 父容器宽度 - 20px（左右 margin）✓ */
```

### 📝 Type 默认 Margin 说明
不同类型的容器有不同的默认 margin：

| Type | 默认 Margin | 说明 |
|------|-------------|------|
| 基础容器 | `10px` | 四周都有 margin |
| `page` | `0` | 无 margin，占满整个区域 |
| `section` | `0 0 1rem 0` | 只有底部 margin |
| `modal` | `0` | 无 margin |
| `compact` | `0` | 无 margin |

## v2.0.0 - 2025-10-01

### ✨ 新增功能
- **Margin 控制属性**
  - 预设尺寸：`none`, `xs`, `sm`, `md`, `lg`, `xl`, `default`, `auto`
  - 支持自定义 CSS 值
  - 默认值为 `default`（10px）

- **增强的 Padding 控制**
  - 预设尺寸：`none`, `xs`, `sm`, `md`, `lg`, `xl`
  - 支持自定义 CSS 值

- **增强的背景色控制**
  - 新增 `dark` 预设颜色
  - 支持自定义 CSS 颜色值（十六进制、RGB、HSL）
  - 默认值改为 `transparent`

### 🔄 Breaking Changes
- **背景色默认值变更**
  - 从 `white` 改为 `transparent`
  - 需要白色背景时需显式指定 `background="white"`

- **新增默认 Margin**
  - 所有容器现在默认有 10px 的 margin
  - `page`、`modal`、`compact` 类型会覆盖为 0
  - 如需无 margin 使用 `margin="none"`

## v1.0.0 - 初始版本

### 基础功能
- 容器类型（type）
- 边框控制（bordered）
- 布局类型（layout）
- 溢出控制（overflow）

---

## 迁移指南

### 从 v1.x 升级到 v2.x

#### 1. 背景色变更
```vue
<!-- v1.x（默认白色背景） -->
<Container>内容</Container>

<!-- v2.x（需要显式指定） -->
<Container background="white">内容</Container>
```

#### 2. 处理默认 Margin
```vue
<!-- v2.x 默认有 10px margin -->
<Container>内容</Container>

<!-- 如需无 margin -->
<Container margin="none">内容</Container>

<!-- page/modal/compact 类型自动无 margin -->
<Container type="page">内容</Container>
```

### 从 v2.0 升级到 v2.1

无需修改代码，v2.1 只是修复了 margin 溢出的 bug。

如果你之前遇到横向滚动条问题，升级后会自动解决。

---

## 已知问题

### 无

目前没有已知问题。

---

## 未来计划

### v2.2（计划中）
- [ ] 添加 `gap` 属性（用于 flex/grid 布局）
- [ ] 添加 `align` 属性（快捷对齐）
- [ ] 添加 `shadow` 属性（阴影控制）

### v3.0（考虑中）
- [ ] TypeScript 类型支持
- [ ] 主题系统
- [ ] 响应式属性（不同屏幕尺寸不同样式）

---

**维护者**: 开发团队  
**最后更新**: 2025-10-01

