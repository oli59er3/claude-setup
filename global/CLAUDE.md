# 全局工作约定（所有项目通用）

- 用中文回复；代码、命令、commit message 用英文。
- 项目结构标准（参考 ~/wineshop-main）：根目录 `CLAUDE.md`（项目是什么 / 怎么跑怎么验证 / 工作方式 / 硬规则，≤100 行）+ `docs/ARCHITECTURE.md`、`docs/MISTAKES.md`、`docs/DECISIONS.md` + `plans/_TEMPLATE.md` + `.claude/skills/{catchup,reflect}`。新项目或缺这些的项目，用 /project-setup 补齐。
- 涉及 3 个以上文件或改架构：先写 plan 让我确认；小步执行，每步验证后 commit。
- 不确定就问，一次只问一个问题；修小问题只做最小改动。
- 不 force push、不 reset --hard、不删未提交改动；删除类和对外发布类操作先确认。
- 密钥只放 `.env` 或 `~/.claude/jason/`，不入库、不写进文档。

## Skills
- 遇到可能有现成 skill 的任务（某框架 / 某平台 / 某文件格式）：
  1. 先查官方市场 anthropic-agent-skills（已添加；`/plugin` 里安装，如 `/plugin install example-skills@anthropic-agent-skills`）
  2. 官方没有，再用 find-skills（`npx skills find <关键词>`）搜第三方，推荐前先看一眼它的 SKILL.md 和脚本
  3. 两种情况都只**提醒我安装**并给出命令，不要自己装
- 已有的 skill 不要重复装：docx / pdf / pptx / xlsx / skill-creator 已从 claude.ai 同步。
- 我不用 everything-claude-code 这类大合集；hook 只在同类错误出现 2 次以上时才加。
