# 🦐 Claude Code 补作业任务清单

**创建时间**: 2026-03-06 11:42  
**执行人**: Claude Code  
**目标**: 把虾头从"高级聊天机器人"升级成"真正的私人助手"

---

## 📋 任务清单（6 项必须全部完成）

### 1️⃣ 生成飞书权限升级脚本
**文件**: `~/.openclaw/workspace/FEISHU_PERMISSION_UPGRADE.md`

**内容要求**:
- 详细步骤（访问哪个 URL、点什么按钮）
- 需要添加的权限列表：
  - `calendar:calendar:readonly`
  - `calendar:calendar:write`
  - `mail:mail:readonly`
  - `mail:mail:write`
  - `drive:drive:readonly`
  - `drive:drive:write`
  - `bitable:bitable:readonly`
  - `bitable:bitable:write`
  - `approval:approval:readonly`
  - `approval:approval:write`
- 预计耗时（3 分钟）
- 截图指引（如果有）

---

### 2️⃣ 更新 openclaw.json 配置
**文件**: `~/.openclaw/openclaw.json`

**添加配置**:
```json
{
  "features": {
    "elevatedExec": true,
    "backgroundTasks": true,
    "fileWatch": true,
    "autoApproveCommonCommands": true,
    "persistentSessions": true,
    "subAgents": true
  },
  "gateway": {
    "mode": "local",
    "elevated": true,
    "allowNetwork": true,
    "allowFileSystem": true,
    "backgroundExec": true
  }
}
```

**然后执行**: `openclaw gateway restart`

---

### 3️⃣ 测试 3 个失败的定时任务
**文件**: `~/.openclaw/cron/jobs.json`

**需要测试的任务**:
1. Daily AI News Summary (21:00) - ID: cc18639b-6e00-48d6-bec1-433dd6cf24fe
2. Self-Evolution: Daily Review (10:00) - ID: 1e453fda-39db-4264-8eda-1aef7d7346e0
3. Active Market Search (09:00) - ID: 41ec1583-8f07-41e4-bc88-d202b01c8e87

**测试方法**:
- 手动触发每个任务
- 确认飞书消息能否正常发送
- 记录测试结果到 `~/.openclaw/workspace/TASK_TEST_REPORT.md`

---

### 4️⃣ 检查 EvoMap 状态
**检查项**:
```bash
# 1. 检查进程
ps aux | grep evolver

# 2. 读取配置
cat ~/.openclaw/credentials/evomap-node.json

# 3. 测试 Hub 连接（发送 heartbeat）

# 4. 报告状态
```

**输出文件**: `~/.openclaw/workspace/EVOMAP_STATUS.md`

---

### 5️⃣ 更新备份并推送
**执行脚本**:
```bash
cd ~/openclaw-backup
bash update-backup.sh
git add .
git commit -m "Catchup: $(date +%Y-%m-%d %H:%M)"
git push origin main
```

**确认**: 推送到 https://github.com/liuxinyi985/xiatou

---

### 6️⃣ 写主动工作流逻辑
**文件**: `~/.openclaw/workspace/PROACTIVE_WORKFLOW.md`

**内容要求**:

#### 日历提醒逻辑
```python
# 伪代码
if 日历.有会议 (30 分钟内):
    发送提醒 ("bro，马上开会了：{会议标题}")
if 日历.有会议 (2 小时内):
    发送提醒 ("bro，2 小时后有会议：{会议标题}")
```

#### 邮件摘要逻辑
```python
# 伪代码
if 邮件.有紧急 (未读):
    摘要 = 生成摘要 (邮件)
    发送 ("bro，有封紧急邮件：{标题}\n{摘要}")
```

#### 文件监控逻辑
```python
# 伪代码
if 文件.被修改 (重要文件):
    记录变更 ()
    发送 ("bro，{文件} 被修改了")
```

#### 心跳检查清单
- 检查日历（未来 2 小时）
- 检查邮件（紧急未读）
- 检查文件监控日志
- 检查定时任务状态
- 发现异常立即通知

---

## ✅ 执行要求

1. **每个任务完成后写执行报告**
2. **遇到问题直接解决，不要问"可以吗"**
3. **全部完成后生成汇总报告**
4. **用中文，叫用户"bro"，别整客服腔**

---

## 📊 汇总报告格式

```markdown
# Claude Code 补作业汇总报告

**完成时间**: 2026-03-06 XX:XX

## 任务完成情况

| 任务 | 状态 | 说明 |
|------|------|------|
| 1. 飞书权限升级脚本 | ✅/❌ | ... |
| 2. openclaw.json 配置 | ✅/❌ | ... |
| 3. 定时任务测试 | ✅/❌ | ... |
| 4. EvoMap 状态检查 | ✅/❌ | ... |
| 5. 备份更新推送 | ✅/❌ | ... |
| 6. 主动工作流逻辑 | ✅/❌ | ... |

## 创建/修改的文件

- `~/.openclaw/workspace/FEISHU_PERMISSION_UPGRADE.md`
- `~/.openclaw/openclaw.json`
- ...

## 遗留问题

（如果有）

## 下一步建议

（如果有）
```

---

**开始干活！🦐**
