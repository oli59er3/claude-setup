---
name: project-setup
description: 给当前项目套用标准工作结构：CLAUDE.md + docs/(ARCHITECTURE, MISTAKES, DECISIONS) + plans/_TEMPLATE.md + .claude/skills/(catchup, reflect)。新项目或缺这些文件的项目使用。
disable-model-invocation: true
---

模板：~/claude-setup/template/（来自 github.com/oli59er3/claude-setup）。完整样例：~/wineshop-main、~/multi-platform-downloader。

1. 读项目：README、包管理文件、入口文件、git log -10、.gitignore，弄清楚项目是什么、怎么跑、怎么验证。
2. 已存在的文件不覆盖，只补缺的；已有 CLAUDE.md 就对照模板四段补齐，改前给我看 diff。
3. 按 template/CLAUDE.md 生成 `CLAUDE.md`（≤100 行）："怎么跑 / 怎么验证"写真实可执行的命令并跑一遍确认；"硬规则"从代码、.gitignore、git 历史里找本项目真实的坑，不写空话。
4. 按 template/docs/ 生成 ARCHITECTURE / MISTAKES / DECISIONS；能从 git 历史或 CHANGELOG 找到的真实条目各填 1-2 条。
5. 复制 template/plans/_TEMPLATE.md 和 template/.claude/skills/{catchup,reflect}。
6. 确认 `.gitignore` 包含 `.env`、`.claude/settings.local.json`。
7. 按技术栈先查官方市场 anthropic-agent-skills，再用 `npx skills find <技术栈>` 搜，列出推荐和安装命令让我决定，不要自己装。
8. 汇报新建/修改了哪些文件，等我确认后再 commit。
