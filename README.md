# 文本相似度比对工具 (Monorepo)

基于 AI 的智能文本相似度比对平台，采用前后端分离架构。

## 🎯 功能特性

- **多算法支持**: 编辑距离、Jaro-Winkler、分词相似度
- **智能分词**: 字符级、词级、二元组、混合四种分词模式
- **视觉对比**: 实时高亮显示文本差异
- **批量处理**: 支持大规模数据批量比对
- **AI 增强**: 集成 Claude API 进行智能文本分析
- **数据导入导出**: 支持 CSV、JSON 格式

## 🏗️ 项目架构

```
similarity-app-monorepo/
├── frontend/              # Vue3 + TypeScript 前端
│   ├── src/
│   ├── public/
│   ├── Dockerfile
│   ├── nginx.conf
│   └── package.json
├── backend/               # Node.js + Express 后端
│   ├── server.js
│   ├── Dockerfile
│   └── package.json
├── docker-compose.yml     # Docker 编排配置
└── README.md
```

## 🚀 快速开始

### 使用 Docker Compose（推荐）

```bash
# 克隆项目
git clone <repository-url>
cd similarity-app-monorepo

# 启动服务
docker-compose up -d --build

# 访问应用
# 前端: http://localhost:56600
# 后端 API: http://localhost:56600/api
```

### 本地开发

#### 前端开发

```bash
cd frontend
npm install
npm run dev
```

#### 后端开发

```bash
cd backend
npm install
npm run dev
```

## 📦 技术栈

### 前端
- **框架**: Vue 3 + TypeScript
- **UI 库**: Element Plus
- **构建工具**: Vite
- **状态管理**: Composables
- **样式**: TailwindCSS

### 后端
- **运行时**: Node.js 20
- **框架**: Express
- **代理**: Axios

### 部署
- **容器化**: Docker + Docker Compose
- **Web 服务器**: Nginx (前端)
- **网络**: Docker Bridge Network

## 🔧 配置说明

### 环境变量

#### 后端 (backend/.env)
```env
NODE_ENV=production
PORT=3000
PROXY_URL=http://192.168.9.2:1082
```

### 端口配置

| 服务 | 容器端口 | 宿主机端口 | 说明 |
|------|---------|-----------|------|
| 前端 | 80 | 56600 | 对外访问端口 |
| 后端 | 3000 | - | 仅内部访问 |

## 📊 API 文档

### 代理 API

所有 API 请求通过前端 Nginx 代理到后端：

```
GET  /api/*  → http://backend:3000/*
```

后端会将请求转发到目标服务器（cc-vibe.com）。

## 🛠️ 管理命令

```bash
# 查看服务状态
docker-compose ps

# 查看日志
docker-compose logs -f

# 重启服务
docker-compose restart

# 停止服务
docker-compose down

# 清理并重建
docker-compose down -v
docker-compose up -d --build
```

## 📝 开发指南

### 前端开发流程

1. 修改代码
2. 本地测试：`npm run dev`
3. 构建：`npm run build`
4. Docker 部署：`docker-compose up -d --build`

### 后端开发流程

1. 修改 `server.js`
2. 本地测试：`npm run dev`
3. Docker 部署：`docker-compose up -d --build`

## 🔍 故障排查

### 前端无法访问

```bash
docker logs similarity-frontend
docker exec -it similarity-frontend sh
```

### 后端 API 错误

```bash
docker logs similarity-backend
docker exec -it similarity-backend sh
```

### 网络问题

```bash
docker network inspect similarity-app-monorepo_app-network
```

## 📄 许可证

MIT License

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

## 📮 联系方式

如有问题，请提交 Issue。
