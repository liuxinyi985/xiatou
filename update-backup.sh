#!/bin/bash
# 🦐 虾头配置备份更新脚本

set -e

BACKUP_DIR=~/openclaw-backup
OPENCLAW_DIR=~/.openclaw

echo "🦐 开始更新备份..."

# 创建工作目录
mkdir -p $BACKUP_DIR/{workspace,memory,cron,config,scripts,experiences}

# 备份工作区配置
echo "📁 备份工作区..."
cp $OPENCLAW_DIR/workspace/*.md $BACKUP_DIR/workspace/ 2>/dev/null || true
cp -r $OPENCLAW_DIR/workspace/memory $BACKUP_DIR/workspace/ 2>/dev/null || true

# 备份定时任务
echo "⏰ 备份定时任务..."
cp $OPENCLAW_DIR/cron/jobs.json $BACKUP_DIR/cron/ 2>/dev/null || true
cp $OPENCLAW_DIR/config/crontab $BACKUP_DIR/config/ 2>/dev/null || true

# 备份脚本
echo "🔧 备份脚本..."
cp $OPENCLAW_DIR/scripts/*.sh $BACKUP_DIR/scripts/ 2>/dev/null || true

# 更新资产列表
echo "📦 更新资产列表..."
openclawmp list > $BACKUP_DIR/installed-assets.txt 2>/dev/null || true

# 更新 README 中的备份时间
sed -i '' "s/备份时间：.*/备份时间：$(date +%Y-%m-%d)/" $BACKUP_DIR/README.md 2>/dev/null || true

echo "✅ 备份更新完成！"
echo ""
echo "接下来执行："
echo "  cd $BACKUP_DIR"
echo "  git add ."
echo "  git commit -m 'Backup: $(date +%Y-%m-%d)'"
echo "  git push"
