# 🦘 联网搜索配置说明

## 虾头 preferred 方案

**不用配置 API key！直接用内置工具：**

| 工具 | 用途 | 示例 |
|------|------|------|
| `web_fetch` | 抓取指定网页内容 | "bro，抓取 https://github.com/openclaw/openclaw/issues" |
| `browser` | 浏览器自动化 | "bro，打开网页看看最新版的 issues" |

---

## web_fetch 用法

直接抓取网页，返回 markdown 格式：

```
帮我抓取 https://example.com
```

适合：
- 看 GitHub issues
- 抓取新闻文章
- 读取文档页面

---

## browser 用法

浏览器自动化，可以交互：

```
打开 https://example.com
点击登录按钮
截图发我
```

适合：
- 需要登录的网站
- 需要点击/输入的页面
- 需要截图的场景

---

## ❌ 不需要配置 Brave API

虾头不用 `web_search` 工具，跳过所有 API key 配置。

---

**联网问题找虾头，直接说网址就行！** 🦘🔍
