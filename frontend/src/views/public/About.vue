<template>
  <div class="about">
    <div class="about-content">
      <h1>关于这个应用</h1>
      <p class="description">
        这是一个展示如何将 Vue 3 + Vite 前端与 Spring Boot 后端集成的示例项目。
        采用前后端不分离的架构，前端构建后直接集成到 Spring Boot 的静态资源目录中。
      </p>
      
      <div class="tech-stack">
        <h2>技术栈</h2>
        <div class="tech-grid">
          <div class="tech-item">
            <h3>后端</h3>
            <ul>
              <li>Spring Boot 5.3.19</li>
              <li>Spring Web MVC</li>
              <li>Jetty 服务器</li>
              <li>Jackson JSON 处理</li>
            </ul>
          </div>
          <div class="tech-item">
            <h3>前端</h3>
            <ul>
              <li>Vue 3</li>
              <li>Vue Router 4</li>
              <li>Vite 构建工具</li>
              <li>Axios HTTP 客户端</li>
            </ul>
          </div>
        </div>
      </div>
      
      <div class="features-list">
        <h2>主要特性</h2>
        <ul>
          <li>✅ 前后端不分离架构</li>
          <li>✅ 热重载开发体验</li>
          <li>✅ 现代化 UI 设计</li>
          <li>✅ 响应式布局</li>
          <li>✅ 单页应用路由</li>
          <li>✅ RESTful API 集成</li>
        </ul>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'About'
}
</script>

<style scoped>
.about {
  max-width: 800px;
  margin: 0 auto;
}

.about-content {
  background: var(--bg-card);
  padding: var(--spacing-lg);
  border-radius: var(--radius-lg);
  box-shadow: var(--shadow-md);
  border: 1px solid var(--border-primary);
}

.about-content h1 {
  background: var(--gradient-rainbow);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  margin-bottom: var(--spacing-md);
  font-size: 2.2rem;
  font-weight: 700;
}

.description {
  font-size: 1.1rem;
  line-height: 1.8;
  color: var(--text-primary);
  margin-bottom: var(--spacing-lg);
}

.tech-stack {
  margin-bottom: var(--spacing-lg);
}

.tech-stack h2 {
  color: var(--color-primary);
  margin-bottom: var(--spacing-md);
  font-size: 1.5rem;
  font-weight: 600;
  position: relative;
  padding-bottom: var(--spacing-sm);
}

.tech-stack h2::after {
  content: '';
  position: absolute;
  bottom: 0;
  left: 0;
  width: 60px;
  height: 3px;
  background: var(--gradient-primary);
  border-radius: var(--radius-sm);
}

.tech-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 1.5rem;
}

.tech-item {
  background: linear-gradient(135deg, var(--bg-primary) 0%, var(--bg-secondary) 100%);
  padding: 1.2rem;
  border-radius: var(--radius-md);
  border-left: 5px solid var(--color-primary);
  transition: all var(--transition-normal);
  box-shadow: var(--shadow-sm);
  position: relative;
  overflow: hidden;
}

.tech-item::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: linear-gradient(135deg, transparent 0%, rgba(92, 225, 255, 0.05) 100%);
  opacity: 0;
  transition: opacity var(--transition-normal);
}

.tech-item:hover::before {
  opacity: 1;
}

.tech-item:hover {
  transform: translateX(8px) scale(1.02);
  box-shadow: var(--shadow-glow-rainbow);
  border-left-width: 6px;
  border-left-color: var(--color-secondary);
}

.tech-item h3 {
  background: var(--gradient-primary);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  margin-bottom: var(--spacing-md);
  font-size: 1.2rem;
  font-weight: 700;
  position: relative;
  z-index: 1;
}

.tech-item ul {
  list-style: none;
  padding: 0;
}

.tech-item li {
  padding: 0.3rem 0;
  color: var(--text-primary);
  position: relative;
  padding-left: 1.2rem;
  transition: all var(--transition-fast);
  z-index: 1;
}

.tech-item li:hover {
  color: var(--color-primary-light);
  transform: translateX(3px);
}

.tech-item li::before {
  content: "⚡";
  color: var(--color-accent-yellow);
  font-weight: bold;
  position: absolute;
  left: 0;
  transition: transform var(--transition-fast);
}

.tech-item li:hover::before {
  transform: scale(1.3);
}

.features-list h2 {
  color: var(--color-primary);
  margin-bottom: var(--spacing-md);
  font-size: 1.5rem;
  font-weight: 600;
  position: relative;
  padding-bottom: var(--spacing-sm);
}

.features-list h2::after {
  content: '';
  position: absolute;
  bottom: 0;
  left: 0;
  width: 60px;
  height: 3px;
  background: var(--gradient-secondary);
  border-radius: var(--radius-sm);
}

.features-list ul {
  list-style: none;
  padding: 0;
}

.features-list li {
  padding: var(--spacing-sm) 0;
  font-size: 1.1rem;
  font-weight: 600;
  transition: all var(--transition-fast);
  cursor: pointer;
  position: relative;
  padding-left: 0.5rem;
}

.features-list li:nth-child(1) { color: var(--color-primary-light); }
.features-list li:nth-child(2) { color: var(--color-secondary); }
.features-list li:nth-child(3) { color: var(--color-accent-yellow); }
.features-list li:nth-child(4) { color: var(--color-accent-orange); }
.features-list li:nth-child(5) { color: var(--color-accent-pink); }
.features-list li:nth-child(6) { color: var(--color-accent-purple); }

.features-list li:hover {
  transform: translateX(8px) scale(1.05);
  filter: brightness(1.2);
}

.features-list li::before {
  content: '';
  position: absolute;
  left: -10px;
  top: 50%;
  transform: translateY(-50%);
  width: 0;
  height: 2px;
  background: currentColor;
  transition: width var(--transition-normal);
}

.features-list li:hover::before {
  width: 6px;
}
</style>
