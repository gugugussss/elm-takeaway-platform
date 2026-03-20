<template>
  <div class="wrapper">
    <!-- header部分 -->
    <header>
      <Back></Back>
      <p>地址管理</p>
    </header>
    <!-- 地址列表部分 -->
    <ul class="addresslist">
      <li v-for="item in deliveryAddressArr" :key="item">
        <div class="addresslist-left" @click="setDeliveryAddress(item)">
          <h3>{{ item.contactName }}{{ peopleSexFilter(item.contactSex) }} {{ item.contactTel }}
          </h3>
          <p>{{ item.address }}</p>
        </div>
        <div class="addresslist-right">
          <i class="fa fa-edit" @click="editUserAddress(item.daId)"></i>
          <i class="fa fa-remove" @click="removeUserAddress(item.daId)"></i>
        </div>
      </li>
    </ul>
    <!-- 新增地址部分 -->
    <div class="addbtn" @click="toAddUserAddress">
      <i class="fa fa-plus-circle"></i>
      <p>新增收货地址</p>
    </div>
    <!-- 底部菜单部分 -->
    <Footer></Footer>
  </div>
</template>
<script>
import Footer from '../components/Footer.vue';
import Back from '../components/Back.vue';

export default {
  name: 'UserAddress',
  data() {
    return {
      businessId: this.$route.query.businessId,
      user: {},
      deliveryAddressArr: []
    }
  },
  created() {
    this.user = this.$getSessionStorage('user');

    this.listDeliveryAddressByUserId();
  },
  components: {
    Footer, Back
  },

  methods: {
    // 性别过滤器：根据数值返回对应的性别文本
    peopleSexFilter(value) {
      return value === 1 ? '先生' : '女士';
    },

    // 查询用户的送货地址列表
    listDeliveryAddressByUserId() {
      this.$axios.post(
          'DeliveryAddressController/listDeliveryAddressByUserId',
          this.$qs.stringify({userId: this.user.userId})
      )
          .then(response => {
            this.deliveryAddressArr = response.data;
          })
          .catch(error => {
            console.error('获取送货地址失败:', error);
          });
    },

    // 设置默认送货地址并跳转到订单页
    setDeliveryAddress(deliveryAddress) {
      this.$setLocalStorage(this.user.userId, deliveryAddress);
      this.$router.push({
        path: '/orders',
        query: {businessId: this.businessId}
      });
    },

    // 跳转到添加用户地址页面
    toAddUserAddress() {
      this.$router.push({
        path: '/addUserAddress',
        query: {businessId: this.businessId}
      });
    },

    // 跳转到编辑用户地址页面
    editUserAddress(daId) {
      this.$router.push({
        path: '/editUserAddress',
        query: {
          businessId: this.businessId,
          daId: daId
        }
      });
    },

    // 删除用户地址
    removeUserAddress(daId) {
      this.$axios.post(
          'DeliveryAddressController/removeDeliveryAddress',
          this.$qs.stringify({daId: daId})
      )
          .then(response => {
            if (response.data > 0) {
              const deliveryAddress = this.$getLocalStorage(this.user.userId);
              if (deliveryAddress?.daId === daId) {
                this.$removeLocalStorage(this.user.userId);
              }
              this.listDeliveryAddressByUserId();
              this.$toast('已删除', 'success');
            } else {
              this.$toast('删除地址失败！', 'error');
            }
          })
          .catch(error => {
            console.error('删除地址失败:', error);
          });
    }
  }
}
</script>
<style scoped>
/*************** 总容器 ***************/
.wrapper {
  width: 100%;
  height: 100%;
  background-color: #F5F5F5;
}

/*************** header ***************/
.wrapper header {
  width: 100%;
  height: 12vw;
  background-color: #6D28D9;
  display: flex;
  justify-content: space-around;
  align-items: center;
  color: #fff;
  font-size: 4.8vw;
  position: fixed;
  left: 0;
  top: 0;
  /*保证在最上层*/
  z-index: 1000;
}

/*************** addresslist ***************/
.wrapper .addresslist {
  width: 100%;
  margin-top: 12vw;
  background-color: #fff;
}

.wrapper .addresslist li {
  width: 100%;
  box-sizing: border-box;
  border-bottom: solid 1px #DDD;
  padding: 3vw;
  display: flex;
}

.wrapper .addresslist li .addresslist-left {
  flex: 5;
  /*左边这块区域是可以点击的*/
  user-select: none;
  cursor: pointer;
}

.wrapper .addresslist li .addresslist-left h3 {
  font-size: 4.6vw;
  font-weight: 300;
  color: #666;
}

.wrapper .addresslist li .addresslist-left p {
  font-size: 4vw;
  color: #666;
}

.wrapper .addresslist li .addresslist-right {
  flex: 1;
  font-size: 5.6vw;
  color: #999;
  cursor: pointer;
  display: flex;
  justify-content: space-around;
  align-items: center;
}

/*************** 新增地址部分 ***************/
.wrapper .addbtn {
  width: 100%;
  height: 14vw;
  border-top: solid 1px #DDD;
  border-bottom: solid 1px #DDD;
  background-color: #fff;
  margin-top: 4vw;
  display: flex;
  justify-content: center;
  align-items: center;
  font-size: 4.5vw;
  color: #0097FF;
  user-select: none;
  cursor: pointer;
}

.wrapper .addbtn p {
  margin-left: 2vw;
}
</style>
