<template>
  <div class="admin-business-edit">
    <h2>{{ isEdit ? '编辑商家' : '新增商家' }}</h2>
    <form @submit.prevent="submit">
      <div class="form-row">
        <label>商家名称 *</label>
        <input v-model="form.businessName" required />
      </div>
      <div class="form-row">
        <label>商家地址</label>
        <input v-model="form.businessAddress" />
      </div>
      <div class="form-row">
        <label>商家介绍</label>
        <input v-model="form.businessExplain" />
      </div>
      <div class="form-row">
        <label>商家图片URL</label>
        <input v-model="form.businessImg" placeholder="图片地址或base64" />
      </div>
      <div class="form-row">
        <label>分类ID</label>
        <input v-model.number="form.orderTypeId" type="number" />
      </div>
      <div class="form-row">
        <label>起送价</label>
        <input v-model.number="form.starPrice" type="number" step="0.01" />
      </div>
      <div class="form-row">
        <label>配送费</label>
        <input v-model.number="form.deliveryPrice" type="number" step="0.01" />
      </div>
      <div class="form-row" v-if="isEdit">
        <label>密码</label>
        <input v-model="form.password" type="password" placeholder="不修改留空" />
      </div>
      <div class="form-row" v-else>
        <label>密码</label>
        <input v-model="form.password" type="password" placeholder="默认123" />
      </div>
      <div class="form-row">
        <label>备注</label>
        <input v-model="form.remarks" />
      </div>
      <div class="form-actions">
        <button type="submit" :disabled="loading">保存</button>
        <router-link to="/admin/business" class="btn-cancel">取消</router-link>
      </div>
    </form>
  </div>
</template>

<script>
import { adminBusinessApi } from '../../api/admin';

export default {
  data() {
    return {
      form: {
        businessName: '',
        businessAddress: '',
        businessExplain: '',
        businessImg: '',
        orderTypeId: 1,
        starPrice: 0,
        deliveryPrice: 0,
        password: '123',
        remarks: ''
      },
      loading: false
    };
  },
  computed: {
    isEdit() {
      return !!this.$route.params.id;
    }
  },
  mounted() {
    if (this.isEdit) {
      this.loadDetail();
    }
  },
  methods: {
    async loadDetail() {
      const id = this.$route.params.id;
      const res = await this.$axios.get('BusinessController/getBusinessById', { params: { businessId: id } });
      const b = res.data;
      if (b) {
        this.form = {
          businessName: b.businessName,
          businessAddress: b.businessAddress || '',
          businessExplain: b.businessExplain || '',
          businessImg: b.businessImg || '',
          orderTypeId: b.orderTypeId || 1,
          starPrice: b.starPrice || 0,
          deliveryPrice: b.deliveryPrice || 0,
          password: '',
          remarks: b.remarks || ''
        };
      }
    },
    async submit() {
      this.loading = true;
      try {
        const data = {
          businessName: this.form.businessName,
          businessAddress: this.form.businessAddress,
          businessExplain: this.form.businessExplain,
          businessImg: this.form.businessImg,
          orderTypeId: this.form.orderTypeId,
          starPrice: this.form.starPrice,
          deliveryPrice: this.form.deliveryPrice,
          remarks: this.form.remarks
        };
        if (this.form.password) data.password = this.form.password;
        if (this.isEdit) {
          data.businessId = this.$route.params.id;
          await adminBusinessApi.update(data);
        } else {
          await adminBusinessApi.save(data);
        }
        this.$router.push('/admin/business');
      } catch (e) {
        this.$toast('保存失败', 'error');
      } finally {
        this.loading = false;
      }
    }
  }
};
</script>

<style scoped>
.admin-business-edit {
  background: #fff;
  border-radius: 8px;
  padding: 24px;
  max-width: 600px;
  box-shadow: 0 1px 3px rgba(0,0,0,0.1);
}
h2 {
  margin-bottom: 24px;
}
.form-row {
  margin-bottom: 16px;
}
.form-row label {
  display: block;
  margin-bottom: 6px;
  font-size: 14px;
  color: #333;
}
.form-row input {
  width: 100%;
  padding: 10px 12px;
  border: 1px solid #ddd;
  border-radius: 6px;
}
.form-actions {
  margin-top: 24px;
  display: flex;
  gap: 12px;
}
.form-actions button {
  padding: 10px 24px;
  background: #4a90e2;
  color: #fff;
  border: none;
  border-radius: 6px;
  cursor: pointer;
}
.form-actions button:disabled {
  opacity: 0.6;
}
.btn-cancel {
  padding: 10px 24px;
  background: #ddd;
  color: #333;
  border-radius: 6px;
}
</style>
