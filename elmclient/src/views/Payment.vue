<template>
  <div class="wrapper">

    <!-- header部分 -->
    <header>
      <Back></Back>
      <p>确认支付</p>
    </header>

    <div class="card">
      <div class="row">
        <div class="left">
          <p class="name">{{ orders?.business?.businessName || '订单' }}</p>
          <p class="meta">
            <span class="tag">{{ stateText(orders.orderState) }}</span>
            <span v-if="orders.orderId">订单号 {{ orders.orderId }}</span>
            <span v-if="orders.orderDate">· {{ orders.orderDate }}</span>
          </p>
        </div>
        <div class="right">
          <p class="amount">¥{{ amountText }}</p>
        </div>
      </div>

      <div class="toggle" @click="toggleDetailet">
        <span>订单明细</span>
        <i class="fa" :class="isShowDetailet ? 'fa-angle-up' : 'fa-angle-down'"></i>
      </div>

      <!-- 订单明细部分 -->
      <ul class="order-detailet" v-show="isShowDetailet">
        <li v-for="item in (orders.list || [])" :key="item.foodId">
          <p>{{ item.food.foodName }} x {{ item.quantity }}</p>
          <p>¥{{ (item.food.foodPrice * item.quantity).toFixed(2) }}</p>
        </li>
        <li class="fee">
          <p>配送费</p>
          <p>¥{{ Number(orders?.business?.deliveryPrice ?? 0).toFixed(2) }}</p>
        </li>
      </ul>
    </div>

    <div class="state" v-if="loadError">
      <p class="error">{{ loadError }}</p>
      <button class="btn outline" @click="refresh">重试</button>
    </div>

    <!-- 支付方式部分 -->
    <div class="section-title">选择支付方式</div>
    <ul class="payment-type">
      <li :class="{ active: payWay === 'wallet' }" @click="selectPayWay('wallet')">
        <span class="pay-label"><i class="fa fa-credit-card"></i> 钱包余额</span>
        <span v-if="payWay === 'wallet'" class="wallet-balance">¥{{ walletBalanceText }}</span>
        <i class="fa" :class="payWay === 'wallet' ? 'fa-check-circle' : 'fa-circle-thin'"></i>
      </li>
      <li :class="{ active: payWay === 'alipay' }" @click="payWay = 'alipay'">
        <img src="../assets/alipay.png">
        <i class="fa" :class="payWay === 'alipay' ? 'fa-check-circle' : 'fa-circle-thin'"></i>
      </li>
      <li :class="{ active: payWay === 'wechat' }" @click="payWay = 'wechat'">
        <img src="../assets/wechat.png">
        <i class="fa" :class="payWay === 'wechat' ? 'fa-check-circle' : 'fa-circle-thin'"></i>
      </li>
    </ul>

    <div class="tips">
      <p>提示：本项目为演示支付，点击确认后将直接更新订单状态。</p>
    </div>

    <div class="bottom">
      <button class="btn outline" @click="toOrders">查看订单</button>
      <button class="btn primary" :disabled="!canPay || isPaying || !!loadError" @click="pay">
        {{ payButtonText }}
      </button>
    </div>
  </div>
</template>

<script>
import Back from '../components/Back.vue';
export default {
  name: 'UserPayment',
  components: { Back },
  data() {
    return {
      orderId: this.$route.query.orderId,
      orders: {
        business: {},
        list: []
      },
      isShowDetailet: false,
      isPaying: false,
      isLoading: false,
      loadError: '',
      payWay: 'alipay',
      walletBalance: 0,
    }
  },
  created() {
    this.user = this.$getSessionStorage('user');
    if (!this.orderId) {
      this.$toast('订单ID不存在，请从订单列表进入', 'error');
      this.$router.replace({ path: '/orderList' });
      return;
    }
    this.refresh();
  },
  mounted() {
    //这里的代码是实现：一旦路由到在线支付组件，就不能回到订单确认组件。
    //先将当前url添加到history对象中
    history.pushState(null, null, document.URL);
    //popstate事件能够监听history对象的变化
    window.onpopstate = () => {
      this.$router.replace({ path: '/orderList' });
    }
  },
  unmounted() {
    window.onpopstate = null;
  },
  computed: {
    amountText() {
      const n = Number(this.orders?.orderTotal ?? 0);
      return Number.isFinite(n) ? n.toFixed(2) : '0.00';
    },
    canPay() {
      // 0: 待支付
      return Number(this.orders?.orderState) === 0;
    },
    payButtonText() {
      if (this.isPaying) return '支付中...';
      const s = Number(this.orders?.orderState);
      if (s === 0) return '确认支付';
      if (s === 1) return '已支付';
      if (s === 2) return '已取消';
      if (s === 3) return '已完成';
      return '不可支付';
    },
    walletBalanceText() {
      const n = Number(this.walletBalance);
      return Number.isFinite(n) ? n.toFixed(2) : '0.00';
    }
  },
  methods: {
    refresh() {
      this.isLoading = true;
      this.loadError = '';
      this.$axios.get('OrdersController/getOrdersById', {
        params: { orderId: this.orderId }
      }).then(response => {
        this.orders = response.data || { business: {}, list: [] };
        if (this.user?.userId) this.loadWalletBalance();
      }).catch(error => {
        console.error(error);
        this.loadError = '订单信息加载失败，请稍后重试。';
      }).finally(() => {
        this.isLoading = false;
      });
    },
    loadWalletBalance() {
      if (!this.user?.userId) return;
      this.$axios.get('VirtualWalletController/getBalance', {
        params: { userId: this.user.userId }
      }).then(res => {
        this.walletBalance = res.data;
      }).catch(() => {
        this.walletBalance = 0;
      });
    },
    selectPayWay(way) {
      this.payWay = way;
      if (way === 'wallet') this.loadWalletBalance();
    },
    toggleDetailet() {
      this.isShowDetailet = !this.isShowDetailet;
    },
    stateText(state) {
      const s = Number(state);
      if (s === 0) return '待支付';
      if (s === 1) return '已支付';
      if (s === 2) return '已取消';
      if (s === 3) return '已完成';
      return '未知';
    },
    pay() {
      if (!this.canPay) {
        this.$toast(`当前订单状态为：${this.stateText(this.orders.orderState)}，无法支付`, 'error');
        return;
      }
      const total = Number(this.orders?.orderTotal ?? 0);
      if (this.payWay === 'wallet') {
        if (Number(this.walletBalance) < total) {
          this.$toast('钱包余额不足，请先去充值', 'error');
          return;
        }
      }

      if (this.payWay === 'wallet' && (!this.user || !this.user.userId)) {
        this.$toast('请先登录', 'error');
        return;
      }

      this.isPaying = true;
      if (this.payWay === 'wallet') {
        // 支付前刷新订单状态，确保仍为待支付
        this.$axios.get('OrdersController/getOrdersById', { params: { orderId: this.orderId } }).then(res => {
          const latest = res.data;
          if (latest && Number(latest.orderState) !== 0) {
            this.isPaying = false;
            this.$toast('订单已支付或已取消，已为你刷新', 'info');
            this.refresh();
            return;
          }
          this.doWalletPay();
        }).catch(() => {
          this.isPaying = false;
          this.doWalletPay();
        });
      } else {
        this.doAlipayWechatPay();
      }
    },
    doWalletPay() {
      const params = {
        userId: String(this.user.userId || '').trim(),
        orderId: this.orderId
      };
      this.$axios.post('VirtualWalletController/payOrder', this.$qs.stringify(params), {
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' }
      }).then(response => {
        const result = response.data;
        const success = result === 1 || result === '1' || (typeof result === 'number' && result > 0);
        if (success) {
          this.$router.replace({
            path: '/paySuccess',
            query: { orderId: this.orderId }
          });
        } else if (result === -1 || result === '-1') {
          this.$toast('钱包余额不足，请先去充值', 'error');
          this.loadWalletBalance();
        } else {
          let msg = (result && typeof result === 'string') ? result : (result === 0 || result === '0' ? '请刷新订单后重试（订单可能已支付）' : '，已为你刷新');
          this.$toast('支付失败：' + msg, 'error');
          this.refresh();
        }
      }).catch(error => {
        console.error('支付请求失败', error);
        const msg = error?.response?.data;
        this.$toast('支付请求失败' + (msg && typeof msg === 'string' ? '：' + msg : '，请稍后重试'), 'error');
      }).finally(() => {
        this.isPaying = false;
      });
    },
    doAlipayWechatPay() {
      this.$axios.post('OrdersController/OrderPaymentById', this.$qs.stringify({
        orderId: this.orderId
      })).then(response => {
        const result = response.data;
        if (result === 1) {
          this.$router.replace({
            path: '/paySuccess',
            query: { orderId: this.orderId }
          });
        } else {
          this.$toast('支付失败（订单状态可能已变化），已为你刷新订单状态', 'error');
          this.refresh();
        }
      }).catch(error => {
        console.error('支付请求失败', error);
        this.$toast('支付请求失败，请稍后重试', 'error');
      }).finally(() => {
        this.isPaying = false;
      });
    },
    toOrders() {
      this.$router.push({ path: '/orderList' });
    }
  },
}
</script>

<style scoped>
/****************** 总容器 ******************/
.wrapper {
  width: 100%;
  height: 100%;
  background: #f7f7f7;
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

/****************** 卡片与状态 ******************/
.card {
  margin-top: 12vw;
  background: #fff;
  border-bottom: 1px solid #eee;
  padding: 4vw;
}

.row {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.name {
  font-size: 4.6vw;
  font-weight: 700;
  color: #333;
}

.meta {
  margin-top: 1.5vw;
  font-size: 3.2vw;
  color: #999;
  display: flex;
  gap: 2vw;
  flex-wrap: wrap;
}

.tag {
  background: #f1f1f1;
  border-radius: 999px;
  padding: 0.6vw 2vw;
  font-size: 3vw;
  color: #666;
}

.amount {
  font-size: 5vw;
  font-weight: 800;
  color: orangered;
}

.toggle {
  margin-top: 3vw;
  padding-top: 3vw;
  border-top: 1px dashed #eee;
  display: flex;
  justify-content: space-between;
  align-items: center;
  color: #666;
  user-select: none;
  cursor: pointer;
}

/****************** 订单明细部分 ******************/
.wrapper .order-detailet {
  width: 100%;
  margin-top: 2vw;
}

.wrapper .order-detailet li {
  width: 100%;
  box-sizing: border-box;
  padding: 2vw 0;

  display: flex;
  justify-content: space-between;
  align-items: center;
}

.wrapper .order-detailet li p {
  font-size: 3.4vw;
  color: #666;
}

/****************** 加载/错误状态 ******************/
.state {
  margin: 3vw 4vw 0;
  background: #fff;
  border: 1px solid #eee;
  border-radius: 10px;
  padding: 4vw;
  text-align: center;
}
.error {
  color: #d33;
  font-size: 3.6vw;
}

/****************** 支付方式部分 ******************/
.section-title {
  margin: 3vw 4vw 0;
  font-size: 3.6vw;
  color: #666;
}
.wrapper .payment-type {
  width: 100%;
  margin-top: 2vw;
}

.wrapper .payment-type li {
  width: 100%;
  box-sizing: border-box;
  padding: 4vw;
  background: #fff;
  border-top: 1px solid #eee;

  display: flex;
  justify-content: space-between;
  align-items: center;
  color: #666;
}
.wrapper .payment-type li.active {
  background: #faf7ff;
}

.wrapper .payment-type li img {
  width: 33vw;
  height: 8.9vw;
}

.wrapper .payment-type li .pay-label {
  font-size: 4vw;
  color: #333;
}

.wrapper .payment-type li .wallet-balance {
  font-size: 3.6vw;
  color: #38CA73;
  font-weight: 600;
}

.wrapper .payment-type li .fa-check-circle {
  font-size: 5vw;
  color: #38CA73;
}

.wrapper .payment-type li .pay-label {
  font-size: 4vw;
  display: flex;
  align-items: center;
  gap: 2vw;
}
.wrapper .payment-type li .pay-label i {
  font-size: 5vw;
  color: #6D28D9;
}
.wrapper .payment-type li .wallet-balance {
  font-size: 3.6vw;
  color: #38CA73;
  margin-right: 2vw;
}

.tips {
  margin: 3vw 4vw 0;
  color: #999;
  font-size: 3.2vw;
}

/****************** 底部按钮区 ******************/
.bottom {
  position: fixed;
  left: 0;
  bottom: 0;
  width: 100%;
  box-sizing: border-box;
  padding: 3vw 4vw;
  background: #fff;
  border-top: 1px solid #eee;
  display: flex;
  gap: 3vw;
}
.btn {
  height: 10vw;
  border: none;
  outline: none;
  border-radius: 10px;
  font-size: 3.8vw;
  flex: 1;
}
.btn.primary {
  background: #38CA73;
  color: #fff;
}
.btn.outline {
  background: #fff;
  color: #666;
  border: 1px solid #ddd;
}
.btn:disabled {
  opacity: 0.6;
}
</style>