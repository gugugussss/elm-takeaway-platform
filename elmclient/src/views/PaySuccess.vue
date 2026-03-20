<template>
  <div class="wrapper">

    <!-- header部分 -->
    <header>
      <Back></Back>
      <p>支付成功</p>
    </header>

    <div class="business-logo">
      <img src="../assets/success.png">
    </div>

    <div class="summary">
      <p class="title">订单支付成功</p>
      <p class="desc">感谢你的支持，商家正在为你准备订单</p>
    </div>

    <div class="card" v-if="isLoading">
      <p class="muted">正在加载订单信息...</p>
    </div>

    <div class="card" v-else-if="loadError">
      <p class="error">{{ loadError }}</p>
      <div class="row">
        <button class="btn outline" @click="refresh">重试</button>
      </div>
    </div>

    <div class="card" v-else>
      <div class="line">
        <span class="label">订单号</span>
        <span class="value">{{ orders.orderId }}</span>
      </div>
      <div class="line">
        <span class="label">商家</span>
        <span class="value">{{ orders?.business?.businessName || '-' }}</span>
      </div>
      <div class="line">
        <span class="label">金额</span>
        <span class="value money">¥{{ amountText }}</span>
      </div>
      <div class="line">
        <span class="label">下单时间</span>
        <span class="value">{{ orders.orderDate || '-' }}</span>
      </div>
    </div>

    <!-- 返回首页 -->
    <div class="actions">
      <button class="btn primary" @click="toOrders">查看订单</button>
      <button class="btn secondary" @click="toIndex">返回首页</button>
      <button class="btn outline" @click="toContinue">继续逛逛</button>
    </div>

    <!-- 底部菜单部分 -->
    <Footer></Footer>
  </div>
</template>

<script>
import Footer from '../components/Footer.vue';
import Back from '../components/Back.vue';

export default {
  name: 'PaySuccess',
  data() {
    return {
      orderId: this.$route?.query?.orderId,
      orders: { business: {} },
      isLoading: false,
      loadError: ''
    }
  },
  created() {
    if (!this.orderId) {
      this.loadError = '未获取到订单号，请从订单列表进入查看。'
      return;
    }
    this.refresh();
  },
  methods: {
    refresh() {
      this.isLoading = true;
      this.loadError = '';
      this.$axios.get('OrdersController/getOrdersById', {
        params: { orderId: this.orderId }
      }).then(res => {
        this.orders = res.data || { business: {} };
      }).catch(err => {
        console.error(err);
        this.loadError = '订单信息加载失败，请稍后重试。'
      }).finally(() => {
        this.isLoading = false;
      })
    },
    toIndex() {
      this.$router.push({
        path: '/index'
      });
    },
    toOrders() {
      this.$router.push({
        path: '/orderList',
        query: { filter: 1 }
      });
    },
    toContinue() {
      // BusinessList 依赖 orderTypeId，否则可能为空；继续逛逛直接回首页更稳
      this.$router.push({ path: '/index' });
    }
  },
  computed: {
    amountText() {
      const n = Number(this.orders?.orderTotal ?? 0);
      return Number.isFinite(n) ? n.toFixed(2) : '0.00';
    }
  },

  components: {
    Footer, Back
  }
}
</script>

<style scoped>
/****************** 总容器 ******************/
.wrapper {
  width: 100%;
  height: 100%;
}

/****************** header部分 ******************/
.wrapper header {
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

.wrapper .business-logo {
  width: 100%;
  height: 35vw;
  /*使用上外边距避开header部分*/
  margin-top: 20vw;
  display: flex;
  justify-content: center;
  align-items: center;
}

.wrapper .business-logo img {
  width: 40vw;
  height: 40vw;
  border-radius: 5px;
}

/****************** 文案与卡片 ******************/
.summary {
  box-sizing: border-box;
  padding: 2vw 6vw 0;
  text-align: center;
}
.summary .title {
  font-size: 5vw;
  font-weight: 700;
  color: #333;
}
.summary .desc {
  margin-top: 1.5vw;
  font-size: 3.3vw;
  color: #888;
}

.card {
  margin: 5vw 4vw 0;
  padding: 4vw;
  border-radius: 10px;
  background: #fff;
  border: 1px solid #eee;
}
.line {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 2vw 0;
  font-size: 3.6vw;
}
.label {
  color: #666;
}
.value {
  color: #333;
  max-width: 60%;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  text-align: right;
}
.money {
  color: orangered;
  font-weight: 700;
}
.muted {
  color: #999;
}
.error {
  color: #d33;
}
.row {
  margin-top: 3vw;
}

/****************** 操作按钮 ******************/
.actions {
  width: 100%;
  box-sizing: border-box;
  padding: 5vw 4vw 18vw;
  display: flex;
  flex-direction: column;
  gap: 3vw;
}
.btn {
  width: 100%;
  height: 10vw;
  border: none;
  outline: none;
  border-radius: 8px;
  font-size: 3.8vw;
}
.btn.primary {
  background-color: #38CA73;
  color: #fff;
}
.btn.secondary {
  background-color: #6D28D9;
  color: #fff;
}
.btn.outline {
  background: #fff;
  color: #666;
  border: 1px solid #ddd;
}
</style>