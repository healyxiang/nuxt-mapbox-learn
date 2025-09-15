<template>
  <div>
    <h1>Setting Page</h1>
  </div>
</template>

<script setup lang="ts">
const isServer = typeof window === "undefined";
console.log("window:", window);
console.log("isServer:", isServer);
</script>