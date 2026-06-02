# GitHub Pages 部署指南

## 📄 静态页面部署

本项目支持将前端自动部署到 GitHub Pages。

## 🚀 启用 GitHub Pages

### 1. 在 GitHub 仓库设置中启用 Pages

1. 访问仓库设置页面：
   ```
   https://github.com/leecaiy04/similarity-app-monorepo/settings/pages
   ```

2. 在 **Source** 部分：
   - 选择：**GitHub Actions**

3. 保存后，GitHub Actions 会自动触发构建和部署

### 2. 等待自动部署完成

- 查看 Actions 页面：https://github.com/leecaiy04/similarity-app-monorepo/actions
- 等待 "Deploy to GitHub Pages" 工作流完成（约 2-3 分钟）

### 3. 访问部署的网站

部署完成后，访问：
```
https://leecaiy04.github.io/similarity-app-monorepo/
```

## 🔄 自动部署

每次推送到 `main` 分支时，GitHub Actions 会自动：
1. 检出代码
2. 安装依赖
3. 构建前端（`npm run build`）
4. 部署到 GitHub Pages

## 📊 构建状态

查看最新构建状态：

[![Deploy to GitHub Pages](https://github.com/leecaiy04/similarity-app-monorepo/actions/workflows/deploy.yml/badge.svg)](https://github.com/leecaiy04/similarity-app-monorepo/actions/workflows/deploy.yml)

## 🛠️ 手动触发部署

在 Actions 页面，选择 "Deploy to GitHub Pages" 工作流，点击 "Run workflow"。

## ⚠️ 注意事项

### API 代理问题

GitHub Pages 是纯静态托管，**不支持后端 API**。如果应用需要调用后端 API：

#### 方案 1：使用完整部署（推荐）
```bash
# 使用 Docker 完整部署（包含前后端）
cd /vol1/1000/code/similarity-app-monorepo
docker-compose up -d --build
```

#### 方案 2：分离部署
- **前端**：GitHub Pages（静态页面）
- **后端**：部署到其他平台（Heroku、Railway、Vercel 等）
- 需要配置 CORS 和更新 API 端点

#### 方案 3：使用 Cloudflare Workers
作为中间层代理 API 请求

## 📝 GitHub Pages vs Docker 部署

| 特性 | GitHub Pages | Docker 部署 |
|------|-------------|------------|
| 后端 API | ❌ 不支持 | ✅ 支持 |
| 部署成本 | 免费 | 需要服务器 |
| 自动部署 | ✅ 自动 | 需手动或 CI/CD |
| 访问速度 | 快（CDN） | 取决于服务器 |
| 适用场景 | 纯前端展示 | 完整功能 |

## 🌐 在线访问地址

- **GitHub Pages**: https://leecaiy04.github.io/similarity-app-monorepo/
- **本地部署**: http://localhost:56600

## 🔍 故障排查

### Actions 构建失败
1. 检查 Actions 日志：https://github.com/leecaiy04/similarity-app-monorepo/actions
2. 确认 `frontend/package.json` 和 `frontend/package-lock.json` 存在
3. 确认 Node.js 版本兼容（使用 v20）

### Pages 404 错误
1. 确认已启用 GitHub Pages（Source 设置为 GitHub Actions）
2. 等待构建完成（查看 Actions 状态）
3. 清除浏览器缓存

### API 请求失败
GitHub Pages 不支持后端，需要：
1. 使用完整 Docker 部署
2. 或将后端部署到其他平台并更新前端 API 配置

## 📚 相关文档

- [GitHub Pages 文档](https://docs.github.com/en/pages)
- [GitHub Actions 文档](https://docs.github.com/en/actions)
- [项目 README](./README.md)
- [Docker 部署指南](./DEPLOY.md)
