<template>
  <div class="admin-business-list">
    <div class="toolbar">
      <div class="search">
        <input v-model="searchName" placeholder="商家名称" />
        <input v-model="searchAddress" placeholder="商家地址" />
        <button @click="loadList">搜索</button>
      </div>
      <router-link to="/admin/business/add" class="btn-add">新增商家</router-link>
    </div>
    <div class="table-wrap">
      <table>
        <thead>
          <tr>
            <th>编号</th>
            <th>名称</th>
            <th>地址</th>
            <th>起送价</th>
            <th>配送费</th>
            <th>操作</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="b in list" :key="b.businessId">
            <td>{{ b.businessId }}</td>
            <td>{{ b.businessName }}</td>
            <td>{{ b.businessAddress }}</td>
            <td>¥{{ b.starPrice }}</td>
            <td>¥{{ b.deliveryPrice }}</td>
            <td>
              <router-link :to="`/admin/business/edit/${b.businessId}`">编辑</router-link>
              <a href="#" @click.prevent="remove(b)">删除</a>
            </td>
          </tr>
        </tbody>
      </table>
      <p v-if="list.length === 0 && !loading" class="empty">暂无数据</p>
    </div>
  </div>
</template>

<script>
import { adminBusinessApi } from '../../api/admin';

export default {
  data() {
    return {
      list: [],
      searchName: '',
      searchAddress: '',
      loading: false
    };
  },
  mounted() {
    this.loadList();
  },
  methods: {
    async loadList() {
      this.loading = true;
      try {
        const res = await adminBusinessApi.list(this.searchName || undefined, this.searchAddress || undefined);
        this.list = res.data || [];
      } catch (e) {
        this.list = [];
      } finally {
        this.loading = false;
      }
    },
    async remove(b) {
      try {
        await adminBusinessApi.remove(b.businessId);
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
.admin-business-list {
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
.search input {
  padding: 8px 12px;
  margin-right: 8px;
  border: 1px solid #ddd;
  border-radius: 6px;
  width: 160px;
}
.search button {
  padding: 8px 16px;
  background: #4a90e2;
  color: #fff;
  border: none;
  border-radius: 6px;
  cursor: pointer;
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
