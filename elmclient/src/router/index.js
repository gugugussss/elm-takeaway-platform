import { createRouter, createWebHistory } from 'vue-router';
import Index from '../views/Index.vue';
import BusinessList from '../views/BusinessList.vue';
import BusinessInfo from '../views/BusinessInfo.vue';
import Login from '../views/Login.vue';
import Orders from '../views/Orders.vue';
import UserAddress from '../views/UserAddress.vue';
import Payment from '../views/Payment.vue';
import OrderList from '../views/OrderList.vue';
import AddUserAddress from '../views/AddUserAddress.vue';
import EditUserAddress from '../views/EditUserAddress.vue';
import Register from '../views/Register.vue';
import FirstPage from '../views/FirstPage.vue';
import PaySuccess from '../views/PaySuccess.vue';
import MyInfo from '../views/MyInfo.vue';
import Wallet from '../views/Wallet.vue';
   const routes=[
  {
    path: '/',
    name: 'Home',
    component: FirstPage
  },
  {
    path: '/firstPage',
    name: 'FirstPage',
    component: FirstPage
  },
  {
    path: '/index',
    name: 'Index',
    component: Index
  },
  {
    path: '/businessList',
    name: 'BusinessList',
    component: BusinessList
  },
  {
    path: '/paySuccess',
    name: 'PaySuccess',
    alias: '/PaySuccess',
    component: PaySuccess
  },
  {
    path: '/businessInfo',
    name: 'BusinessInfo',
    component: BusinessInfo
  },
  {
    path: '/login',
    name: 'Login',
    component: Login
  },
  {
    path: '/orders',
    name: 'Orders',
    component: Orders
  },
  {
    path: '/userAddress',
    name: 'UserAddress',
    component: UserAddress
  },
  {
    path: '/payment',
    name: 'Payment',
    component: Payment
  },
  {
    path: '/orderList',
    name: 'OrderList',
    component: OrderList
  },
  {
    path: '/addUserAddress',
    name: 'AddUserAddress',
    component: AddUserAddress
  },
  {
    path: '/editUserAddress',
    name: 'EditUserAddress',
    component: EditUserAddress
  },
 
  {
    path: '/register',
    name: 'Register',
    component: Register
  },
     {
       path: '/myInfo',
       name: 'MyInfo',
       component: MyInfo
     },
     {
       path: '/wallet',
       name: 'Wallet',
       component: Wallet
     },
  {
    path: '/cart',
    name: 'Cart',
    component: () => import('../views/Cart.vue')
  },
  // 管理后台
  {
    path: '/admin/login',
    name: 'AdminLogin',
    component: () => import('../views/admin/AdminLogin.vue')
  },
  {
    path: '/admin/business-login',
    name: 'AdminBusinessLogin',
    component: () => import('../views/admin/AdminBusinessLogin.vue')
  },
  {
    path: '/admin',
    component: () => import('../views/admin/AdminLayout.vue'),
    children: [
      {
        path: '',
        redirect: '/admin/business'
      },
      {
        path: 'business',
        name: 'AdminBusinessList',
        component: () => import('../views/admin/AdminBusinessList.vue')
      },
      {
        path: 'business/add',
        name: 'AdminBusinessAdd',
        component: () => import('../views/admin/AdminBusinessEdit.vue')
      },
      {
        path: 'business/edit/:id',
        name: 'AdminBusinessEdit',
        component: () => import('../views/admin/AdminBusinessEdit.vue')
      }
    ]
  },
  {
    path: '/admin/food',
    component: () => import('../views/admin/AdminBusinessLayout.vue'),
    children: [
      {
        path: '',
        name: 'AdminFoodList',
        component: () => import('../views/admin/AdminFoodList.vue')
      },
      {
        path: 'add',
        name: 'AdminFoodAdd',
        component: () => import('../views/admin/AdminFoodEdit.vue')
      },
      {
        path: 'edit/:id',
        name: 'AdminFoodEdit',
        component: () => import('../views/admin/AdminFoodEdit.vue')
      }
    ]
  }
];

const router = createRouter({
  history: createWebHistory(process.env.BASE_URL),
  routes
});

const originalPush = router.push;
router.push = function push(location) {
  return originalPush.call(this, location).catch(err => err);
};

export default router;
VueRouter.prototype.push = function push(location) {
	return originalPush.call(this, location).catch(err => err)
}
const router = new VueRouter({
	mode: 'history',
	base: process.env.BASE_URL,
	routes
})
export default router*/
