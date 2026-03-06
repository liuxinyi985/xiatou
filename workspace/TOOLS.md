# TOOLS.md - 本机环境备忘

## 运行时

| 工具 | 路径 |
|------|------|
| Node.js | `/Users/liuxinyi/.nvm/versions/node/v24.13.0/bin/node` |
| npm | `/Users/liuxinyi/.nvm/versions/node/v24.13.0/bin/npm` |
| Go | `/Users/liuxinyi/.local/go/bin/go` |
| Python | `python3`（系统路径） |
| Chrome | `/Applications/Google Chrome.app/Contents/MacOS/Google Chrome` |

## 项目路径

| 项目 | 路径 | 说明 |
|------|------|------|
| more_channel_script | `/Users/liuxinyi/Desktop/xiaoe/more_channel_script` | Go 项目，多渠道脚本 |
| complaint-report | `/Users/liuxinyi/complaint-report` | Python 投诉报告 |
| my-ai-agent | `/Users/liuxinyi/my-ai-agent` | OpenClaw AI Agent 项目 |
| openclaw-backup | `/Users/liuxinyi/openclaw-backup` | 配置备份，推送到 GitHub |

## 常用工具

### Playwright
- 安装位置: `/tmp/pw_test/node_modules`
- 使用 Chrome: 系统 Chrome（见上）
- 脚本格式: `.cjs`（不能用 `.js`，因为 ~/package.json 有 `"type":"module"`）

### Go 编译
```bash
CGO_ENABLED=0 GOPATH=/tmp/go_path GOMODCACHE=/tmp/go_cache GOPROXY=off \
  /Users/liuxinyi/.local/go/bin/go build -o ./bin/xxx ./cmd/
```
注意: `CGO_ENABLED=0` 在 macOS 25.2.0 (Darwin) 必须加，否则 missing LC_UUID 崩溃

### OpenClaw CLI
```bash
openclaw status
openclaw gateway status
openclawmp list
openclawmp search <keyword>
openclawmp install <asset-id>
```

## 飞书配置

- **App ID**: `cli_a92d6b49f8781bce`
- **新一的 User ID**: `ou_3195eb638cb67de8644ea680beb59e26`
- **当前可用权限**: 发消息、读消息、加表情
- **缺失权限**: 日历、邮件、云文档、多维表格

## 联网工具

- `web_fetch` - 抓取指定 URL
- `browser` - 浏览器自动化
- ❌ 不用 Brave API（已废弃）

## EvoMap

- Node ID: `node_30462b2645892320`
- Node Secret: `7f88a8a8f9137d03e8d68eed7a6fe5e2332e9752fedc1ff46c7e03a9228f2d7b`
- Evolver 版本: 1.27.1
- 运行模式: 本地模式 (local)

## GitHub 备份

- 仓库: `https://github.com/liuxinyi985/xiatou`
- 本地路径: `~/openclaw-backup/`
- 推送命令: `cd ~/openclaw-backup && git add -A && git commit -m "backup" && git push`
