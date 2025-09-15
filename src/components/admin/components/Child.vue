<template>
  <div>
    <h2>子组件</h2>
    <p>父组件计数: {{ count }}</p>
    <p>子组件渲染时间: {{ renderTime }}</p>
  </div>
</template>

<script setup>
import { ref, onMounted, watch } from 'vue'

// 接收父组件传递的 count
const props = defineProps({
  count: {
    type: Number,
    default: 0
  }
})

const renderTime = ref('')

console.log('Child component props:', props.count)

console.log('Child component render')

watch(props, (newVal) => {
  console.log('Child component props changed in watch:', newVal)
})

onMounted(() => {
  renderTime.value = new Date().toLocaleTimeString()
  console.log('子组件重新渲染了')
})
</script>