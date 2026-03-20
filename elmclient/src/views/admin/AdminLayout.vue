<template>
  <div class="admin-layout">
    <aside class="sidebar">
      <div class="logo">管理后台</div>
      <nav>
        <router-link to="/admin/business" active-class="active">商家管理</router-link>
      </nav>
      <div class="user-area">
        <div class="user-info">
          <i class="fa fa-user-circle-o"></i>
          <span>{{ adminName }}</span>
        </div>
        <div class="user-actions">
          <button class="btn-user" @click="toUserApp"><i class="fa fa-home"></i> 前往用户端</button>
          <button class="btn-out" @click="logout">退出登录</button>
          <button class="btn-switch" @click="switchToBusiness">切换为商家端</button>
        </div>
      </div>
    </aside>
    <main class="main">
      <router-view />
    </main>
  </div>
</template>

<script>
export default {
  computed: {
    adminName() {
      const admin = sessionStorage.getItem('admin');
      if (admin) {
        try {
          return JSON.parse(admin).adminName || '管理员';
        } catch (e) {
          return '管理员';
        }
      }
      return '管理员';
    }
  },
  methods: {
    toUserApp() {
      this.$router.push('/index');
    },
    logout() {
      sessionStorage.removeItem('admin');
      this.$router.push('/admin/login');
    },
    switchToBusiness() {
      sessionStorage.removeItem('admin');
      this.$router.push('/admin/business-login');
    }
  }
};
</script>

<style scoped>
.admin-layout {
  display: flex;
  min-height: 100vh;
}
.sidebar {
  width: 220px;
  background: #1a1a2e;
  color: #fff;
  display: flex;
  flex-direction: column;
}
.logo {
  padding: 20px;
  font-size: 18px;
  font-weight: bold;
}
.sidebar nav {
  flex: 1;
  padding: 16px 0;
}
.sidebar nav a {
  display: block;
  padding: 12px 20px;
  color: #a0aec0;
  transition: all 0.2s;
}
.sidebar nav a:hover,
.sidebar nav a.active {
  color: #fff;
  background: rgba(255,255,255,0.1);
}
.user-area {
  padding: 16px 20px;
  border-top: 1px solid rgba(255,255,255,0.1);
}
.user-info {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 12px;
  font-size: 14px;
  color: #e2e8f0;
}
.user-info i {
  font-size: 18px;
  color: #94a3b8;
}
.user-actions {
  display: flex;
  flex-direction: column;
  gap: 8px;
}
.user-actions button {
  padding: 8px 12px;
  border: none;
  border-radius: 6px;
  font-size: 13px;
  cursor: pointer;
  transition: background 0.2s;
}
.btn-out {
  background: rgba(239, 68, 68, 0.2);
  color: #fca5a5;
}
.btn-out:hover {
  background: rgba(239, 68, 68, 0.35);
}
.btn-switch {
  background: rgba(74, 144, 226, 0.25);
  color: #93c5fd;
}
.btn-switch:hover {
  background: rgba(74, 144, 226, 0.4);
}
.btn-user {
  background: rgba(34, 197, 94, 0.25);
  color: #86efac;
}
.btn-user:hover {
  background: rgba(34, 197, 94, 0.4);
}
.main {
  flex: 1;
  padding: 24px;
  background: #f5f6fa;
}
</style>
