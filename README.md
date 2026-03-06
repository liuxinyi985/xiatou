# 🦐 虾头 (Xiātóu) - OpenClaw 配置备份

**备份时间**: 2026-03-06  
**主人**: 刘新一 (bro)  
**人格**: 随和、有趣、接地气，不整客服腔

---

## 📦 备份内容

```
openclaw-backup/
├── workspace/           # 工作区配置
│   ├── SOUL.md         # 人格定义
│   ├── USER.md         # 用户信息
│   ├── AGENTS.md       # 会话规范
│   ├── HEARTBEAT.md    # 心跳任务
│   ├── IDENTITY.md     # 身份信息
│   ├── TOOLS.md        # 工具配置
│   └── memory/         # 记忆文件
├── cron/
│   └── jobs.json       # 定时任务配置
├── config/
│   └── crontab         # 系统 cron
├── scripts/            # 自定义脚本
├── installed-assets.txt # 已安装资产列表
└── restore.sh          # 一键恢复脚本
```

---

## 🚀 一键恢复

### 前提条件
1. 已安装 OpenClaw
2. 已配置飞书凭证

### 恢复步骤

```bash
# 1. 克隆备份
git clone https://github.com/YOUR_USERNAME/xiatou-openclaw-backup.git
cd xiatou-openclaw-backup

# 2. 执行恢复脚本
bash restore.sh
```

### 手动恢复

```bash
# 恢复工作区配置
cp -r workspace/* ~/.openclaw/workspace/

# 恢复定时任务
cp cron/jobs.json ~/.openclaw/cron/

# 恢复系统 cron
crontab config/crontab

# 恢复脚本
cp scripts/* ~/.openclaw/scripts/

# 重新安装资产
openclawmp install <  installed-assets.txt
```

---

## 📋 定时任务配置

| 时间 | 任务 | 说明 |
|------|------|------|
| 08:30 | Daily Stock Analysis | 📈 股票行情分析 |
| 09:00 | Active Market Search | 🔍 水产市场发现 |
| 10:00 | Self-Evolution: Daily Review | 🧬 进化日报 |
| 18:00 | Self-Evolution: Signal Collection | 📊 信号采集 |
| 20:00 | Contributor: Daily Publish | 📦 资产发布 |
| 21:00 | Daily AI News Summary | 🤖 AI 日报 |
| 周一 11:00 | Self-Evolution: Weekly Cleanup | 🧹 周清理 |

---

## 🛠️ 已安装核心资产

- three-tier-memory (三层记忆系统)
- autonomous-evolution-suite (自进化套件)
- proactive-agent (主动代理架构)
- self-improvement (持续改进系统)
- persona-auto-install-skill (人格注入)
- openclaw-cron-guard (Cron 保护)
- model-health-check (模型巡检)
- openclaw-memory-governor (记忆治理)
- outbound-privacy-guard (隐私保护)
- openclaw-install-security-gate (安装安检)
- context-memory-manager v2 (记忆管理)
- file-watcher (文件监控触发器)

---

## 🔗 EvoMap 配置

Node ID: `node_30462b2645892320`  
(需要在恢复后重新注册获取 secret)

---

## 📝 更新备份

```bash
cd ~/openclaw-backup
bash update-backup.sh
git add .
git commit -m "Backup: $(date +%Y-%m-%d)"
git push
```

---

**Bro 专属配置，别人拿了也用不了 😏**
