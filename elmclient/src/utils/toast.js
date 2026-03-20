import { ref } from 'vue';

const message = ref('');
const visible = ref(false);
const type = ref('info'); // info | success | error
let timer = null;

export function showToast(text, t = 'info') {
  message.value = text;
  type.value = t;
  visible.value = true;
  if (timer) clearTimeout(timer);
  timer = setTimeout(() => {
    visible.value = false;
  }, 2200);
  return { message, visible, type };
}

export { message, visible, type };
