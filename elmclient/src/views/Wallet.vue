<template>
  <div class="wrapper">
    <header class="topbar">
      <Back></Back>
      <p>我的钱包</p>
    </header>

    <div class="balance-card">
      <p class="label">钱包余额（元）</p>
      <p class="amount">¥{{ balanceText }}</p>
    </div>

    <div class="recharge-section">
      <p class="section-title">充值</p>
      <div class="recharge-input">
        <span class="prefix">¥</span>
        <input type="number" v-model.number="rechargeAmount" placeholder="请输入充值金额" min="0" step="0.01">
      </div>
      <div class="quick-amount">
        <span v-for="a in quickAmounts" :key="a" @click="rechargeAmount = a" :class="{ active: rechargeAmount === a }">¥{{ a }}</span>
      </div>
      <button class="btn-recharge" :disabled="!canRecharge || isRecharging" @click="recharge">
        {{ isRecharging ? '充值中...' : '确认充值' }}
      </button>
    </div>

    <p class="tips">提示：演示项目，充值即时到账。钱包余额可用于支付订单。</p>
    <Footer></Footer>
  </div>
</template>

<script>
import Footer from '../components/Footer.vue';
import Back from '../components/Back.vue';

export default {
  name: 'Wallet',
  data() {
    return {
      user: null,
      balance: 0,
      rechargeAmount: null,
      isRecharging: false,
      quickAmounts: [10, 50, 100, 200]
    };
  },
  created() {
    this.user = this.$getSessionStorage('user');
    if (!this.user) {
      this.$router.replace({ path: '/login', query: { redirect: '/wallet' } });
      return;
    }
    this.loadBalance();
  },
  computed: {
    balanceText() {
      const n = Number(this.balance);
      return Number.isFinite(n) ? n.toFixed(2) : '0.00';
    },
    canRecharge() {
      const a = Number(this.rechargeAmount);
      return Number.isFinite(a) && a > 0;
    }
  },
  methods: {
    loadBalance() {
      this.$axios.get('VirtualWalletController/getBalance', {
        params: { userId: this.user.userId }
      }).then(res => {
        this.balance = res.data;
      }).catch(err => {
        console.error(err);
        this.balance = 0;
      });
    },
    recharge() {
      if (!this.canRecharge) return;
      const amount = Number(this.rechargeAmount);
      if (amount <= 0) return;

      this.isRecharging = true;
      const params = {
        userId: String(this.user.userId || '').trim(),
        amount: Number.isFinite(amount) ? amount.toFixed(2) : String(amount)
      };
      this.$axios.post('VirtualWalletController/recharge', this.$qs.stringify(params), {
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' }
      }).then(res => {
        const result = res.data;
        const success = result === 1 || result === '1' || (typeof result === 'number' && result > 0);
        if (success) {
          this.$toast('充值成功', 'success');
          this.rechargeAmount = null;
          this.loadBalance();
        } else {
          this.$toast('充值失败' + (result && typeof result === 'string' ? '：' + result : '，请稍后重试'), 'error');
        }
      }).catch(err => {
        console.error('充值请求失败', err);
        const msg = err?.response?.data;
        this.$toast('充值请求失败' + (msg ? '：' + (typeof msg === 'string' ? msg : '服务器异常') : '，请检查网络或稍后重试'), 'error');
      }).finally(() => {
        this.isRecharging = false;
      });
    }
  },
  components: { Footer, Back }
};
</script>

<style scoped>
.wrapper {
  min-height: 100%;
  background: #f7f7f7;
  padding-bottom: 14vw;
}
.topbar {
  width: 100%;
  height: 12vw;
  background: #6D28D9;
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
.balance-card {
  margin-top: 12vw;
  background: linear-gradient(135deg, #6D28D9, #8B5CF6);
  margin: 12vw 4vw 0;
  padding: 6vw;
  border-radius: 12px;
  color: #fff;
}
.balance-card .label {
  font-size: 3.6vw;
  opacity: 0.9;
}
.balance-card .amount {
  font-size: 8vw;
  font-weight: 800;
  margin-top: 2vw;
}
.recharge-section {
  margin: 4vw;
  background: #fff;
  padding: 4vw;
  border-radius: 10px;
}
.section-title {
  font-size: 4vw;
  color: #333;
  margin-bottom: 3vw;
}
.recharge-input {
  display: flex;
  align-items: center;
  border: 1px solid #ddd;
  border-radius: 8px;
  padding: 2vw 3vw;
  margin-bottom: 3vw;
}
.recharge-input .prefix {
  font-size: 4.5vw;
  color: #666;
  margin-right: 2vw;
}
.recharge-input input {
  flex: 1;
  border: none;
  outline: none;
  font-size: 4.5vw;
}
.quick-amount {
  display: flex;
  gap: 2vw;
  margin-bottom: 4vw;
}
.quick-amount span {
  flex: 1;
  text-align: center;
  padding: 2vw;
  border: 1px solid #ddd;
  border-radius: 8px;
  font-size: 3.6vw;
  color: #666;
  cursor: pointer;
}
.quick-amount span.active {
  border-color: #6D28D9;
  color: #6D28D9;
  background: #f5f0ff;
}
.btn-recharge {
  width: 100%;
  height: 10vw;
  background: #38CA73;
  color: #fff;
  border: none;
  border-radius: 10px;
  font-size: 4vw;
  font-weight: 700;
}
.btn-recharge:disabled {
  opacity: 0.6;
}
.tips {
  margin: 4vw;
  font-size: 3.2vw;
  color: #999;
}
</style>
