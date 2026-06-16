#!/bin/bash
# kb-agent 知识库初始化脚本
# 用法: bash scripts/init-kb.sh <目标目录> <名称> <方向> <技术栈>

set -e

TARGET="${1:-KnowledgeVault}"
NAME="${2:-用户}"
DIRECTION="${3:-AI}"
STACK="${4:-无}"

# 检查目标目录
if [ -d "$TARGET" ] && [ "$(find "$TARGET" -name "*.md" 2>/dev/null | wc -l)" -gt 0 ]; then
    echo "⚠️ 目标目录不为空，已有 $(find "$TARGET" -name "*.md" | wc -l) 个 md 文件"
    echo "   确认覆盖请先清空目录"
    exit 1
fi

# 创建目录结构
mkdir -p "$TARGET"/{1-Projects,2-Areas,3-Resources,4-Archives,_raw/已处理,_wiki,_outputs,daily,weekly,templates}

echo "✅ 目录结构已创建"

# 复制模板
SKILL_DIR="$(dirname "$(dirname "$0")")"
if [ -d "$SKILL_DIR/templates" ]; then
    cp "$SKILL_DIR/templates/"*.md "$TARGET/templates/"
    echo "✅ 模板已复制（$(ls "$SKILL_DIR/templates/"*.md | wc -l) 个）"
fi

# 复制规则指南
if [ -d "$SKILL_DIR/references" ]; then
    cp "$SKILL_DIR/references/guide-knowledge-base.md" "$TARGET/知识库使用指南.md"
    cp "$SKILL_DIR/references/record-strategy.md" "$TARGET/知识库记录策略.md"
    cp "$SKILL_DIR/references/filter-rules.md" "$TARGET/知识库内容过滤规则.md"
    echo "✅ 规则指南已复制（3 个）"
fi

# 生成首页
if [ -f "$SKILL_DIR/assets/home-template.md" ]; then
    DATE=$(date +%F)
    sed "s/{{NAME}}/$NAME/g; s/{{DIRECTION}}/$DIRECTION/g; s/{{STACK}}/$STACK/g; s/{{DATE}}/$DATE/g" \
        "$SKILL_DIR/assets/home-template.md" > "$TARGET/00-Home.md"
    echo "✅ 首页已生成"
fi

# 生成 CONTEXT.md
cat > "$TARGET/CONTEXT.md" << CONTEXTEOF
---
title: CONTEXT — AI 上下文
tags: [type/guide, ai]
created: $(date +%F)
modified: $(date +%F)
---

# AI Context File

## 知识库所有者

- **姓名：** $NAME
- **方向：** $DIRECTION
- **技术栈：** $STACK

## 知识库结构

\`\`\`
KnowledgeVault/
├── 00-Home.md              首页入口
├── CONTEXT.md              本文件
├── AGENTS-CONTEXT.md        AI 操作规则
├── 知识库使用指南.md         使用教程
├── 知识库内容过滤规则.md      什么该记什么不该记
├── 知识库记录策略.md         记录规范
├── 1-Projects/             项目笔记
├── 2-Areas/                领域笔记
├── 3-Resources/            资源 MOC
├── 4-Archives/             归档
├── _raw/                   AI 收件箱
├── _wiki/                  AI 知识百科
├── _outputs/               AI 分析报告
├── daily/                  每日笔记
├── templates/              8 种模板
└── .obsidian/              Obsidian 配置
\`\`\`
CONTEXTEOF
echo "✅ CONTEXT.md 已生成"

# 生成 AGENTS-CONTEXT.md
cp "$SKILL_DIR/references/agents-context-template.md" "$TARGET/AGENTS-CONTEXT.md"
echo "✅ AGENTS-CONTEXT.md 已生成（需个性化后使用）"

# 生成 _wiki/INDEX.md
cat > "$TARGET/_wiki/INDEX.md" << INDEXEOF
# 知识百科索引

## 学习路线
- （初始为空，等你往 _raw/ 丢内容后自动填充）

## 项目
- （初始为空）
INDEXEOF
echo "✅ _wiki/INDEX.md 已生成"

echo ""
echo "🎉 知识库初始化完成"
echo "   位置: $(realpath "$TARGET")"
echo "   用户: $NAME | 方向: $DIRECTION | 技术栈: $STACK"
echo ""
echo "   现在你可以："
echo "   ① 开始写日记 → 说 \"写日记\""
echo "   ② 开始存素材 → 发链接/文章给我"
echo "   ③ 我帮你维护 → 说 \"处理收件箱\""
