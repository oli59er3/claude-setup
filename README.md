# claude-setup

我的 Claude Code 工作结构：精简、可复用，不用大合集，不堆 hook。

## 内容
| 路径 | 装到哪 | 作用 |
|---|---|---|
| `global/CLAUDE.md` | `~/.claude/CLAUDE.md` | 全局工作约定（中文、先 plan 后执行、skill 只提醒不自装） |
| `global/settings.json` | 合并进 `~/.claude/settings.json` | 常用只读命令的权限白名单 |
| `global/skills/project-setup` | `~/.claude/skills/` | `/project-setup`：给任意项目套用下面的模板 |
| `template/` | 各项目根目录 | `CLAUDE.md` + `docs/` + `plans/` + `.claude/skills/{catchup,reflect}` |

安装脚本还会装：官方 [anthropics/skills](https://github.com/anthropics/skills) 里的 `frontend-design`、`webapp-testing`、`mcp-builder`，以及 Vercel 的 `find-skills`。

## 新设备
```bash
git clone https://github.com/oli59er3/claude-setup ~/claude-setup
~/claude-setup/install.sh
```
需要 git、jq、node。

## 每个项目的工作循环
1. `/catchup` — 开工前恢复上下文
2. 新任务 → 复制 `plans/_TEMPLATE.md` 写 plan → 确认后小步执行、每步 commit
3. `/reflect` — 收尾，把决策 / 踩坑写回 `docs/`，同类错误 ≥2 次再升格为规则或 hook

参考实现：wineshop（Shopify 店）、[multi-platform-downloader](https://github.com/oli59er3/multi-platform-downloader)。
