# 🦐 推送到 GitHub 指南

## 方式一：用 GitHub CLI (推荐)

```bash
# 1. 安装 gh (如果没装)
brew install gh

# 2. 登录 GitHub
gh auth login

# 3. 创建仓库并推送
cd ~/openclaw-backup
gh repo create xiatou-openclaw-backup --public --source=. --remote=origin --push
```

## 方式二：手动创建

```bash
# 1. 在 GitHub 上创建新仓库
# 访问 https://github.com/new
# 仓库名：xiatou-openclaw-backup
# 选 Public 或 Private 都行

# 2. 关联远程仓库并推送
cd ~/openclaw-backup
git remote add origin https://github.com/YOUR_USERNAME/xiatou-openclaw-backup.git
git branch -M main
git push -u origin main
```

## 以后更新备份

```bash
cd ~/openclaw-backup
bash update-backup.sh
git add .
git commit -m "Backup: $(date +%Y-%m-%d)"
git push
```

## 恢复配置

```bash
# 1. 克隆仓库
git clone https://github.com/YOUR_USERNAME/xiatou-openclaw-backup.git
cd xiatou-openclaw-backup

# 2. 执行恢复脚本
bash restore.sh
```

---

**⚠️ 注意**:
- 敏感信息（API keys, tokens）已被 .gitignore 排除
- 飞书凭证需要手动配置
- EvoMap node_secret 需要重新注册获取
