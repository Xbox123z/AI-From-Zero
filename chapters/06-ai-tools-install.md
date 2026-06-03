# 第 6 章：AI 编程工具安装与配置

## 目标

读完本章后，你将：
- 了解 AI 编程助手的工作方式
- 会获取 API 密钥
- 安装并配置 AI 编程终端工具
- 了解终端 TUI（文本用户界面）的基本概念

---

## 6.1 AI 编程工具是什么？

AI 编程工具是一类运行在**终端**里的程序，你可以用自然语言告诉它要做什么，它会帮你：
- 写代码
- 改 bug
- 搜索文件
- 执行命令
- 管理项目

它就像一个懂编程的助手，随时待命。

### 工作原理

```
你的文字指令 → AI 模型（云端） → 思考 → 回复 + 执行操作
```

你输入自然语言（中文/英文都可以），AI 模型在云端理解你的意图，然后返回答案或执行你允许的操作。

### 主流 AI 编程工具

| 工具 | 实现语言 | 特点 |
|------|---------|------|
| Claude Code | TypeScript/Node.js | 功能全面、生态丰富 |
| CodeWhale | Rust | 启动快、多模型支持 |
| GitHub Copilot | 闭源 | 嵌入 VS Code 使用 |

本教程以 Claude Code 为主进行讲解（它目前功能最完整），同时也会介绍其他工具。

---

## 6.2 API 密钥：你的入场券

要使用 AI 编程工具，你需要一个 **API 密钥**。

### 什么是 API 密钥？

API 密钥就像一把钥匙。你拿着这把钥匙去 AI 提供商那里"开门"，他们验证你身份后提供 AI 服务。

它看起来像这样：`sk-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx`

> ⚠️ **绝对不要把你的 API 密钥分享给任何人！** 也绝对不要上传到 GitHub！别人拿到你的密钥可以以你的名义使用 AI，花你的钱。

### 如何获取 API 密钥

#### 方式一：DeepSeek API（推荐，国内可用）

1. 打开浏览器，访问 `platform.deepseek.com`
2. 注册账号（用手机号或邮箱）
3. 登录后进入控制台
4. 点击左侧 **API Keys**
5. 点击 **创建 API Key**
6. 复制生成的密钥（**只显示一次，立刻保存好！**）

> DeepSeek API 在国内可直接访问，价格便宜，性价比高。

#### 方式二：其他 API 提供商

| 提供商 | 网址 | 特点 |
|--------|------|------|
| DeepSeek | platform.deepseek.com | 性价比最高，国内直达 |
| 阿里云百炼 | bailian.console.aliyun.com | 阿里云生态，有免费额度 |
| 智谱 AI | open.bigmodel.cn | GLM 模型，国内直达 |
| Anthropic | console.anthropic.com | Claude 模型原厂（需要海外网络） |

**新手建议**：先用 DeepSeek，最容易获取和配置。

---

## 6.3 安装 Claude Code

### 通过 npm 安装

```bash
npm install -g @anthropic-ai/claude-code
```

安装完成后验证：
```bash
claude --version
```

应该显示版本号。

### 配置 API 密钥

Claude Code 的配置在 `~/.claude/settings.json` 文件中。

#### 基础配置（使用 DeepSeek 作为后端）

创建或编辑 `~/.claude/settings.json`：

```json
{
  "env": {
    "ANTHROPIC_BASE_URL": "https://api.deepseek.com/anthropic",
    "ANTHROPIC_AUTH_TOKEN": "sk-你的DeepSeek密钥",
    "ANTHROPIC_MODEL": "deepseek-v4-pro",
    "ANTHROPIC_SMALL_FAST_MODEL": "deepseek-v4-flash"
  }
}
```

> ⚠️ 把 `sk-你的DeepSeek密钥` 替换成你实际获取的密钥。

### 使用方法

在终端输入 `claude` 即可启动。

在 Claude Code 中，你可以直接用中文对话：
- "帮我创建一个网页"
- "这段代码为什么报错"
- "搜索项目里所有用到 API 的地方"

---

## 6.4 安装 CodeWhale TUI

CodeWhale 是另一个 AI 编程工具，使用 Rust 编写，启动更快。

### 安装方式

#### 方式一：从 GitHub Releases 下载

1. 打开 `github.com/Hmbown/CodeWhale/releases`
2. 下载最新的 Windows 版本（`.exe` 文件）
3. 放到一个文件夹，比如 `D:\tools\`
4. 把该文件夹加入 PATH

#### 方式二：通过 npm

```bash
npm install -g codewhale
```

### 配置

创建 `~/.codewhale/config.toml`：

```toml
api_key = "sk-你的DeepSeek密钥"
auth_mode = "api_key"
provider = "deepseek"
default_text_model = "deepseek-v4-pro"
```

### 启动

在终端输入 `codewhale-tui` 启动。

---

## 6.5 终端 TUI 的基本概念

### 什么是 TUI？

TUI = Text User Interface（文本用户界面）

和 GUI（图形用户界面，你日常点击的窗口）不同，TUI 完全在**终端**里运行，用键盘操作。

当你启动 AI 编程工具，它会在终端里显示一个全屏界面：
- 上半部分是对话区（显示你和 AI 的对话）
- 下半部分是输入区（你打字的地方）
- 可能有侧边栏显示文件列表

### TUI 的基本操作

| 操作 | 方法 |
|------|------|
| 输入文字 | 直接打字 |
| 发送消息 | 按 Enter |
| 换行 | `Ctrl + Enter` 或 `Shift + Enter` |
| 退出 | `/exit` 或按 `Ctrl + C` |
| 切换面板 | `Tab` 键 |
| 滚动历史 | PageUp / PageDown |

---

## 6.6 让 AI 工具更好用：快捷命令

你可以设置终端别名（alias），用简短命令启动 AI 工具。

### Git Bash（编辑 `~/.bashrc`）

```bash
# 用 ds 作为 CodeWhale 的快捷命令
ds() {
    winpty /你的安装路径/codewhale-tui.exe "$@"
}
```

### PowerShell（编辑 PowerShell Profile）

用 `notepad $PROFILE` 打开配置文件，添加：

```powershell
function ds {
    & D:\你的安装路径\codewhale-tui.exe $args
}
```

> ⚠️ 路径要改成你实际的安装路径。

---

## 6.7 安全提醒

1. **API 密钥绝对不能上传到 GitHub**
   - 用环境变量或配置文件管理密钥
   - 不要把密钥写在代码里
   - `.gitignore` 文件里加上包含密钥的文件名

2. **理解 AI 工具的操作权限**
   - AI 工具可以读写文件、执行命令
   - 在你不熟悉的目录里使用 AI 工具时要小心
   - 不要对 AI 工具开放所有权限而不加限制

3. **注意使用成本**
   - 大多数 API 按使用量收费
   - 使用前先了解价格
   - DeepSeek 目前性价比最高

---

## 小结

**自检清单**：
- [ ] 了解 AI 编程工具的基本概念
- [ ] 获取了至少一个 API 密钥
- [ ] 安装了至少一个 AI 编程工具
- [ ] 配置好了基本设置
- [ ] 知道如何设置快捷命令
- [ ] 理解了安全注意事项

下一步：[第 7 章：AI 辅助编程实战](07-ai-coding-practice.md)
