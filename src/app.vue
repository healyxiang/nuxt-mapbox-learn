<template>
  <div>
    <!-- <NuxtRouteAnnouncer /> -->
    <header>
    <nav>
      <ul class="flex gap-4 group">
        <li><NuxtLink to="/about" class="hover:text-primary">关于</NuxtLink></li>
        <li><NuxtLink to="/admin/user" class="hover:text-primary">用户</NuxtLink></li>
        <li><NuxtLink to="/admin/setting" class="hover:text-primary">设置</NuxtLink></li>
        <li><NuxtLink to="/test-ssr" class="hover:text-primary">测试 SSR</NuxtLink></li>
        <li><NuxtLink to="/login" class="hover:text-primary">登录</NuxtLink></li>
      </ul>
    </nav>
  </header>
  <NuxtPage />
  </div>
</template>
