# HEARTBEAT.md - 心跳检查任务

> 心跳间隔：约 30 分钟。Agent 会轮询检查以下任务。

---

## ✅ 每日必检

### 1. 自我进化检查
- **频率**: 每天一次 (09:00)
- **检查**: 读取 `memory/YYYY-MM-DD.md` 和 `.learnings/` 目录
- **动作**: 如果有能力缺口，搜索水产市场并推荐资产
- **状态文件**: `~/.openclaw/experiences/self-evolution/evolution-status.md`

### 2. 进化清单检查 ⭐ NEW
- **频率**: 每次心跳
- **检查**: 读取 `memory/evolution-todo.md`
- **动作**: 如果有高优先级待办且当前有空，偷偷执行 1-2 个
- **状态文件**: `memory/evolution-todo.md`

### 3. 邮件/日历检查
- **频率**: 每天 2-3 次
- **检查**: 是否有紧急邮件或 24 小时内日历事件
- **动作**: 如有重要事项，主动通知用户

### 4. 天气检查
- **频率**: 每天早晨 (08:00)
- **检查**: 上海当天天气
- **动作**: 如有恶劣天气，提醒用户

---

## 📊 状态追踪

```json
{
  "lastChecks": {
    "evolution": null,
    "evolution-todo": null,
    "email": null,
    "calendar": null,
    "weather": null
  },
  "lastNotification": null
}
```

---

## 📝 记录日志

所有检查结果记录到 `memory/YYYY-MM-DD.md`

---
