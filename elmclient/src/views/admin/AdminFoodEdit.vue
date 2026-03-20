<template>
  <div class="admin-food-edit">
    <h2>{{ isEdit ? '编辑食品' : '新增食品' }}</h2>
    <form @submit.prevent="submit">
      <div class="form-row">
        <label>食品名称 *</label>
        <input v-model="form.foodName" required />
      </div>
      <div class="form-row">
        <label>食品介绍</label>
        <input v-model="form.foodExplain" />
      </div>
      <div class="form-row">
        <label>食品图片URL</label>
        <input v-model="form.foodImg" placeholder="图片地址或base64" />
      </div>
      <div class="form-row">
        <label>价格 *</label>
        <input v-model.number="form.foodPrice" type="number" step="0.01" required />
      </div>
      <div class="form-row">
        <label>备注</label>
        <input v-model="form.remarks" />
      </div>
      <div class="form-actions">
        <button type="submit" :disabled="loading">保存</button>
        <router-link to="/admin/food" class="btn-cancel">取消</router-link>
      </div>
    </form>
  </div>
</template>

<script>
import { adminFoodApi } from '../../api/admin';

export default {
  data() {
    return {
      form: {
        foodName: '',
        foodExplain: '',
        foodImg: '',
        foodPrice: 0,
        remarks: ''
      },
      loading: false
    };
  },
  computed: {
    isEdit() {
      return !!this.$route.params.id;
    },
    businessId() {
      const b = sessionStorage.getItem('business');
      if (b) {
        try {
          return JSON.parse(b).businessId;
        } catch (e) {}
      }
      return null;
    }
  },
  mounted() {
    if (this.isEdit) {
      this.loadDetail();
    } else {
      this.form.businessId = this.businessId;
    }
  },
  methods: {
    async loadDetail() {
      const id = this.$route.params.id;
      try {
        const res = await adminFoodApi.getById(id);
        const f = res.data;
        if (f) {
          this.form = {
            foodName: f.foodName,
            foodExplain: f.foodExplain || '',
            foodImg: f.foodImg || '',
            foodPrice: f.foodPrice || 0,
            remarks: f.remarks || ''
          };
        }
      } catch (e) {}
    },
    async submit() {
      this.loading = true;
      try {
        const data = {
          foodName: this.form.foodName,
          foodExplain: this.form.foodExplain,
          foodImg: this.form.foodImg || '',
          foodPrice: this.form.foodPrice,
          businessId: this.businessId,
          remarks: this.form.remarks
        };
        if (this.isEdit) {
          data.foodId = this.$route.params.id;
          await adminFoodApi.update(data);
        } else {
          await adminFoodApi.save(data);
        }
        this.$router.push('/admin/food');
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
.admin-food-edit {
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
