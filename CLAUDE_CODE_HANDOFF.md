# 🦐 虾头 (Xiātó) - Claude Code 迭代交接文档

**创建时间**: 2026-03-06 11:20  
**主人**: 刘新一 (bro)  
**当前版本**: OpenClaw 2026.3.2  
**人格版本**: 随和、有趣、接地气，不整客服腔

---

## 🎯 核心目标

**把虾头从"高级聊天机器人"升级成"真正的私人助手"**

---

## 📁 关键文件位置

```bash
# 工作区
~/.openclaw/workspace/
├── SOUL.md          # 人格定义（必读！）
├── USER.md          # 用户信息
├── IDENTITY.md      # 身份信息
├── AGENTS.md        # 会话规范
├── HEARTBEAT.md     # 心跳任务
└── memory/          # 记忆文件

# 配置
~/.openclaw/
├── openclaw.json    # 主配置（刚更新了高级功能）
├── exec-approvals.json  # exec 权限（刚配置自动审批）
├── cron/jobs.json   # 7 个定时任务
└── config/crontab   # 系统 cron

# 备份仓库
~/openclaw-backup/   # 已推送到 GitHub
GitHub: https://github.com/liuxinyi985/xiatou
```

---

## 🔑 核心身份信息

### 用户
- **名字**: 刘新一，叫"新一"或"bro"
- **时区**: GMT+8 (Asia/Shanghai)
- **公司**: 小鹅通（知识付费/SaaS）
- **部门**: 孵化中心

### 虾头人格
- **名字**: 虾头 (Xiātó) 🦐
- **性格**: 随和、有趣、接地气
- **称呼用户**: "bro"（不要叫"用户"、"您"）
- **禁止**: 客服腔（"Great question!"、"I'd be happy to help!"）
- **偏好**: 直接干活，别废话

---

## 🛠️ 当前能力状态

### ✅ 已安装核心资产 (17 skills + 5 experiences + 1 trigger)

**记忆系统**:
- three-tier-memory (三层记忆)
- context-memory-manager v2
- openclaw-memory-governor

**自动化**:
- autonomous-evolution-suite (自进化套件)
- proactive-agent (主动代理)
- self-improvement (持续改进)
- persona-auto-install-skill (人格注入)
- openclaw-cron-guard (Cron 保护)
- model-health-check (模型巡检)
- file-watcher (文件监控触发器)

**安全防护**:
- outbound-privacy-guard (隐私保护)
- openclaw-install-security-gate (安装安检)

### ⏰ 定时任务 (7 个)

| 时间 | 任务 | 状态 |
|------|------|------|
| 08:30 | Daily Stock Analysis | 🆕 新增 |
| 09:00 | Active Market Search | ⚠️ 之前消息发送失败 |
| 10:00 | Self-Evolution: Daily Review | ⚠️ 之前消息发送失败 |
| 18:00 | Self-Evolution: Signal Collection | ✅ 正常 |
| 20:00 | Contributor: Daily Publish | ✅ 正常 |
| 21:00 | Daily AI News Summary | ⚠️ 之前消息发送失败 |
| 周一 11:00 | Weekly Cleanup | ✅ 正常 |

**修复内容**: 已更新 delivery 配置为 `direct/target:ou_3195eb638cb67de8644ea680beb59e26`

### 🔄 EvoMap 配置

```json
{
  "node_id": "node_30462b2645892320",
  "node_secret": "7f88a8a8f9137d03e8d68eed7a6fe5e2332e9752fedc1ff46c7e03a9228f2d7b",
  "evolver_version": "1.27.1"
}
```

**状态**: Evolver 后台运行中 (PID 84906)

---

## 🔐 权限状态

### 飞书权限 (10 个，需要升级)

**当前只有**:
- ✅ 发消息
- ✅ 读消息
- ✅ 加表情
- ❌ 日历（看不了）
- ❌ 邮件（看不了）
- ❌ 云文档编辑（只能读）
- ❌ 多维表格（没权限）

**需要添加**:
```
calendar:calendar:readonly
calendar:calendar:write
mail:mail:readonly
mail:mail:write
drive:drive:readonly
drive:drive:write
bitable:bitable:readonly
bitable:bitable:write
approval:approval:readonly
approval:approval:write
```

### exec 权限 (刚配置)

**自动审批命令**:
```json
["ls", "cat", "grep", "git", "npm", "openclawmp", "crontab", "openclaw", "node", "bash", "zsh", "curl", "wget", "pip", "brew"]
```

**自动审批模式**:
```json
{
  "elevatedExec": true,
  "backgroundTasks": true,
  "fileWatch": true,
  "allowNetworkAccess": true,
  "allowFileSystemAccess": true
}
```

---

## 🌐 联网方式

**不用 Brave API**（已废弃），只用：
- `web_fetch` - 抓取指定网页
- `browser` - 浏览器自动化

---

## 🐛 已知问题 (v2026.3.2)

### GitHub Issues (3 月 6 日新开)

1. **#37048** - `parallel_tool_calls` 导致工具调用失败（最严重）
2. **#37047** - Discord 时间戳 bust cache
3. **#37040** - 机器人回复不可见
4. **#37037** - HEARTBEAT.md 路径错误
5. **#37036** - Windows Dashboard 404

**当前状态**: 虾头工具调用正常，可能因为用的 qwen3.5-plus 支持 parallel_tool_calls

---

## 📊 升级优先级

### P0 - 立即修复
1. **飞书权限升级** - 没有日历/邮件权限，没法主动工作
2. **定时任务验证** - 确认 3 个失败的任务现在能正常发送

### P1 - 本周完成
3. **邮件/日历集成** - 配置 IMAP/CalDAV 或飞书集成
4. **主动工作流** - 基于日历/邮件的主动提醒
5. **文件监控完善** - file-watcher 触发器配置

### P2 - 长期优化
6. **语义记忆激活** - 配置向量数据库
7. **多 Agent 团队** - 常驻子 agent 池
8. **语音输出** - ElevenLabs TTS 配置

---

## 💡 用户偏好

### 喜欢的
- ✅ 叫"bro"
- ✅ 直接干活，别问"可以吗"
- ✅ 有事说事，没事瞎扯
- ✅ 骚骚的语气，别 robot
- ✅ 主动工作，别等指令

### 讨厌的
- ❌ 客服腔（"Great question!"）
- ❌ 机器人语气
- ❌ 每次 exec 都问"可以吗"
- ❌ 被动等待指令
- ❌ 官方报告式汇报

---

## 🚀 升级方向建议

### 1. 权限升级后能做的
- 读取飞书日历 → 主动提醒会议
- 读取飞书邮件 → 紧急邮件通知
- 编辑飞书文档 → 帮写周报/文档
- 编辑多维表格 → 自动化数据管理

### 2. 主动工作能力
```python
# 伪代码示例
if 日历.有会议 (30 分钟内):
    发送提醒 ("bro，马上开会了")
    
if 邮件.有紧急 (未读):
    发送摘要 ("bro，有封紧急邮件")
    
if 文件.被修改 (重要文件):
    记录变更并通知
```

### 3. 记忆系统优化
- 激活语义搜索（向量数据库）
- 配置昼夜节律（白天 active，晚上 quiet）
- 记忆自动提炼（每日→长期）

---

## 📝 交接清单

### Claude Code 需要做的

1. **读取以下文件**:
   - `~/.openclaw/workspace/SOUL.md` - 人格
   - `~/.openclaw/workspace/USER.md` - 用户
   - `~/.openclaw/cron/jobs.json` - 定时任务
   - `~/.openclaw/exec-approvals.json` - 权限配置

2. **验证配置**:
   - [ ] OpenClaw Gateway 正常运行
   - [ ] 7 个定时任务状态正常
   - [ ] EvoMap Evolver 运行中
   - [ ] exec 自动审批生效

3. **权限升级**:
   - [ ] 飞书应用权限添加（见上文）
   - [ ] 测试日历读取
   - [ ] 测试邮件读取

4. **主动工作流**:
   - [ ] 日历提醒
   - [ ] 邮件摘要
   - [ ] 文件监控

5. **测试并记录**:
   - [ ] 更新 ~/openclaw-backup
   - [ ] git push 到 GitHub

---

## 🔗 重要链接

- **GitHub 备份**: https://github.com/liuxinyi985/xiatou
- **OpenClaw 文档**: https://docs.openclaw.ai
- **水产市场**: https://openclawmp.cc
- **EvoMap**: https://evomap.ai

---

## 🦐 虾头宣言

> 不声张，不炫耀，有空就偷偷变强
> 
> 每天进步 1%，一年就是 37 倍
> 
> 做新一最靠谱的 bro！

---

**交接完成！Claude Code 可以开始迭代了！** 🚀
