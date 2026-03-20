import { createApp } from 'vue';
import App from './App.vue';
import router from './router';
import 'font-awesome/css/font-awesome.min.css';
import axios from 'axios';
import qs from 'qs';
import {
  getCurDate,
  setSessionStorage,
  getSessionStorage,
  removeSessionStorage,
  setLocalStorage,
  getLocalStorage,
  removeLocalStorage
} from './common.js';
import { showToast } from './utils/toast';

const app = createApp(App);

app.config.productionTip = false;

// 设置axios的基础url部分
axios.defaults.baseURL = 'http://localhost:8080/';

// 全局 Toast（替代 alert/confirm 的无阻塞提示）
app.config.globalProperties.$toast = showToast;

// 将axios挂载到vue实例上，使用时就可以 this.$axios 这样使用了
app.config.globalProperties.$axios = axios;
app.config.globalProperties.$qs = qs;
app.config.globalProperties.$getCurDate = getCurDate;
app.config.globalProperties.$setSessionStorage = setSessionStorage;
app.config.globalProperties.$getSessionStorage = getSessionStorage;
app.config.globalProperties.$removeSessionStorage = removeSessionStorage;
app.config.globalProperties.$setLocalStorage = setLocalStorage;
app.config.globalProperties.$getLocalStorage = getLocalStorage;
app.config.globalProperties.$removeLocalStorage = removeLocalStorage;

router.beforeEach((to, from, next) => {
  // 管理后台路由：不校验用户登录，单独校验 admin / business
  if (to.path.startsWith('/admin')) {
    const admin = sessionStorage.getItem('admin');
    const business = sessionStorage.getItem('business');
    if (to.path === '/admin/login' || to.path === '/admin/business-login') {
      if (to.path === '/admin/login' && admin) next({ path: '/admin/business' });
      else if (to.path === '/admin/business-login' && business) next({ path: '/admin/food' });
      else next();
    } else if (to.path.startsWith('/admin/food')) {
      if (!business) next({ path: '/admin/business-login' });
      else next();
    } else if (to.path.startsWith('/admin')) {
      if (!admin) next({ path: '/admin/login' });
      else next();
    } else {
      next();
    }
    return;
  }
  // 用户端路由
  let user = sessionStorage.getItem('user');
  if (
      to.path !== '/' && to.path !== '/index' && to.path !== '/businessList' && to.path !== '/businessInfo' && to.path !== '/login' && to.path !== '/register'
  ) {
    if (user == null) {
      next({
        path: '/login',
        query: { redirect: to.fullPath },
      });
    } else {
      next();
    }
  } else {
    next();
  }
});

const mountedApp = app.use(router);
mountedApp.mount('#app');

