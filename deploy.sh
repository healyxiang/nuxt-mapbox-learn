#!/bin/bash

# 部署脚本
echo "🚀 开始部署 Nuxt 应用到 Docker..."

# 检查 Docker 是否运行
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker 未运行，请先启动 Docker"
    exit 1
fi

# 构建 Docker 镜像
echo "📦 构建 Docker 镜像..."
docker build -t nuxt-mapbox-app .

if [ $? -eq 0 ]; then
    echo "✅ Docker 镜像构建成功"
else
    echo "❌ Docker 镜像构建失败"
    exit 1
fi

# 停止并删除现有容器（如果存在）
echo "🔄 停止现有容器..."
docker stop nuxt-mapbox-app 2>/dev/null || true
docker rm nuxt-mapbox-app 2>/dev/null || true

# 运行新容器
echo "🏃 启动新容器..."
docker run -d \
  --name nuxt-mapbox-app \
  -p 3000:3000 \
  -e NODE_ENV=production \
  -e NUXT_HOST=0.0.0.0 \
  -e NUXT_PORT=3000 \
  nuxt-mapbox-app

if [ $? -eq 0 ]; then
    echo "✅ 容器启动成功"
    echo "🌐 应用已部署到: http://localhost:3000"
    echo "📊 查看日志: docker logs -f nuxt-mapbox-app"
else
    echo "❌ 容器启动失败"
    exit 1
fi
