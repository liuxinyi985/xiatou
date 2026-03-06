#!/bin/bash
# 心跳检查脚本
# 频率：每 30 分钟执行

set -e
LOG="/tmp/heartbeat_$(date +%Y%m%d).log"
WORKSPACE="$HOME/.openclaw/workspace"
STATE_FILE="$WORKSPACE/memory/heartbeat-state.json"

echo "[$(date)] 心跳检查开始" >> "$LOG"

# 检查时间，如果是 08:00-09:00 之间，检查天气
HOUR=$(date +%H)
if [ "$HOUR" -ge 8 ] && [ "$HOUR" -lt 9 ]; then
    echo "[$(date)] 早晨时段，建议检查天气" >> "$LOG"
fi

# 检查是否有今日记忆文件
TODAY=$(date +%Y-%m-%d)
MEMORY_FILE="$WORKSPACE/memory/${TODAY}.md"
if [ ! -f "$MEMORY_FILE" ]; then
    echo "[$(date)] 创建今日记忆文件" >> "$LOG"
    echo "# 记忆日志 - $TODAY" > "$MEMORY_FILE"
    echo "" >> "$MEMORY_FILE"
    echo "## 事件记录" >> "$MEMORY_FILE"
    echo "" >> "$MEMORY_FILE"
fi

echo "[$(date)] 心跳检查完成" >> "$LOG"
