<template>
    <div>
      <h1>Test SSR Page</h1>
    </div>
  </template>
  
  <script setup lang="ts">
  const isServer = typeof window === "undefined";
  console.log("window in test-ssr:", window);
  console.log("isServer in test-ssr:", isServer);
  console.log("process.client in test-ssr:", import.meta.client);
  console.log("process.server in test-ssr:", import.meta.server);
  </script>