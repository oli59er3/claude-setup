#!/bin/bash
# 把本仓库的 Claude Code 工作结构装到这台机器的 ~/.claude/
# 用法：git clone https://github.com/oli59er3/claude-setup ~/claude-setup && ~/claude-setup/install.sh
set -e
cd "$(dirname "$0")"
C="$HOME/.claude"; B="$C/backups/claude-setup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$C/skills" "$B"

# 1. 全局 CLAUDE.md（已存在先备份）
[ -f "$C/CLAUDE.md" ] && cp "$C/CLAUDE.md" "$B/"
cp global/CLAUDE.md "$C/CLAUDE.md"

# 2. 全局 settings.json：权限白名单合并进现有配置（不覆盖其他设置）
if [ -f "$C/settings.json" ]; then
  cp "$C/settings.json" "$B/"
  jq -s '.[0] * {permissions: {allow: ((.[0].permissions.allow // []) + .[1].permissions.allow | unique)}}' \
    "$B/settings.json" global/settings.json > "$C/settings.json"
else
  cp global/settings.json "$C/settings.json"
fi

# 3. 全局 skills
cp -R global/skills/* "$C/skills/"

# 4. 官方 skills（anthropics/skills 里挑的 3 个）
M="$C/plugins/marketplaces/anthropic-agent-skills/skills"
if [ ! -d "$M" ]; then
  git clone -q --depth 1 https://github.com/anthropics/skills /tmp/anthropic-skills-$$
  M=/tmp/anthropic-skills-$$/skills
fi
for s in frontend-design webapp-testing mcp-builder; do cp -R "$M/$s" "$C/skills/"; done

# 5. find-skills（Vercel 的第三方 skill 搜索器）
[ -e "$C/skills/find-skills" ] || npx -y skills add vercel-labs/skills --skill find-skills -g -a claude-code

echo "✅ 完成。旧配置备份在 $B"
echo "   新项目里运行 /project-setup 套用结构；重启 Claude Code 生效。"
