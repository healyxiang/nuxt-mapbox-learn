<template>
  <div>
    <h1>Login Page</h1>
    <div>
        <ClientOnly fallback="Loading...">
            <input type="text" v-model="username" />
            <input type="password" v-model="password" />
            <button @click="login">Login</button>
        </ClientOnly>
    </div>
  </div>
</template>

<script setup lang="ts">
const username = ref("");
const password = ref("");
const login = () => {
  console.log("login", username.value, password.value);
};
</script>