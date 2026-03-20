<template>
	<ul class="footer">
		<li @click="toIndex">
			<i class="fa fa-home"></i>
			<p>首页</p>
		</li>
		<li @click="toCart" class="cart-tab">
			<i class="fa fa-shopping-cart"></i>
			<span class="cart-badge" v-show="cartTotal > 0">{{ cartTotal > 99 ? '99+' : cartTotal }}</span>
			<p>购物车</p>
		</li>
		<li @click="toOrderList">
			<i class="fa fa-file-text-o"></i>
			<p>订单</p>
		</li>
		<li @click="toMyInfo">
			<i class="fa fa-user-o"></i>
			<p>我的</p>
		</li>
	</ul>
</template>
<script>
	export default {
		name: 'AppFooter',
		data() {
			return { cartTotal: 0 };
		},
		created() {
			this.fetchCartTotal();
		},
		activated() {
			this.fetchCartTotal();
		},
		methods: {
			fetchCartTotal() {
				const user = this.$getSessionStorage ? this.$getSessionStorage('user') : null;
				if (!user || !this.$axios) return;
				this.$axios.post('CartController/listCart', this.$qs.stringify({ userId: user.userId }))
					.then(res => {
						const list = res.data || [];
						this.cartTotal = list.reduce((s, c) => s + (c.quantity || 0), 0);
					})
					.catch(() => {});
			},
			goBack() {
				this.$router.go(-1);
			},
			toIndex() {
				this.$router.push({ path: '/index' });
			},
			toCart() {
				this.$router.push({ path: '/cart' });
			},
			toOrderList() {
				this.$router.push({ path: '/orderList' });
			},
			toMyInfo() {
				this.$router.push({ path: '/myInfo' });
			}
		}
	}
</script>
<style>

	.wrapper .footer {
		width: 100%;
		height: 14vw;
		border-top: solid 1px #DDD;
		background-color: #6D28D9;
		position: fixed;
		left: 0;
		bottom: 0;
		display: flex;
		justify-content: space-around;
		align-items: center;
	}

	.wrapper .footer li {
		/*li本身的尺寸完全由内容撑起*/
		display: flex;
		flex-direction: column;
		justify-content: center;
		align-items: center;
		color: #DDD;
		user-select: none;
		cursor: pointer;
	}

	.wrapper .footer li p {
		font-size: 2.8vw;
	}

	.wrapper .footer li i {
		font-size: 5vw;
	}

	.wrapper .footer li.cart-tab {
		position: relative;
	}

	.wrapper .footer .cart-badge {
		position: absolute;
		top: 0;
		right: 50%;
		margin-right: -6vw;
		min-width: 4vw;
		height: 4vw;
		line-height: 4vw;
		padding: 0 1vw;
		background: #e74c3c;
		color: #fff;
		font-size: 2.5vw;
		border-radius: 4vw;
		text-align: center;
	}

</style>