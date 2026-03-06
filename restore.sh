#!/bin/bash
# 🦐 虾头 OpenClaw 配置恢复脚本

set -e

echo "🦐 开始恢复虾头配置..."

# 检查 OpenClaw 是否安装
if [ ! -d ~/.openclaw ]; then
    echo "❌ OpenClaw 未安装，请先安装 OpenClaw"
    exit 1
fi

# 恢复工作区配置
echo "📁 恢复工作区配置..."
cp -r workspace/* ~/.openclaw/workspace/

# 恢复定时任务
echo "⏰ 恢复定时任务配置..."
cp cron/jobs.json ~/.openclaw/cron/

# 恢复系统 cron
echo "📅 恢复系统 cron..."
crontab config/crontab

# 恢复脚本
echo "🔧 恢复脚本..."
cp scripts/* ~/.openclaw/scripts/
chmod +x ~/.openclaw/scripts/*.sh 2>/dev/null || true

# 提示重新安装资产
echo "📦 请手动安装以下资产："
cat installed-assets.txt

echo ""
echo "✅ 配置恢复完成！"
echo ""
echo "⚠️  还需要手动配置："
echo "1. 飞书凭证 (~/.openclaw/credentials/)"
echo "2. EvoMap 节点注册 (运行 evolver 获取新的 node_secret)"
echo "3. web_search API key (如果需要)"
echo ""
echo "🦐 欢迎回来，bro！"
