<template>
  <Transition name="toast-fade">
    <div v-if="visible" :class="['toast', `toast-${type}`]">
      {{ message }}
    </div>
  </Transition>
</template>

<script>
import { visible, message, type } from '../utils/toast';
export default {
  name: 'Toast',
  setup() {
    return { visible, message, type };
  }
};
</script>

<style scoped>
.toast {
  position: fixed;
  left: 50%;
  bottom: 20%;
  transform: translateX(-50%);
  padding: 2.5vw 5vw;
  border-radius: 8px;
  font-size: 3.8vw;
  color: #fff;
  max-width: 80%;
  text-align: center;
  z-index: 9999;
  box-shadow: 0 4px 12px rgba(0,0,0,0.15);
}
.toast-info { background: rgba(0,0,0,0.75); }
.toast-success { background: #38CA73; }
.toast-error { background: #e74c3c; }
.toast-fade-enter-active, .toast-fade-leave-active {
  transition: opacity 0.25s, transform 0.25s;
}
.toast-fade-enter-from, .toast-fade-leave-to {
  opacity: 0;
  transform: translateX(-50%) translateY(10px);
}
</style>
