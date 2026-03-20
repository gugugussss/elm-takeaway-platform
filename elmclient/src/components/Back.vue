<template>
  <div class="header-back" @click="goBack">
    <i class="fa fa-angle-left"></i>
  </div>
</template>

<script>
export default {
  name: 'GoBack',
  methods: {
    goBack() {
      this.$router.back();
    }
  }
}
</script>

<style scoped>
.header-back {
  position: absolute;
  left: 10px;
  top: 50%;
  transform: translateY(-50%);
  font-size: 5vw;
  color: #fff;
  cursor: pointer;
  z-index: 1;
}
</style>