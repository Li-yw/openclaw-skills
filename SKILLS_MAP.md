# Agent-Skill 映射清单

OpenClaw 三个 Agent 的完整技能配置，方便新环境快速恢复。

---

## 🤖 main（小记）— 日常助手

| Skill | 类型 | 来源 | 说明 |
|-------|------|------|------|
| obsidian | 🔌 内置 | OpenClaw | Obsidian 知识库集成 |
| canvas | 🔌 内置 | OpenClaw | 网页渲染画布 |
| weather | 🔌 内置 | OpenClaw | 天气查询 |
| summarize | 🔌 内置 | OpenClaw | 视频/文章总结 |
| **diary (riji)** | 🎒 **自定义** | **本合集** | **日记自动化** |
| **personal-style** | 🎒 **自定义** | **本合集** | **个人风格规则** |
| skill-vetter-zh | 📦 第三方 | ClawHub | 技能安全审查 |
| openclaw-find-skills | 📦 第三方 | ClawHub | 技能搜索 |
| tavily-web-search | 📦 第三方 | ClawHub | 网络搜索（需Tavily API Key） |
| agent-memory | 📦 第三方 | ClawHub | 智能体记忆 |
| self-improving-agent-cn | 📦 第三方 | ClawHub | 自我改进 |
| session-resume | 🔌 内置 | OpenClaw | 会话恢复 |
| task-resume | 🔌 内置 | OpenClaw | 任务恢复 |
| resume-after-gateway-restart | 📦 第三方 | ClawHub | 重启后恢复 |
| using-superpowers-open | 📦 第三方 | ClawHub | 做事前确认需求 |
| brainstorming | 📦 第三方 | ClawHub | 创造性工作方法 |
| writing-skills | 📦 第三方 | ClawHub | 写作技能 |
| skill-from-conversation | 📦 第三方 | ClawHub | 从对话生成skill |
| **ai-news-hub** | 🎒 **自定义** | **本合集** | **AI学习日报** |
| **kb-agent** | 🎒 **自定义** | **本合集** | **知识库管家** |

## 🤖 coding（小码）— 编程助手

| Skill | 类型 | 来源 | 说明 |
|-------|------|------|------|
| github | 🔌 内置 | OpenClaw | GitHub 集成（需网络） |
| gh-issues | 🔌 内置 | OpenClaw | GitHub Issues |
| coding-agent | 🔌 内置 | OpenClaw | 编程代理 |
| python-debugpy | 🔌 内置 | OpenClaw | Python 调试 |
| spike | 🔌 内置 | OpenClaw | 技术调研 |
| diagram-maker | 🔌 内置 | OpenClaw | 图表制作 |
| tmux | 🔌 内置 | OpenClaw | 终端复用 |
| skill-creator | 📦 插件 | ClawHub | 技能创作工具 |

## 🤖 general（小杂）— 通用助手

| Skill | 类型 | 来源 | 说明 |
|-------|------|------|------|
| summarize | 🔌 内置 | OpenClaw | 视频/文章总结 |
| weather | 🔌 内置 | OpenClaw | 天气查询 |
| xurl | 🔌 内置 | OpenClaw | URL 处理 |
| taskflow | 🔌 内置 | OpenClaw | 任务流程 |
| healthcheck | 🔌 内置 | OpenClaw | 健康检查 |

---

## 安装指南

### 内置 Skill
OpenClaw 自带，无需额外操作。确保 `openclaw.json` 中 `skills` 列表已包含名称即可。

### 本合集 Skill（🎒 自定义）
```bash
# 克隆合集
git clone https://github.com/Li-yw/openclaw-skills.git
cd openclaw-skills

# 安装需要的 skill（以 personal-style 为例）
cp -r personal-style ~/.openclaw/workspace/skills/
```

然后在 `openclaw.json` 中将 skill 名称加入对应 agent 的 `skills` 列表。

### 第三方 Skill（📦 ClawHub）
从 ClawHub 安装：
```bash
openclaw hub install <skill-name>
```

### 插件 Skill（📦 插件）
```bash
openclaw hub install clawhub-skill-creator
```
