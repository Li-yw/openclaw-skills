---
name: ai-news-hub
description: >
  Daily AI learning newsletter: what to learn today + practice + AI news. Adapts to your skill level and learning progress. MVP version.
metadata:
  openclaw:
    emoji: "📡"
    requires:
      bins: []
    # 无需任何 API key。web_search 为内置工具
    # 可选：设置 TAVILY_API_KEY 后可获取英文新闻（翻译后推送）
---

# AI News Hub — MVP

## 概述

每天 08:00 微信推送 3 条 AI 学习日报。根据你当前学习阶段推送精准内容。

**MVP 版架构：纯指令零脚本。** 后续迭代会加 Apify 深度采集、DAG 流程编排、Fallback 链。

**v1.0（当前）** — Web Search 中文搜索（必选）+ Tavily 英文搜索（可选，配 key 后生效）
**v1.1（下一版）** — 加 Apify HackerNews 深度采集（可选）
**v1.2（规划）** — DAG 流程编排 + Fallback 链 + 断点续传

---

## 用户画像（文件驱动）

Cron 隔离会话无对话历史，但通过读文件获取完整上下文。文件在 `~/ai-news/profile.md`：

```yaml
# ~/ai-news/profile.md
learning:
  stage: "stage4-opencv"
  completed: ["环境搭建","Python基础","神经网络","CNN实战"]
  next: ["OpenCV","图像分类","目标检测"]
  tech_stack: ["Python","PyTorch","Pandas","Scikit-learn"]
  direction: "CV + NLP 大模型"
  recent_struggles: []
  practice_history: []
  last_horizons_date: ""    # 上次推扩展内容的日子，避免连续推
source_weights:
  web_search_zh: 60         # 中文搜索（必选，使用内置 web_search）
  tavily_en: 40             # 英文搜索（可选，需 TAVILY_API_KEY）
push:
  time: "08:00"
  max_items: 3
  keep_english_terms: true
  link_knowledge_base: true
  vacation_mode: false
```

## Cron 触发时读的文件

```
~/ai-news/profile.md                     → 画像/阶段/偏好
KnowledgeVault/当前学习进度.md             → 确认学习阶段
KnowledgeVault/daily/ 最近 3 篇日记        → 了解近期动态
~/.openclaw/workspace/MEMORY.md          → 长期记忆
```

## 学习阶段演进策略

| 阶段 | 内容 | 推送侧重 |
|------|------|---------|
| stage1-2 | 环境/Python | 入门技巧、练手资源 |
| stage3-4 | CNN/OpenCV ✅ | **CV教程、入门项目、基础动态** |
| stage5-8 | 图像分类/检测 | CV进阶、模型对比 |
| stage9-12 | NLP/大模型 | NLP教程、大模型应用 |
| stage13-15 | 高级/前沿 | 论文速递、行业深度 |

你说"学完xxx"或我从提问/日记推断 → 自动切换。

## 信息采集

### 采集流程（MVP 版，零依赖）

```
cron触发 → 读 profile + 知识库 + MEMORY
         → 必选：web_search 中文搜索（AI 教程/实战/学习资源）
         → 可选：如果环境变量有 TAVILY_API_KEY，加搜英文并翻译
         → 合并结果
         → AI 去重 + 翻译英文 + 按阶段筛选
         → 格式化 + 存知识库
         → 推微信
```

> 本 skill 不依赖任何其他 skill。`web_search` 为 OpenClaw 内置工具。
> Tavily 仅在你配置了 `TAVILY_API_KEY` 后才启用。

### 搜索策略

**中文搜索（web_search 工具）：**
根据当前阶段扩展关键词：
- stage4-opencv: "OpenCV 入门 实战 人脸识别 图像处理 Python 教程"
- stage5-8: "图像分类 目标检测 YOLO 迁移学习"
- stage9-12: "NLP Transformer 大模型 入门"
- 通用后备: "AI 深度学习入门 学习路线 实战"

**英文搜索（Tavily，可选）：**
- 检查环境变量 `TAVILY_API_KEY` 是否存在
- 如果存在：用 Tavily 搜索 "AI deep learning tutorial news" + `days=3`
- 如果不存在：跳过英文搜索，只采中文
- 英文结果必须翻译为中文

### 关键词自动扩展

```
用户兴趣: "大模型" → 展开为 "GPT, LLM, DeepSeek, 大模型, 语言模型"
用户阶段: "stage4" → 展开为 "OpenCV, CNN, 图像处理, 计算机视觉"
```

## 推送模板

### 工作日版（标准）

```
📡 今日AI日报 ｜ 6月16日 周二
———————————————

📖 今天学什么

1. [文章标题]
   链接：原文URL
   原文：[英文]（如果原文是英文）
   需要：[前置知识]
   3-5句中文摘要，含核心内容和为什么对你有用

———————————————

💪 今日练习

2. [具体任务]
   学习策略：[策略建议]

———————————————

👀 知道就行

3. [标题]
   链接：原文URL
   原文：[英文]（如果原文是英文）
   一句话概括

———————————————
💬 "调一下"改偏好 ｜ "发1原文"取原文 ｜ "更多"加推
```

### 无内容兜底

```
📡 今日日报 | 6月16日
━━━━━━━━━━━━━━━━━

🧠 扩展视野
今天没有特别适合你阶段的新内容，
了解一两件AI圈的事：

[AI冷知识或趣闻]

━━━━━━━━━━━━━━━━━
💬 明天继续
```

### 周末版

```
📡 周末AI日报 | 6月16日(周六)
━━━━━━━━━━━━━━━━━

📖 周末推荐
[一篇轻松的内容]
→ 链接：原文URL
→ 原文：[英文]（如果原文是英文）
→ 3-5句摘要

👀 知道就行
[标题]
→ 链接：原文URL
→ 原文：[英文]（如果原文是英文）
→ 一句话概括

━━━━━━━━━━━━━━━━━
💬 周末放松看，周一恢复标准模式
```

## 日报缓存机制

每次生成的日报，在推送微信的同时必须保存两份文件：

### 1. 日报正文
```
~/ai-news/reports/YYYY-MM-DD.md
```

### 2. 素材索引（新增）
```
~/ai-news/reports/YYYY-MM-DD-sources.json
```
格式：
```json
{
  "date": "2026-06-16",
  "generated_at": "2026-06-16T09:00:00+08:00",
  "articles": [
    {
      "slot": "🎓 今天学什么",
      "title": "文章标题",
      "url": "https://...",
      "source": "来源名",
      "summary": "摘要"
    },
    {
      "slot": "👀 知道就行",
      "title": "文章标题",
      "url": "https://...",
      "source": "来源名",
      "summary": "摘要"
    }
  ]
}
```

### 读取规则

当用户说"给我看某天的日报"或"XX号的日报"时：
1. **优先从本地缓存读取** → 检查 `~/ai-news/reports/YYYY-MM-DD.md`
2. 本地有 → 直接读取并发送，**不再重新采集**
3. 本地没有 → 按标准流程重新采集生成
4. 如果用户说"刷新XX天的日报" → 忽略缓存，重新生成并覆盖

### 追问文章详情

当用户看了日报后追问某篇文章的具体内容（如"那篇Transformer文章具体怎么实现的"）：
1. **先查素材索引** → 读 `~/ai-news/reports/YYYY-MM-DD-sources.json`
2. **找到对应 URL** → 通过 `web_fetch` 直达原文
3. **回答用户** → 基于原文内容回答，不需要重新搜索
4. 如果素材索引不存在 → 按标题重新搜索

## WeChat 推送格式

### 内容规则

1. **必须带链接** — 每篇文章标题下附原文 URL，用户能点进去看全文
2. **英文来源标注** — 如果原文是英文，标题后标注 `[英文]`，用户说"发原文"时翻译后发送
3. **内容丰富度** — 每条摘要不少于 3-5 句，包括：核心内容 + 为什么对你有用
4. **练习附加学习策略** — 今日练习除了具体任务，还要加一条学习方法/策略建议

### 格式示例

每条内容按 **1. 2. 3.** 编号，用户可说"发1原文"获取特定文章的翻译版本。

```
📡 今日AI日报 | 6月16日(周二)

———————————————————

📖 今天学什么

1. 从零读懂Transformer！PyTorch手把手实现
   链接：https://blog.csdn.net/xxx
   原文：[英文]（如果是英文）
   需要：[Python基础+CNN概念]
   这篇文章从零讲解Transformer的完整实现，包括
   self-attention机制、QKV计算、多头注意力、
   位置编码等核心概念。全部配有PyTorch代码。

———————————————————

💪 今日练习

2. 回答：self-attention和CNN本质区别？
   Transformer为什么要位置编码？
   学习策略：先画图理解整体架构。

———————————————————

👀 知道就行

3. Anthropic推出Claude Corps计划 [英文]
   链接：原文URL
   了解即可，以后学大模型会接触到

———————————————————
💬 "调一下"改偏好 ｜ "发"+序号+"原文" 获翻译
```

> 用户可以说"发1原文""发2原文"获取对应序号文章的翻译版本。"发3原文"获取知道就行的内容。

## 手动交互

| 你说 | 我做什么 |
|------|---------|
| "今天的AI日报" | 立即触发一次 |
| "XX号的日报" / "给我看XX号" | 先从本地缓存读取，没有再采集 |
| "刷新XX天的日报" | 忽略缓存，重新采集生成 |
| "发1原文" "发2原文" "发3原文" | 发对应序号文章的原文（如英文则翻译后发） |
| "发原文" | 把所有英文文章的翻译版本一起发给你 |
| "调一下推送" | 修改 profile |
| "更多资源" | 加推 2 条不限阶段的 |
| "我学完[阶段]了" | 更新 photos + 切策略 |
| "暂停推送3天" | 跳过接下来 3 次 cron |
| "回来了" | 取消 vacation_mode |

## 错误处理（MVP 版）

| 情况 | 行为 |
|------|------|
| 中文搜索 0 条 | 跳过中文管道，只用英文（翻译） |
| 英文搜索 0 条（未配 Tavily） | 只用中文管道（正常行为） |
| 全部 0 条 | 推"扩展视野"兜底内容 |
| 筛选后 < 3 条 | 有几条发几条，补足扩展内容 |
| 知识库不可写 | 跳过存库，直接推 |
| 全部失败 | 不发任何消息（避免每天都收到"没内容"的噪音） |

### 工作日版（标准）

```
📡 今日AI日报 ｜ 6月16日 周二
———————————————————

📖 今天学什么

1. [标题]
   链接：原文URL
   原文：[英文]（如果原文是英文）
   需要：[前置知识]
   3-5句摘要

———————————————————

💪 今日练习

2. [具体任务]

———————————————————

👀 知道就行

3. [标题]
   链接：原文URL
   原文：[英文]（如果原文是英文）
   一句话概括

———————————————————
💬 "调一下"改偏好 ｜ "发1原文"取原文 ｜ "更多"加推
```

### 无内容兜底

```
📡 今日日报 | 6月16日
━━━━━━━━━━━━━━━━━

🧠 扩展视野
今天没有特别适合你阶段的新内容，了解一两件AI圈的事：

[AI冷知识或趣闻]
━━━━━━━━━━━━━━━━━
💬 明天继续
```

## 目录结构

```
skills/ai-news-hub/
├── SKILL.md                     ← 主指令（当前文件）
├── templates/                   ← 第二版加
│   ├── daily-report-workday.md
│   ├── daily-report-weekend.md
│   ├── daily-report-vacation.md
│   └── daily-report-fallback.md
└── references/                  ← 第二版加
    ├── profile-template.md
    ├── keyword-expansion.md
    └── stage-mapping.md
```
