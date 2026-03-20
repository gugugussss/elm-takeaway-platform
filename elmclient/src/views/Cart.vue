<template>
  <div class="wrapper">
    <header>
      <Back></Back>
      <p>购物车</p>
    </header>

    <div class="cart-content" v-if="cartGroups.length > 0">
      <!-- 按商家分组展示 -->
      <div class="cart-group" v-for="group in cartGroups" :key="group.business.businessId">
        <div class="cart-group-header">
          <img :src="group.business.businessImg" class="business-avatar" />
          <span class="business-name">{{ group.business.businessName }}</span>
          <span class="business-remark">¥{{ group.business.starPrice }}起送 ¥{{ group.business.deliveryPrice }}配送</span>
        </div>
        <ul class="cart-items">
          <li v-for="item in group.items" :key="item.cartId" class="cart-item">
            <img :src="item.food.foodImg" class="food-img" />
            <div class="cart-item-info">
              <h4>{{ item.food.foodName }}</h4>
              <p class="food-desc">{{ item.food.foodExplain }}</p>
              <div class="cart-item-bottom">
                <span class="food-price">¥{{ item.food.foodPrice }}</span>
                <div class="quantity-control">
                  <i class="fa fa-minus-circle" @click="minus(item)" :class="{ disabled: item.quantity <= 1 }"></i>
                  <span class="qty">{{ item.quantity }}</span>
                  <i class="fa fa-plus-circle" @click="add(item)"></i>
                  <i class="fa fa-trash-o remove-btn" @click="remove(item)" title="删除"></i>
                </div>
              </div>
            </div>
          </li>
        </ul>
        <div class="cart-group-footer">
          <div class="subtotal">
            <span>商品小计</span>
            <span class="price">¥{{ groupSubtotal(group).toFixed(2) }}</span>
          </div>
          <div class="checkout-btn" @click="toCheckout(group)" :class="{ disabled: groupSubtotal(group) < group.business.starPrice }">
            {{ groupSubtotal(group) >= group.business.starPrice ? '去结算' : `还差¥${(group.business.starPrice - groupSubtotal(group)).toFixed(2)}起送` }}
          </div>
        </div>
      </div>
    </div>

    <!-- 空态 -->
    <div class="cart-empty" v-else>
      <i class="fa fa-shopping-cart"></i>
      <p>购物车空空如也</p>
      <p class="empty-tip">去商家逛逛，添加喜欢的商品吧</p>
      <button class="go-shopping" @click="$router.push('/index')">去选购</button>
    </div>

    <Footer></Footer>
  </div>
</template>

<script>
import Back from '../components/Back.vue';
import Footer from '../components/Footer.vue';

export default {
  name: 'Cart',
  components: { Back, Footer },
  data() {
    return {
      user: null,
      cartList: []
    };
  },
  computed: {
    cartGroups() {
      const map = {};
      for (const item of this.cartList) {
        const bid = item.businessId;
        if (!map[bid]) {
          map[bid] = { business: item.business, items: [] };
        }
        map[bid].items.push(item);
      }
      return Object.values(map);
    }
  },
  created() {
    this.user = this.$getSessionStorage('user');
    if (!this.user) {
      this.$router.push({ path: '/login', query: { redirect: '/cart' } });
      return;
    }
    this.loadCart();
  },
  methods: {
    loadCart() {
      this.$axios.post('CartController/listCart', this.$qs.stringify({
        userId: this.user.userId
      })).then(res => {
        this.cartList = res.data || [];
      }).catch(err => console.error(err));
    },
    groupSubtotal(group) {
      return group.items.reduce((sum, item) => sum + item.food.foodPrice * item.quantity, 0);
    },
    add(item) {
      const newQty = item.quantity + 1;
      this.$axios.post('CartController/updateCart', this.$qs.stringify({
        userId: this.user.userId,
        businessId: item.businessId,
        foodId: item.foodId,
        quantity: newQty
      })).then(res => {
        if (res.data === 1) item.quantity = newQty;
      }).catch(err => console.error(err));
    },
    minus(item) {
      if (item.quantity <= 1) {
        this.remove(item);
        return;
      }
      const newQty = item.quantity - 1;
      this.$axios.post('CartController/updateCart', this.$qs.stringify({
        userId: this.user.userId,
        businessId: item.businessId,
        foodId: item.foodId,
        quantity: newQty
      })).then(res => {
        if (res.data === 1) item.quantity = newQty;
      }).catch(err => console.error(err));
    },
    remove(item) {
      this.$axios.post('CartController/removeCart', this.$qs.stringify({
        userId: this.user.userId,
        businessId: item.businessId,
        foodId: item.foodId
      })).then(res => {
        if (res.data === 1) {
          this.cartList = this.cartList.filter(c => !(c.businessId === item.businessId && c.foodId === item.foodId));
          this.$toast('已移除', 'success');
        } else {
          this.$toast('移除失败', 'error');
        }
      }).catch(err => {
        console.error(err);
        this.$toast('操作失败', 'error');
      });
    },
    toCheckout(group) {
      const subtotal = this.groupSubtotal(group);
      if (subtotal < group.business.starPrice) return;
      this.$router.push({
        path: '/orders',
        query: { businessId: group.business.businessId }
      });
    }
  }
};
</script>

<style scoped>
.wrapper {
  min-height: 100%;
  padding-bottom: 18vw;
}

header {
  width: 100%;
  height: 12vw;
  background-color: #6D28D9;
  color: #fff;
  font-size: 4.8vw;
  position: fixed;
  left: 0;
  top: 0;
  z-index: 100;
  display: flex;
  justify-content: center;
  align-items: center;
}

.cart-content {
  margin-top: 12vw;
  padding: 2vw;
}

.cart-group {
  background: #fff;
  border-radius: 8px;
  margin-bottom: 4vw;
  overflow: hidden;
  box-shadow: 0 1px 4px rgba(0,0,0,0.08);
}

.cart-group-header {
  display: flex;
  align-items: center;
  padding: 3vw;
  background: #f8f8f8;
  border-bottom: 1px solid #eee;
}

.business-avatar {
  width: 10vw;
  height: 10vw;
  border-radius: 4px;
  object-fit: cover;
}

.business-name {
  flex: 1;
  margin-left: 3vw;
  font-size: 4vw;
  font-weight: 600;
  color: #333;
}

.business-remark {
  font-size: 2.8vw;
  color: #999;
}

.cart-items {
  padding: 2vw 0;
}

.cart-item {
  display: flex;
  padding: 3vw;
  border-bottom: 1px solid #f0f0f0;
}

.cart-item:last-child {
  border-bottom: none;
}

.food-img {
  width: 18vw;
  height: 18vw;
  border-radius: 6px;
  object-fit: cover;
}

.cart-item-info {
  flex: 1;
  margin-left: 3vw;
  min-width: 0;
}

.cart-item-info h4 {
  font-size: 4vw;
  color: #333;
  margin: 0 0 1vw 0;
}

.food-desc {
  font-size: 2.8vw;
  color: #999;
  margin: 0;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.cart-item-bottom {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-top: 2vw;
}

.food-price {
  font-size: 4vw;
  color: #ff6b00;
  font-weight: 600;
}

.quantity-control {
  display: flex;
  align-items: center;
  gap: 2vw;
}

.quantity-control i {
  font-size: 5.5vw;
  cursor: pointer;
  color: #3190E8;
}

.quantity-control i.disabled {
  color: #ccc;
  cursor: not-allowed;
}

.quantity-control .qty {
  font-size: 3.6vw;
  min-width: 5vw;
  text-align: center;
}

.remove-btn {
  margin-left: 2vw;
  color: #999 !important;
  font-size: 4.5vw !important;
}

.remove-btn:hover {
  color: #e74c3c !important;
}

.cart-group-footer {
  padding: 3vw;
  background: #fafafa;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.subtotal {
  font-size: 3.5vw;
  color: #666;
}

.subtotal .price {
  font-size: 4.5vw;
  color: #ff6b00;
  font-weight: 600;
  margin-left: 2vw;
}

.checkout-btn {
  padding: 2.5vw 6vw;
  background: #38CA73;
  color: #fff;
  font-size: 4vw;
  font-weight: 600;
  border-radius: 6px;
  cursor: pointer;
}

.checkout-btn.disabled {
  background: #ccc;
  cursor: not-allowed;
}

.cart-empty {
  margin-top: 12vw;
  padding: 15vw 5vw;
  text-align: center;
}

.cart-empty .fa-shopping-cart {
  font-size: 20vw;
  color: #ddd;
}

.cart-empty p {
  font-size: 4.5vw;
  color: #999;
  margin: 4vw 0 2vw 0;
}

.empty-tip {
  font-size: 3.5vw !important;
  color: #bbb !important;
}

.go-shopping {
  margin-top: 6vw;
  padding: 3vw 12vw;
  background: #6D28D9;
  color: #fff;
  border: none;
  border-radius: 8px;
  font-size: 4vw;
  cursor: pointer;
}
</style>
