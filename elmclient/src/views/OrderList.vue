<template>
  <div class="wrapper">
    <!-- header部分 -->
    <header>
      <Back></Back>
      <p>我的订单</p>
    </header>

    <!-- 筛选栏 -->
    <div class="filters">
      <button :class="{ active: activeFilter === 'all' }" @click="setFilter('all')">
        全部<span class="count">({{ counts.all }})</span>
      </button>
      <button :class="{ active: activeFilter === 0 }" @click="setFilter(0)">
        待支付<span class="count">({{ counts.s0 }})</span>
      </button>
      <button :class="{ active: activeFilter === 1 }" @click="setFilter(1)">
        已支付<span class="count">({{ counts.s1 }})</span>
      </button>
      <button :class="{ active: activeFilter === 2 }" @click="setFilter(2)">
        已取消<span class="count">({{ counts.s2 }})</span>
      </button>
      <button :class="{ active: activeFilter === 3 }" @click="setFilter(3)">
        已完成<span class="count">({{ counts.s3 }})</span>
      </button>

      <button class="refresh" @click="refresh" :disabled="isLoading">
        {{ isLoading ? '刷新中...' : '刷新' }}
      </button>
    </div>

    <div class="state" v-if="loadError">
      <p class="error">{{ loadError }}</p>
      <button class="retry" @click="refresh">重试</button>
    </div>
    <div class="state" v-else-if="isLoading && orderArr.length === 0">
      <p class="muted">正在加载订单...</p>
    </div>
    <div class="state" v-else-if="filteredOrders.length === 0">
      <p class="muted">暂无订单</p>
      <button class="retry" @click="toIndex">去逛逛</button>
    </div>

    <ul class="order" v-else>
      <li v-for="item in filteredOrders" :key="item.orderId">
        <div class="order-info">
          <p>
            {{ item.business.businessName }}
            <span class="state-tag">{{ stateText(item.orderState) }}</span>
            <i class="fa fa-caret-down" @click="detailetShow(item)"></i>
          </p>
          <div class="order-info-right">
            <p>&#165;{{ item.orderTotal }}</p>
          </div>
        </div>
        <div class="order-meta">
          <span>订单号 {{ item.orderId }}</span>
          <span v-if="item.orderDate">下单 {{ item.orderDate }}</span>
        </div>

        <ul class="order-detailet" v-show="item.isShowDetailet">
          <li v-for="odItem in item.list" :key="odItem.foodId">
            <p>{{ odItem.food.foodName }} x {{ odItem.quantity }}</p>
            <p>&#165;{{ (odItem.food.foodPrice * odItem.quantity).toFixed(2) }}</p>
          </li>
          <li>
            <p>配送费</p>
            <p>&#165;{{ item.business.deliveryPrice }}</p>
          </li>
        </ul>

        <div class="actions">
          <template v-if="item.orderState === 0">
            <button class="btn warn" @click="cancel(item.orderId)">取消订单</button>
            <button class="btn primary" @click="toPayment(item.orderId)">去支付</button>
          </template>
          <template v-else-if="item.orderState === 1">
            <button class="btn primary" @click="complete(item.orderId)">确认收货</button>
          </template>
          <template v-else>
            <button class="btn outline" @click="buyAgain(item.businessId)">再来一单</button>
          </template>
        </div>
      </li>
    </ul>

    <!-- 底部菜单部分 -->
    <Footer></Footer>
  </div>
</template>

<script>
import Footer from '../components/Footer.vue';
import Back from '../components/Back.vue';

export default {
  name: 'OrderList',
  data() {
    return {
      orderArr: [],
      user: {},
      activeFilter: 'all',
      isLoading: false,
      loadError: ''
    }
  },
  created() {
    this.user = JSON.parse(window.sessionStorage.getItem('user'));
    // 支持从其它页面带过滤条件（例如支付成功后查看“已支付”）
    const qFilter = this.$route?.query?.filter;
    if (qFilter !== undefined) {
      const n = Number(qFilter);
      this.activeFilter = Number.isFinite(n) ? n : 'all';
    } else {
      // 记住上次筛选（不影响通过 query 显式指定 filter 的情况）
      const saved = window.localStorage.getItem('orderListFilter');
      if (saved !== null && saved !== '') {
        const n = Number(saved);
        this.activeFilter = Number.isFinite(n) ? n : saved;
      }
    }
    this.refresh();
  },
  computed: {
    counts() {
      const c = { all: 0, s0: 0, s1: 0, s2: 0, s3: 0 };
      const arr = this.orderArr || [];
      c.all = arr.length;
      for (const o of arr) {
        if (o.orderState === 0) c.s0++;
        else if (o.orderState === 1) c.s1++;
        else if (o.orderState === 2) c.s2++;
        else if (o.orderState === 3) c.s3++;
      }
      return c;
    },
    filteredOrders() {
      if (this.activeFilter === 'all') return this.orderArr;
      return this.orderArr.filter(o => o.orderState === this.activeFilter);
    }
  },
  methods: {
    setFilter(f) {
      this.activeFilter = f;
      window.localStorage.setItem('orderListFilter', String(f));
    },
    refresh() {
      if (!this.user || !this.user.userId) return;
      this.isLoading = true;
      this.loadError = '';
      this.$axios.post('OrdersController/listOrdersByUserId', this.$qs.stringify({
        userId: this.user.userId
      })).then(response => {
        let result = response.data;
        for (let orders of (result || [])) {
          orders.isShowDetailet = false;
        }
        this.orderArr = (result || []).sort((a, b) => b.orderId - a.orderId);
      }).catch(error => {
        console.error(error);
        this.loadError = '订单加载失败，请稍后重试。'
      }).finally(() => {
        this.isLoading = false;
      });
    },
    detailetShow(orders) {
      orders.isShowDetailet = !orders.isShowDetailet;
    },
    toPayment(orderId) {
      this.$router.push({
        path: '/payment',
        query: { orderId }
      });
    },
    stateText(state) {
      if (state === 0) return '待支付';
      if (state === 1) return '已支付';
      if (state === 2) return '已取消';
      if (state === 3) return '已完成';
      return '未知';
    },
    cancel(orderId) {
      this.$axios.post('OrdersController/cancelOrder', this.$qs.stringify({ orderId }))
        .then(res => {
          if (res.data === 1) {
            this.$toast('订单已取消', 'success');
            this.refresh();
          } else {
            this.$toast('取消失败（订单可能已支付/已取消）', 'error');
          }
        })
        .catch(err => {
          console.error(err);
          this.$toast('取消失败，请稍后重试', 'error');
        });
    },
    complete(orderId) {
      this.$axios.post('OrdersController/completeOrder', this.$qs.stringify({ orderId }))
        .then(res => {
          if (res.data === 1) {
            this.$toast('确认收货成功', 'success');
            this.refresh();
          } else {
            this.$toast('操作失败（订单可能未支付/已完成/已取消）', 'error');
          }
        })
        .catch(err => {
          console.error(err);
          this.$toast('操作失败，请稍后重试', 'error');
        });
    },
    buyAgain(businessId) {
      if (!businessId) return;
      this.$router.push({
        path: '/businessInfo',
        query: { businessId }
      })
    },
    toIndex() {
      this.$router.push({ path: '/index' });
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

/****************** 筛选栏 ******************/
.filters {
  margin-top: 12vw;
  box-sizing: border-box;
  padding: 3vw 4vw 0;
  display: flex;
  gap: 2vw;
  flex-wrap: wrap;
}
.filters button {
  border: 1px solid #ddd;
  background: #fff;
  color: #666;
  border-radius: 999px;
  padding: 1.5vw 3vw;
  font-size: 3.2vw;
}
.filters button.active {
  background: #6D28D9;
  color: #fff;
  border-color: #6D28D9;
}
.count {
  margin-left: 1vw;
  opacity: 0.8;
  font-size: 3vw;
}
.filters .refresh {
  margin-left: auto;
  border-radius: 999px;
}
.filters .refresh:disabled {
  opacity: 0.6;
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

/****************** 订单列表部分 ******************/
.state {
  margin-top: 4vw;
  padding: 6vw 4vw 18vw;
  text-align: center;
  color: #666;
}
.muted {
  color: #999;
}
.error {
  color: #d33;
}
.retry {
  margin-top: 3vw;
  border: 1px solid #ddd;
  background: #fff;
  color: #666;
  border-radius: 8px;
  padding: 2vw 4vw;
  font-size: 3.5vw;
}

.wrapper .order {
  width: 100%;
  padding-bottom: 14vw;
}

.wrapper .order li {
  width: 100%;
}

.wrapper .order li .order-info {
  box-sizing: border-box;
  padding: 2vw 4vw;
  font-size: 4vw;
  color: #666;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.state-tag {
  margin-left: 2vw;
  font-size: 3vw;
  color: #999;
}

.wrapper .order li .order-info .order-info-right {
  display: flex;
}

.order-meta {
  padding: 0 4vw 2vw;
  color: #999;
  font-size: 3vw;
  display: flex;
  justify-content: space-between;
}

.wrapper .order li .order-detailet {
  width: 100%;
}

.wrapper .order li .order-detailet li {
  width: 100%;
  box-sizing: border-box;
  padding: 1vw 4vw;
  color: #666;
  font-size: 3vw;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

/****************** 操作区 ******************/
.actions {
  display: flex;
  justify-content: flex-end;
  gap: 2vw;
  padding: 0 4vw 3vw;
}
.btn {
  border: none;
  border-radius: 6px;
  padding: 2vw 3vw;
  font-size: 3.2vw;
}
.btn.primary {
  background: #38CA73;
  color: #fff;
}
.btn.warn {
  background: #f90;
  color: #fff;
}
.btn.outline {
  background: #fff;
  color: #666;
  border: 1px solid #ddd;
}
</style>
