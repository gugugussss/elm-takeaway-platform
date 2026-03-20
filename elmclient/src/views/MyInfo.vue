<template>
  <div class="wrapper">
    <header class="topbar">
      <p>我的</p>
    </header>

    <div class="profile">
      <div class="avatar">{{ avatarText }}</div>
      <div class="profile-right">
        <p class="username">{{ user?.userName || '未登录' }}</p>
        <p class="userid">{{ user?.userId || '' }}</p>
      </div>
    </div>

    <!-- 个人信息部分 -->
    <ul class="userinfob">
      <li @click="toOrders">
        <p><i class="fa fa-file-text-o"></i>我的订单</p>
        <i class="fa fa-angle-right"></i>
      </li>
      <li @click="toAddress">
        <p><i class="fa fa-map-marker"></i>收货地址</p>
        <i class="fa fa-angle-right"></i>
      </li>
      <li @click="toWallet">
        <p><i class="fa fa-credit-card"></i>我的钱包</p>
        <i class="fa fa-angle-right"></i>
      </li>
      <li @click="logOut()">
        <p><i class="fa fa-sign-out"></i>退出登录</p>
        <i class="fa fa-angle-right"></i>
      </li>
      <li>
        <router-link to="/admin/login" class="admin-link">
          <p><i class="fa fa-cog"></i>管理后台</p>
          <i class="fa fa-angle-right"></i>
        </router-link>
      </li>
    </ul>
    <Footer></Footer>
  </div>
</template>

<script>
import Footer from '../components/Footer.vue'

export default {
  name: 'MyInfo',
  data() {
    return {
      user: null
    }
  },
  created() {
    this.user = this.$getSessionStorage('user');
  },
  computed: {
    avatarText() {
      const name = this.user?.userName || '';
      if (name) return String(name).slice(0, 1);
      const uid = this.user?.userId || '';
      return uid ? String(uid).slice(-2) : 'U';
    }
  },

  methods: {
    toOrders() {
      if (!this.user) {
        this.$router.push({ path: '/login', query: { redirect: '/myInfo' } });
        return;
      }
      this.$router.push({ path: '/orderList' });
    },
    toAddress() {
      if (!this.user) {
        this.$router.push({ path: '/login', query: { redirect: '/myInfo' } });
        return;
      }
      this.$router.push({ path: '/userAddress' });
    },
    toWallet() {
      if (!this.user) {
        this.$router.push({ path: '/login', query: { redirect: '/myInfo' } });
        return;
      }
      this.$router.push({ path: '/wallet' });
    },
    // 退出登录 (实际退出操作,依赖响应拦截器)
    logOut() {
      this.$removeSessionStorage('user');
      this.user = null;
      this.$toast('退出成功', 'success');
      this.$router.push('/index');
    }
  },
  components: {
    Footer: Footer
  },
}
</script>

<style scoped="scoped">
/*************** 总容器 ***************/
.wrapper {
  width: 100%;
  height: 100%;
  background-color: #F5F5F5;
}

.wrapper .topbar {
  width: 100%;
  height: 12vw;
  background-color: #6D28D9;
  color: #fff;
  font-size: 4.8vw;
  position: fixed;
  left: 0;
  top: 0;
  z-index: 1000;
  display: flex;
  justify-content: center;
  align-items: center;
}

/*************** profile ***************/
.profile {
  margin-top: 12vw;
  background: linear-gradient(135deg, #6D28D9, #8B5CF6);
  padding: 6vw 4vw;
  display: flex;
  align-items: center;
  color: #fff;
}

.avatar {
  width: 16vw;
  height: 16vw;
  border-radius: 50%;
  background: rgba(255, 255, 255, 0.2);
  display: flex;
  justify-content: center;
  align-items: center;
  font-size: 7vw;
  font-weight: 800;
}

.profile-right {
  margin-left: 4vw;
}
.username {
  font-size: 5vw;
  font-weight: 800;
}
.userid {
  margin-top: 1.5vw;
  font-size: 3.4vw;
  opacity: 0.9;
}

/*************** userinfo ***************/

.wrapper .userinfob {
  width: 100%;
  padding-bottom: 14vw;
}

.wrapper .userinfob li {
  width: 100%;
  height: 12vw;
  box-sizing: border-box;
  padding: 0 4vw;
  margin-top: 2.6vw;
  background-color: #fff;

  display: flex;
  justify-content: space-between;
  align-items: center;

  user-select: none;
  cursor: pointer;
}

.wrapper .userinfob li p {
  font-size: 4.2vw;
  color: #666;
}

.wrapper .userinfob li i {
  /*左右两边的图标样式一样*/
  font-size: 5vw;
  color: #6D28D9;
  margin-right: 3vw;
}

.wrapper .userinfob li .admin-link {
  width: 100%;
  display: flex;
  justify-content: space-between;
  align-items: center;
  text-decoration: none;
  color: inherit;
}

.wrapper .userinfoa {
  width: 100%;
  height: 20vw;
  border: solid 1px #cecece;
  background-color: #fff;
  left: 0;
  bottom: 0;
  display: flex;
  justify-content: space-around;
  align-items: center;
}

.wrapper .userinfoa li {
  /*li本身的尺寸完全由内容撑起*/
  box-sizing: content-box;
  width: 33%;
  border-right: solid #9f9f9f 1px;
  padding: 9px;
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
  color: #999;
  user-select: none;
  cursor: pointer;
}

.wrapper .userinfoa li p {
  font-size: 3.5vw;
}

.wrapper .userinfoa li img {
  width: 12vw;
  height: 12vw;
}
</style>