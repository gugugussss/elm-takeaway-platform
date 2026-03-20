<template>
  <div class="admin-layout">
    <aside class="sidebar">
      <div class="logo">{{ businessName }}</div>
      <nav>
        <router-link to="/admin/food" active-class="active">食品管理</router-link>
      </nav>
      <div class="user-area">
        <div class="user-info">
          <i class="fa fa-building-o"></i>
          <span>{{ businessName }}</span>
        </div>
        <p class="user-id">ID: {{ businessId }}</p>
        <div class="user-actions">
          <button class="btn-user" @click="toUserApp"><i class="fa fa-home"></i> 前往用户端</button>
          <button class="btn-out" @click="logout">退出登录</button>
          <button class="btn-switch" @click="switchToAdmin">切换为管理员</button>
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
    business() {
      const s = sessionStorage.getItem('business');
      if (s) {
        try {
          return JSON.parse(s);
        } catch (e) {}
      }
      return null;
    },
    businessName() {
      return this.business ? this.business.businessName : '商家';
    },
    businessId() {
      return this.business ? this.business.businessId : '';
    }
  },
  methods: {
    toUserApp() {
      this.$router.push('/index');
    },
    logout() {
      sessionStorage.removeItem('business');
      this.$router.push('/admin/business-login');
    },
    switchToAdmin() {
      sessionStorage.removeItem('business');
      this.$router.push('/admin/login');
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
  font-size: 14px;
}
.user-info {
  display: flex;
  align-items: center;
  gap: 8px;
  margin-bottom: 4px;
  color: #a0aec0;
}
.user-info i {
  font-size: 18px;
}
.user-id {
  font-size: 12px;
  color: #6b7280;
  margin-bottom: 12px;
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
  transition: all 0.2s;
}
.btn-out {
  background: rgba(231, 76, 60, 0.3);
  color: #e74c3c;
}
.btn-out:hover {
  background: rgba(231, 76, 60, 0.5);
}
.btn-switch {
  background: rgba(74, 144, 226, 0.3);
  color: #4a90e2;
}
.btn-switch:hover {
  background: rgba(74, 144, 226, 0.5);
}
.btn-user {
  background: rgba(34, 197, 94, 0.3);
  color: #22c55e;
}
.btn-user:hover {
  background: rgba(34, 197, 94, 0.5);
}
.main {
  flex: 1;
  padding: 24px;
  background: #f5f6fa;
}
</style>
