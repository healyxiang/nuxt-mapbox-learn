# Docker 部署指南

这个项目已经配置好了 Docker 部署，您可以通过以下几种方式部署：

## 方式一：使用部署脚本（推荐）

```bash
# 运行部署脚本
./deploy.sh
```

这个脚本会自动：
- 构建 Docker 镜像
- 停止现有容器
- 启动新容器
- 在 http://localhost:3000 上运行应用

## 方式二：使用 Docker Compose

```bash
# 构建并启动服务
docker-compose up --build -d

# 查看日志
docker-compose logs -f

# 停止服务
docker-compose down
```

## 方式三：手动 Docker 命令

```bash
# 构建镜像
docker build -t nuxt-mapbox-app .

# 运行容器
docker run -d \
  --name nuxt-mapbox-app \
  -p 3000:3000 \
  -e NODE_ENV=production \
  -e NUXT_HOST=0.0.0.0 \
  -e NUXT_PORT=3000 \
  nuxt-mapbox-app
```

## 常用命令

```bash
# 查看运行中的容器
docker ps

# 查看容器日志
docker logs -f nuxt-mapbox-app

# 停止容器
docker stop nuxt-mapbox-app

# 删除容器
docker rm nuxt-mapbox-app

# 删除镜像
docker rmi nuxt-mapbox-app

# 进入容器内部
docker exec -it nuxt-mapbox-app sh
```

## 环境变量

您可以通过环境变量来配置应用：

- `NODE_ENV`: 运行环境（默认：production）
- `NUXT_HOST`: 绑定地址（默认：0.0.0.0）
- `NUXT_PORT`: 端口号（默认：3000）

## 注意事项

1. 确保 Docker 已安装并正在运行
2. 端口 3000 应该可用
3. 如果需要其他端口，请修改 docker-compose.yml 或 docker run 命令中的端口映射
4. 生产环境建议使用环境变量文件（.env）来管理配置

## 故障排除

如果遇到问题，可以：

1. 检查 Docker 是否运行：`docker info`
2. 查看构建日志：`docker build -t nuxt-mapbox-app .`
3. 查看容器日志：`docker logs nuxt-mapbox-app`
4. 检查端口是否被占用：`lsof -i :3000`
