---
name: kb-agent
description: >
  知识库管家。从零初始化知识库，后续自动维护：收件箱处理→分类到PARA→更新知识百科→归档。你只管扔素材，剩下的AI搞定。
metadata:
  openclaw:
    emoji: "🧠"
---

# KB-Agent（知识库管家）

## 概述

一键初始化完整的 PARA + Zettelkasten + AI 自动化知识库，后续由 AI 持续维护。你只做两件事：发内容给我、说"处理收件箱"。

---

## 首次使用

用户说"初始化知识库"时：

1. 依次问 3 个问题：
   - "你叫什么名字？什么背景？"
   - "你主要学/做什么方向？"
   - "你的技术栈？"

2. 运行初始化脚本：
   ```
   bash scripts/init-kb.sh KnowledgeVault "用户名" "方向" "技术栈"
   ```

3. 完成后告知用户，并说明后续使用方式。

## 知识库结构

初始化后生成：

```
KnowledgeVault/
├── 00-Home.md                  首页
├── CONTEXT.md                  AI 上下文
├── AGENTS-CONTEXT.md           AI 操作规则（需个性化）
├── 知识库使用指南.md            使用教程
├── 知识库记录策略.md            记录规范
├── 知识库内容过滤规则.md         内容过滤
├── 1-Projects/                 🎯 项目笔记
├── 2-Areas/                    🔄 领域笔记
├── 3-Resources/                📚 参考资源
├── 4-Archives/                 📦 归档
├── _raw/ + 已处理/             📥 收件箱
├── _wiki/                      🧠 知识百科
├── _outputs/                   📤 分析报告
├── daily/                      📝 每日笔记
├── weekly/                     📋 周复盘
└── templates/                  🧩 8 个模板
```

---

## 后续维护（三层处理策略）

### 第一层：日记处理（写日记时自动做）

用户写日记时（包括 AI 自动生成和用户手动写），AI 同步提取信息并分发：

```
用户写日记 → 写入 daily/YYYY-MM-DD.md（原始记录保留）
            → 同时提取以下信息：
              1. 学习内容 → 创建或更新 _wiki/ 对应主题
              2. 学习进度 → 更新 2-Areas 下的学习计划/进度文件
              3. 踩坑记录 → 写入 _wiki/debug-xxx.md
              4. 资源推荐 → 更新 3-Resources/学习资源索引.md
              5. 项目进展 → 更新 1-Projects/ 对应项目笔记
```

**日记本身不删、不移动、不合并。** 它是原始时间线记录，提炼的知识才分发到 PARA。

### 第二层：收件箱处理（用户说"处理收件箱"时）

```
用户发内容到微信 → 自动存到 _raw/YYYY-MM-DD_简述.md

用户说"处理收件箱" → 逐个处理 _raw/ 中未归档的文件：
  ① 读内容 → 判断类型（文章链接/代码片段/学习笔记/闪念）
  ② 如果含 URL → 读取原文
  ③ 判断归属：
     - 有明确目标 → 1-Projects/
     - 持续知识 → 2-Areas/
     - 工具/课程 → 3-Resources/
     - 已不活跃 → 4-Archives/
     - 通用知识 → _wiki/
  ④ 写摘要到 _wiki/ 对应主题
  ⑤ 检测与已有内容的关联，建立双向链接
  ⑥ 文件移入 _raw/已处理/YYYY-MM-DD/
  ⑦ 更新 _wiki/INDEX.md
```

### 第三层：跨内容关联（每次处理时顺带做）

每次处理新内容时，自动检测与已有知识的联系：
- 新知识点和已有 _wiki/ 条目相关 → 互相加链接
- 新内容和已有 PARA 笔记相关 → 互相关联
- 发现已有笔记之间的新联系 → 补充链接

---

## 互动指令表

| 你说 | 我做什么 |
|------|---------|
| "初始化知识库" | 问 3 个问题，生成完整知识库 |
| 发链接/文章/想法 | 自动存到 _raw/ |
| "处理收件箱" | 全量处理 _raw/ → 分类到 PARA + 写 _wiki/ + 关联 + 归档 |
| "写日记" | 根据今天对话生成日记存 daily/ + 同步提取信息到 PARA 和 _wiki/ |
| "xxx是什么" 知识问题 | 先查 _wiki/ → 再查 PARA → 最后才网上搜 |
| "帮我看看缺什么" | 学习盲区检测（对比 _wiki/ 和学习计划） |
| "这个踩坑存一下" | 把 bug 解决方案记到 _wiki/debug-xxx.md |

---

## 附录：日记信息提取规则

日记 → PARA/_wiki 的映射关系：

| 日记里写了 | 提取到哪 | 示例 |
|-----------|---------|------|
| "我学了XX，理解了XX" | _wiki/ 对应主题 + 2-Areas/学习计划 | _wiki/transformer + 学习计划.md |
| "做了XX项目，遇到XX坑" | 1-Projects/ 对应笔记 + _wiki/debug | 项目笔记.md + debug-torch.md |
| "发现了一个好工具/课程" | 3-Resources/学习资源索引 | 学习资源索引.md |
| "完成了XX阶段" | 2-Areas/学习计划 更新进度 | AI专业学习计划.md |
| 纯生活记录 | 不提取，保留在 daily/ | daily/日记本身 |

## 初始化脚本

脚本位于 `scripts/init-kb.sh`，接受 4 个参数：
```bash
bash scripts/init-kb.sh <目标目录> <用户名> <方向> <技术栈>
```

## 规则指南文件

- `references/guide-knowledge-base.md` → 知识库使用指南
- `references/record-strategy.md` → 知识库记录策略
- `references/filter-rules.md` → 知识库内容过滤规则
- `references/agents-context-template.md` → AI 操作规则模板

## 模板文件

`templates/` 目录下包含 8 种笔记模板（每日笔记/项目笔记/学习笔记/读书笔记/永久笔记/代码笔记/周复盘/月复盘）。
