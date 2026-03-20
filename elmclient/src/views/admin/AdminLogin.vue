<template>
  <div class="admin-login-page">
    <div class="login-box">
      <h1>管理后台</h1>
      <form @submit.prevent="handleLogin">
        <div class="form-item">
          <input v-model="adminName" type="text" placeholder="管理员账号" required />
        </div>
        <div class="form-item">
          <input v-model="password" type="password" placeholder="密码" required />
        </div>
        <p v-if="error" class="error">{{ error }}</p>
        <button type="submit" :disabled="loading">登录</button>
      </form>
      <div class="links">
        <router-link to="/index" class="link-user"><i class="fa fa-home"></i> 前往用户端</router-link>
        <router-link to="/admin/business-login" class="link-tip">商家登录</router-link>
      </div>
    </div>
  </div>
</template>

<script>
import { adminApi } from '../../api/admin';

export default {
  data() {
    return {
      adminName: '',
      password: '',
      error: '',
      loading: false
    };
  },
  methods: {
    async handleLogin() {
      this.error = '';
      this.loading = true;
      try {
        const res = await adminApi.login(this.adminName, this.password);
        const admin = res.data;
        if (admin && admin.adminId) {
          sessionStorage.setItem('admin', JSON.stringify(admin));
          this.$router.push('/admin/business');
        } else {
          this.error = '账号或密码错误';
        }
      } catch (e) {
        this.error = '登录失败，请重试';
      } finally {
        this.loading = false;
      }
    }
  }
};
</script>

<style scoped>
.admin-login-page {
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  background: linear-gradient(135deg, #1a1a2e 0%, #16213e 100%);
}
.login-box {
  width: 320px;
  padding: 40px;
  background: #fff;
  border-radius: 12px;
  box-shadow: 0 10px 40px rgba(0,0,0,0.2);
}
.login-box h1 {
  text-align: center;
  margin-bottom: 30px;
  color: #333;
  font-size: 24px;
}
.form-item {
  margin-bottom: 16px;
}
.form-item input {
  width: 100%;
  padding: 12px 16px;
  border: 1px solid #ddd;
  border-radius: 8px;
  font-size: 14px;
}
.form-item input:focus {
  outline: none;
  border-color: #4a90e2;
}
.error {
  color: #e74c3c;
  font-size: 12px;
  margin-bottom: 12px;
}
button {
  width: 100%;
  padding: 12px;
  background: #4a90e2;
  color: #fff;
  border: none;
  border-radius: 8px;
  font-size: 16px;
  cursor: pointer;
}
button:hover:not(:disabled) {
  background: #357abd;
}
button:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}
.links {
  margin-top: 20px;
  text-align: center;
  display: flex;
  flex-direction: column;
  gap: 12px;
}
.links a {
  text-decoration: none;
}
.link-user {
  color: #22c55e !important;
  font-size: 14px;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
}
.link-user:hover {
  color: #16a34a !important;
}
.link-tip {
  color: #4a90e2 !important;
  font-size: 14px;
}
.link-tip:hover {
  color: #357abd !important;
}
</style>
