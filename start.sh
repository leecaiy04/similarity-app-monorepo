#!/bin/bash

echo "🚀 启动文本相似度比对工具 (前后端分离架构)"
echo "================================================"
echo ""

# 检查 Docker 是否运行
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker 未运行，请先启动 Docker"
    exit 1
fi

echo "✅ Docker 已就绪"
echo ""

# 检查端口是否被占用
if lsof -Pi :56600 -sTCP:LISTEN -t >/dev/null 2>&1 ; then
    echo "⚠️  端口 56600 已被占用"
    echo "是否停止现有服务？(y/n)"
    read -r response
    if [[ "$response" =~ ^([yY][eE][sS]|[yY])$ ]]; then
        echo "🛑 停止现有服务..."
        docker-compose down
    else
        echo "❌ 取消部署"
        exit 1
    fi
fi

echo "🔨 构建并启动服务..."
docker-compose up -d --build

echo ""
echo "⏳ 等待服务启动..."
sleep 5

# 检查服务状态
if docker-compose ps | grep -q "Up"; then
    echo ""
    echo "✅ 部署成功！"
    echo ""
    echo "📊 服务状态:"
    docker-compose ps
    echo ""
    echo "🌐 访问地址:"
    echo "   前端: http://localhost:56600"
    echo "   后端 API: http://localhost:56600/api"
    echo ""
    echo "📝 管理命令:"
    echo "   查看日志: docker-compose logs -f"
    echo "   停止服务: docker-compose down"
    echo "   重启服务: docker-compose restart"
else
    echo ""
    echo "❌ 部署失败，请查看日志:"
    echo "   docker-compose logs"
fi
