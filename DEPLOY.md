# GitHub 部署指南

## 📝 步骤 1: 创建 GitHub 仓库

访问 https://github.com/new 创建新仓库：

- **Repository name**: `similarity-app-monorepo`
- **Description**: `文本相似度比对工具 - 前后端分离架构 (Monorepo)`
- **Visibility**: Public（或 Private）
- **❌ 不要勾选**:
  - Add a README file
  - Add .gitignore
  - Choose a license

点击 **Create repository**

## 📤 步骤 2: 推送代码

在本地终端执行：

```bash
cd /vol1/1000/code/similarity-app-monorepo
git push -u origin main
```

如果推送失败，配置 Git 凭据：

```bash
git config credential.helper store
git push -u origin main
```

输入用户名和 Personal Access Token。

## 🚀 步骤 3: 本地测试部署

```bash
cd /vol1/1000/code/similarity-app-monorepo

# 构建并启动
docker-compose up -d --build

# 查看状态
docker-compose ps

# 查看日志
docker-compose logs -f

# 访问应用
# http://localhost:56600
```

## 📊 验证部署

1. **检查容器状态**:
   ```bash
   docker ps | grep similarity
   ```

2. **测试前端**:
   ```bash
   curl http://localhost:56600
   ```

3. **测试后端 API**:
   ```bash
   curl http://localhost:56600/api
   ```

## 🔧 管理命令

```bash
# 停止服务
docker-compose down

# 重启服务
docker-compose restart

# 查看日志
docker-compose logs -f backend
docker-compose logs -f frontend

# 清理并重建
docker-compose down -v
docker-compose up -d --build
```

## 📁 项目结构

```
similarity-app-monorepo/
├── frontend/              # Vue3 前端
│   ├── src/              # 源代码
│   ├── public/           # 静态资源
│   ├── Dockerfile        # 前端 Docker 配置
│   ├── nginx.conf        # Nginx 配置
│   └── package.json      # 前端依赖
├── backend/              # Node.js 后端
│   ├── server.js         # Express 服务器
│   ├── Dockerfile        # 后端 Docker 配置
│   └── package.json      # 后端依赖
├── docker-compose.yml    # Docker 编排
├── README.md            # 项目文档
└── .gitignore           # Git 忽略文件
```

## 🌐 访问地址

- **本地开发**: http://localhost:56600
- **GitHub 仓库**: https://github.com/leecaiy04/similarity-app-monorepo

## 💡 提示

1. 确保 Docker 和 Docker Compose 已安装
2. 确保端口 56600 未被占用
3. 首次构建可能需要几分钟下载依赖
4. 使用 `docker-compose logs -f` 查看实时日志

## 🆘 故障排查

### 端口被占用
```bash
# 查找占用进程
lsof -i :56600
# 或
netstat -tulpn | grep 56600

# 停止占用进程
kill -9 <PID>
```

### 构建失败
```bash
# 清理 Docker 缓存
docker system prune -a
docker-compose build --no-cache
```

### 前端无法访问后端
```bash
# 检查容器网络
docker network inspect similarity-app-monorepo_app-network

# 进入前端容器检查
docker exec -it similarity-frontend sh
ping backend
```
