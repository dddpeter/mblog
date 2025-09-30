<template>
  <div :class="['container', containerClass]">
    <slot></slot>
  </div>
</template>

<script>
export default {
  name: 'Container',
  props: {
    /**
     * 容器类型
     * - 'page': 页面容器（默认）
     * - 'section': 区块容器
     * - 'modal': 模态框容器
     * - 'compact': 紧凑容器
     */
    type: {
      type: String,
      default: 'page',
      validator: (value) => ['page', 'section', 'modal', 'compact'].includes(value)
    },
    /**
     * 是否显示边框
     */
    bordered: {
      type: Boolean,
      default: false
    },
    /**
     * 背景色
     * - 'white': 白色背景（默认）
     * - 'gray': 灰色背景
     * - 'transparent': 透明背景
     */
    background: {
      type: String,
      default: 'white',
      validator: (value) => ['white', 'gray', 'transparent'].includes(value)
    },
    /**
     * 布局类型
     * - 'block': 块级元素（默认）
     * - 'flex': 弹性布局
     * - 'flex-nowrap': 弹性布局不换行
     * - 'grid': 网格布局
     * - 'inline-block': 内联块
     * - 'inline-flex': 内联弹性布局
     */
    layout: {
      type: String,
      default: 'block',
      validator: (value) => ['block', 'flex', 'flex-nowrap', 'grid', 'inline-block', 'inline-flex'].includes(value)
    },
    /**
     * 溢出处理
     * - 'auto': 自动（默认）
     * - 'hidden': 隐藏溢出
     * - 'visible': 显示溢出
     * - 'scroll': 滚动条
     */
    overflow: {
      type: String,
      default: 'auto',
      validator: (value) => ['auto', 'hidden', 'visible', 'scroll'].includes(value)
    }
  },
  computed: {
    containerClass() {
      return {
        [`container--${this.type}`]: true,
        'container--bordered': this.bordered,
        [`container--bg-${this.background}`]: this.background !== 'white',
        [`container--${this.layout}`]: this.layout !== 'block',
        [`container--overflow-${this.overflow}`]: this.overflow !== 'auto'
      }
    }
  }
}
</script>

<style scoped>
.container {
  width: 100%;
  box-sizing: border-box;
  display: block;
  overflow: hidden; /* 防止任何溢出 */
  position: relative;
}

/* 页面容器 - 用于整个页面 */
.container--page {
  margin: 0;
  padding: 1rem;
  background-color: #FFFFFF;
  min-height: calc(100vh - 200px); /* 减去header和footer的高度 */
  max-width: 100%;
  position: relative;
  box-sizing: border-box;
}

/* 区块容器 - 用于页面内的区块 */
.container--section {
  padding: 1.5rem;
  margin: 0 0 1rem 0;
  max-width: 100%;
  position: relative;
}

/* 模态框容器 - 用于模态框内容 */
.container--modal {
  padding: 2rem;
  margin: 0;
  max-width: 100%;
  position: relative;
}

/* 紧凑容器 - 用于列表、表格等 */
.container--compact {
  padding: 1rem;
  margin: 0;
  max-width: 100%;
  position: relative;
}

/* 边框样式 */
.container--bordered {
  border: 1px solid #e9ecef;
  border-radius: 8px;
}

/* 背景色样式 */
.container--bg-gray {
  background-color: #f8f9fa;
}

.container--bg-transparent {
  background-color: transparent;
}

/* 布局工具类 */
.container--flex {
  display: flex;
  flex-wrap: wrap;
}

.container--flex-nowrap {
  display: flex;
  flex-wrap: nowrap;
}

.container--grid {
  display: grid;
}

.container--inline-block {
  display: inline-block;
  width: auto;
}

.container--inline-flex {
  display: inline-flex;
  width: auto;
}

/* 溢出处理 */
.container--overflow-hidden {
  overflow: hidden;
}

.container--overflow-visible {
  overflow: visible;
}

.container--overflow-scroll {
  overflow: scroll;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .container--page {
    padding: 0.5rem;
  }
  
  .container--section {
    padding: 1rem;
  }
  
  .container--modal {
    padding: 1.5rem;
  }
  
  .container--compact {
    padding: 0.75rem;
  }
}

@media (max-width: 480px) {
  .container--page {
    padding: 0.25rem;
  }
  
  .container--section {
    padding: 0.75rem;
  }
  
  .container--modal {
    padding: 1rem;
  }
  
  .container--compact {
    padding: 0.5rem;
  }
}
</style>
