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
  background: white;
  padding: 2rem;
  border-radius: 10px;
  box-shadow: 0 4px 6px rgba(0,0,0,0.1);
}

.about-content h1 {
  color: #333;
  margin-bottom: 1rem;
  font-size: 2.2rem;
}

.description {
  font-size: 1.1rem;
  line-height: 1.8;
  color: #666;
  margin-bottom: 2rem;
}

.tech-stack {
  margin-bottom: 2rem;
}

.tech-stack h2 {
  color: #333;
  margin-bottom: 1rem;
  font-size: 1.5rem;
}

.tech-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 2rem;
}

.tech-item {
  background: #f8f9fa;
  padding: 1.5rem;
  border-radius: 8px;
  border-left: 4px solid #667eea;
}

.tech-item h3 {
  color: #333;
  margin-bottom: 1rem;
  font-size: 1.2rem;
}

.tech-item ul {
  list-style: none;
  padding: 0;
}

.tech-item li {
  padding: 0.3rem 0;
  color: #666;
  position: relative;
  padding-left: 1.2rem;
}

.tech-item li::before {
  content: "•";
  color: #667eea;
  font-weight: bold;
  position: absolute;
  left: 0;
}

.features-list h2 {
  color: #333;
  margin-bottom: 1rem;
  font-size: 1.5rem;
}

.features-list ul {
  list-style: none;
  padding: 0;
}

.features-list li {
  padding: 0.5rem 0;
  color: #666;
  font-size: 1.1rem;
}
</style>
