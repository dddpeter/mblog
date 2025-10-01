<template>
  <div id="app">
    <nav class="navbar">
      <div class="nav-brand">
        <h2>烈焰之雨的Blog</h2>
      </div>
      <div class="nav-links">
        <router-link to="/" class="nav-link">首页</router-link>
        <router-link to="/about" class="nav-link">关于</router-link>
      </div>
    </nav>
    
    <main class="main-content">
      <router-view />
    </main>
  </div>
</template>

<script>
export default {
  name: 'App'
}
</script>

<style>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

body {
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  background-color: var(--bg-primary);
}

#app {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}

.navbar {
  background: linear-gradient(135deg, var(--bg-secondary) 0%, var(--bg-primary) 100%);
  color: var(--text-black);
  padding: 0.5rem 2rem;
  display: flex;
  justify-content: space-between;
  align-items: center;
  box-shadow: var(--shadow-md);
  border-bottom: 3px solid;
  border-image: var(--gradient-rainbow) 1;
  position: relative;
}

.navbar::after {
  content: '';
  position: absolute;
  bottom: -3px;
  left: 0;
  right: 0;
  height: 3px;
  background: var(--gradient-rainbow);
  filter: blur(8px);
  opacity: 0.6;
}

.nav-brand h2 {
  font-size: 1.5rem;
  font-weight: 700;
  background: var(--gradient-rainbow);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  cursor: pointer;
  transition: filter var(--transition-normal);
}

.nav-brand h2:hover {
  filter: drop-shadow(0 0 12px rgba(92, 225, 255, 0.6));
}

.nav-links {
  display: flex;
  gap: 2rem;
}

.nav-link {
  color: var(--text-primary);
  text-decoration: none;
  padding: 0.5rem 1rem;
  border-radius: var(--radius-md);
  transition: all var(--transition-normal);
  font-weight: 500;
  position: relative;
  overflow: hidden;
}

.nav-link::before {
  content: '';
  position: absolute;
  bottom: 0;
  left: 50%;
  width: 0;
  height: 2px;
  background: var(--gradient-rainbow);
  transition: all var(--transition-normal);
  transform: translateX(-50%);
}

.nav-link:hover::before {
  width: 80%;
}

.nav-link:hover {
  background-color: rgba(92, 225, 255, 0.1);
  color: var(--color-primary-light);
  transform: translateY(-2px);
}

.nav-link.router-link-active {
  background: var(--gradient-rainbow);
  color: var(--text-black);
  font-weight: 700;
  box-shadow: var(--shadow-glow-rainbow);
  animation: navPulse 2s ease-in-out infinite;
}

@keyframes navPulse {
  0%, 100% { box-shadow: var(--shadow-glow-blue); }
  50% { box-shadow: var(--shadow-glow-rainbow); }
}

.main-content {
  flex: 1;
  margin: 0 auto;
  width: 100%;
  min-height: calc(100vh - 64px);
}
</style>
