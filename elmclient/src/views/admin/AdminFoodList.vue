<template>
  <div class="admin-food-list">
    <div class="toolbar">
      <h3>食品管理</h3>
      <router-link to="/admin/food/add" class="btn-add">新增食品</router-link>
    </div>
    <div class="table-wrap">
      <table>
        <thead>
          <tr>
            <th>编号</th>
            <th>名称</th>
            <th>介绍</th>
            <th>价格</th>
            <th>操作</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="f in list" :key="f.foodId">
            <td>{{ f.foodId }}</td>
            <td>{{ f.foodName }}</td>
            <td>{{ f.foodExplain }}</td>
            <td>¥{{ f.foodPrice }}</td>
            <td>
              <router-link :to="`/admin/food/edit/${f.foodId}`">编辑</router-link>
              <a href="#" @click.prevent="remove(f)">删除</a>
            </td>
          </tr>
        </tbody>
      </table>
      <p v-if="list.length === 0 && !loading" class="empty">暂无食品</p>
    </div>
  </div>
</template>

<script>
import { adminFoodApi } from '../../api/admin';

export default {
  data() {
    return {
      list: [],
      loading: false
    };
  },
  computed: {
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
    this.loadList();
  },
  methods: {
    async loadList() {
      if (!this.businessId) return;
      this.loading = true;
      try {
        const res = await adminFoodApi.listByBusiness(this.businessId);
        this.list = res.data || [];
      } catch (e) {
        this.list = [];
      } finally {
        this.loading = false;
      }
    },
    async remove(f) {
      try {
        await adminFoodApi.remove(f.foodId);
        this.$toast('已删除', 'success');
        this.loadList();
      } catch (e) {
        this.$toast('删除失败', 'error');
      }
    }
  }
};
</script>

<style scoped>
.admin-food-list {
  background: #fff;
  border-radius: 8px;
  padding: 24px;
  box-shadow: 0 1px 3px rgba(0,0,0,0.1);
}
.toolbar {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
}
.toolbar h3 {
  margin: 0;
}
.btn-add {
  padding: 8px 16px;
  background: #27ae60;
  color: #fff;
  border-radius: 6px;
  font-size: 14px;
}
table {
  width: 100%;
  border-collapse: collapse;
}
th, td {
  padding: 12px;
  text-align: left;
  border-bottom: 1px solid #eee;
}
th {
  background: #f8f9fa;
  font-weight: 600;
}
td a {
  margin-right: 12px;
  color: #4a90e2;
}
td a:last-child {
  color: #e74c3c;
}
.empty {
  text-align: center;
  padding: 40px;
  color: #999;
}
</style>
