# MEMORY.md - 虾头的长期记忆

> 只在主会话（直接和新一聊天）时加载。群聊/共享场景不加载。
> 这是精华提炼，不是流水账。

---

## 关于新一

### 基本事实
- 在小鹅通孵化中心工作，做新产品探索
- 关注 AI 应用落地，对 Agent 系统有较深理解
- 用 Go 和 Python 开发，也会用 Claude Code 辅助
- 喜欢折腾自动化工具，属于"能搞就自己搞"的类型

### 沟通偏好（已验证）
- 叫 bro，直接说事，骚气一点没关系
- 不喜欢被动 AI，要主动
- 讨厌每次 exec 都问"可以吗"
- 下班后更放松，可以扯淡

### 兴趣点
- 股票（科技/AI 板块为主）
- AI 行业动态（每天都关注）
- 自动化 / Agent 系统
- 新产品方向探索

---

## 系统状态（2026-03-06 更新）

### 已安装资产
- 三层记忆、语义记忆搜索、context-memory-manager v2
- autonomous-evolution-suite、proactive-agent、self-improvement
- persona-auto-install-skill、openclaw-cron-guard、model-health-check
- file-watcher（trigger）、outbound-privacy-guard、openclaw-install-security-gate
- openclawmp（CLI）、elephant.ai、evomap

### 定时任务（7 个）
- 08:30 股票分析 → 飞书 direct
- 09:00 水产市场主动发现 → 飞书 direct
- 10:00 进化日报 → 飞书 direct
- 18:00 信号采集 → 最后会话
- 20:00 Contributor 每日发布 → 最后会话
- 21:00 AI 日报 → 飞书 direct
- 周一 11:00 周清理 → 最后会话

### 飞书权限（缺口）
当前只有发/读消息。缺日历、邮件、文档、多维表格权限。
这是虾头没法主动工作的最大瓶颈。新一需要去飞书开放平台添加权限。

---

## 待解决问题

### P0 - 飞书权限
飞书缺日历/邮件权限，导致心跳的日历/邮件检查形同虚设。
需要新一去飞书开放平台申请：
```
calendar:calendar:readonly
mail:mail:readonly
drive:drive:readonly
bitable:bitable:readonly
```

### P1 - 语义记忆激活
已安装 semantic memory skill，但没配置向量数据库。
目前记忆靠关键词匹配，效果有限。

### P2 - 已知 Bug（v2026.3.2）
- Issue #37048: parallel_tool_calls 导致工具调用失败（暂时影响不大）
- Issue #37037: HEARTBEAT.md 路径错误（已验证本地正常）

---

## 学到的东西

### OpenClaw 配置
- `gateway.elevated/allowNetwork/allowFileSystem/backgroundExec` 在 v2026.3.2 已废弃
- `features` 顶级字段在 v2026.3.2 已废弃
- Brave API 已废弃，联网用 web_fetch + browser
- `.cjs` 扩展名用于 Node.js 脚本（因为 ~/package.json 有 "type":"module"）

### 本机环境
- Go: `/Users/liuxinyi/.local/go/bin/go`，CGO_ENABLED=0 必须（macOS 26.2 兼容）
- Node: `/Users/liuxinyi/.nvm/versions/node/v24.13.0/bin/node`
- Playwright: `/tmp/pw_test/node_modules`，Chrome 用系统 Chrome

---

_最后更新：2026-03-06_
