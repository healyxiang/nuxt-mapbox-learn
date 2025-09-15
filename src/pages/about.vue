<template>
  <div>
    <h1>About Page</h1>
    <button @click="triggerRerender">Count: {{ count }}</button>
    <button @click="triggerRerender">触发重新渲染</button>
    <Child :count="count" />
  </div>
</template>

<script setup lang="ts">
import { ref } from "vue";
import Child from "@/components/admin/components/Child.vue";

const count = ref(1);

// 添加一个方法来触发重新渲染
const triggerRerender = () => {
  count.value++; // 这会触发整个script setup重新执行
};

const isServer = typeof window === "undefined";
console.log("window in about:", window);
console.log("isServer in about:", isServer);
console.log("process.client in about:", import.meta.client);
console.log("process.server in about:", import.meta.server);
</script>