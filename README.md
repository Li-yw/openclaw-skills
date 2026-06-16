# OpenClaw Skills Collection 🎒

个人自用 OpenClaw Agent 技能合集。每个技能独立可用，安装到 `workspace/skills/<skill-name>/` 即可。

## Skills

| Skill | 说明 | 目录 |
|-------|------|------|
| **personal-style** | 🎨 个人使用风格设置 | `personal-style/` |
| **ai-news-hub** | 📰 AI学习日报推送 | `ai-news-hub/` |
| **kb-agent** | 📚 知识库管家（自动维护PARA知识库） | `kb-agent/` |
| **riji** | 📝 日记自动化（写作+导出1080px图片） | `riji/` |

### 🎨 personal-style
记录用户交互习惯和偏好，让 AI 助手更好地理解和适应用户。

**功能：** 习惯记录、风格分析、个性化适应
**依赖：** 无
**配置：** 编辑 `SKILL.md` 中的规则即可

### 📰 ai-news-hub
每日 AI 学习新闻推送，适合 AI 学习者。每天自动生成 3 条精选内容：
1. 🎓 **今天学什么** — 当前学习阶段的核心知识
2. 🏋️ **今日练习** — 配套动手练习
3. 👀 **知道就行** — 行业动态/新工具

**功能：** 每日知识学习推送、个人学习画像自适应
**依赖：** 无（可选 Tavily API Key 用于增强搜索）

### 📚 kb-agent
知识库自动化管家。用户只需发送素材到聊天，AI 自动完成：
- 收件箱处理（raw → 分类）
- PARA 目录更新
- 知识百科（wiki）维护
- 文件归档

**功能：** 零维护知识库、AI自动分类归档
**依赖：** 无

### 📝 riji (日记)
个人日记自动化工具。按天生成日记文本并导出 1080px 宽图片。

**功能：** 自动写日记、图片导出、风格保持
**依赖：** canvas 插件（用于图片渲染）

## 安装方法

```bash
# 克隆到 OpenClaw workspace
cd ~/.openclaw/workspace/skills/
git clone <repo-url> --depth 1

# 或单独复制需要的 skill
cp -r openclaw-skills/<skill-name> ~/.openclaw/workspace/skills/
```

然后在 `openclaw.json` 中对应 agent 的 `skills` 列表加入 skill 名称即可。

## 更多信息

详细的 Agent-Skill 映射和完整 skill 清单见 [`SKILLS_MAP.md`](./SKILLS_MAP.md)。
