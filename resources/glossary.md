# AI 编程术语表

## A

**AI 幻觉 (AI Hallucination)**：AI 自信地输出错误信息的现象。比如虚构不存在的函数名、错误的版本号、编造事实等。

**API (Application Programming Interface)**：应用程序编程接口。在这个教程的语境中，通常指 AI 服务商提供的接口，
你通过 API 密钥调用它来使用 AI 能力。

**API 密钥 (API Key)**：一串类似 `sk-xxxx...` 的字符，用于验证你的身份。有了它，AI 服务商就知道是你在使用他们的服务。

**alias（别名）**：给一个命令起一个短名字。比如 `alias ll='ls -la'` 让你输入 `ll` 就能执行 `ls -la`。

## B

**Bash**：一种命令行解释器。Git Bash 就是 Windows 上的 Bash 实现。

**bug（缺陷）**：代码中的错误。

## C

**CLI (Command Line Interface)**：命令行界面。和 GUI（图形界面）相对，CLI 通过文字命令来操作。

**commit（提交）**：Git 中保存一次修改的操作。

**ConPTY**：Windows 10+ 提供的伪控制台技术，让终端模拟器可以正确地托管命令行程序。

**crossterm**：Rust 语言的一个跨平台终端操作库，用于构建 TUI 应用。

## D

**D3 电源状态**：PCIe 设备的深度睡眠状态。从 D3 恢复到 D0（工作状态）时，某些驱动可能崩溃。

**DNS (Domain Name System)**：域名系统，把网址（如 `github.com`）转换成 IP 地址。

**DuckDuckGo**：一个注重隐私保护的搜索引擎。

## E

**环境变量 (Environment Variable)**：操作系统级别的配置变量。PATH 就是最常用的环境变量之一。

## G

**Git**：分布式版本控制系统。

**Git Bash**：安装 Git for Windows 后附带的一个终端，提供 Linux 风格的命令行体验。

**GitHub**：全球最大的代码托管平台，基于 Git。

**GitHub Pages**：GitHub 提供的免费静态网站托管服务。

**GUI (Graphical User Interface)**：图形用户界面。你日常点来点去的窗口就是 GUI。

## I

**IME (Input Method Editor)**：输入法编辑器。Windows 上中文输入法依赖 IME。

## L

**LTS**：Long Term Support（长期支持版），比最新版更稳定，建议新手用。

## M

**Markdown**：一种轻量级标记语言，文件后缀 `.md`。GitHub 上的 README 就是用 Markdown 写的。

**MINGW64**：Minimalist GNU for Windows 的 64 位版本。Git Bash 基于它。

**Modern Standby**：Windows 10+ 的新式睡眠模式，允许系统在睡眠时保持网络连接。

## N

**Natural Earth**：一个开源的地理数据项目，提供全球各种精度的国界、河流等矢量数据。

**NDIS (Network Driver Interface Specification)**：Windows 网络驱动接口规范。

**node_modules**：Node.js 项目的依赖文件夹。通常很庞大，不应该上传到 Git。

**npm (Node Package Manager)**：Node.js 的包管理器。

## P

**包管理器 (Package Manager)**：自动安装、配置、卸载软件包的工具。

**PATH**：环境变量，列出系统搜索可执行文件的目录。

**pip**：Python 的包管理器。

**PowerShell**：Windows 的高级命令行环境和脚本语言。

**PR (Pull Request)**：GitHub 上请求别人合并你的代码修改。

**PyInstaller**：把 Python 程序打包成独立 `.exe` 文件的工具。

## R

**Raw Mode（原始模式）**：终端的一种工作模式，每个按键直接传给程序处理。TUI 应用需要此模式。

**README.md**：项目的说明文件，通常是别人打开你仓库看到的第一个东西。

**registry（注册表）**：Windows 的系统配置数据库。

**repository（仓库/Repo）**：Git 管理的项目目录。

**Rust**：一门系统编程语言，编译后直接生成机器码。CodeWhale 用 Rust 编写。

## S

**Shell**：命令行解释器。Bash、PowerShell 都是 Shell。

**Skills 系统**：Claude Code 的插件系统，可以为 AI 添加特定领域的能力。

## T

**TLS (Transport Layer Security)**：传输层安全协议。HTTPS 连接基于 TLS。

**Token**：AI 模型处理文本的基本单位。一个中文字大约等于 1-2 个 token。

**TUI (Text User Interface)**：文本用户界面。在终端里显示的全屏交互界面。

**TypeScript**：JavaScript 的超集，增加了类型系统。Claude Code 用 TypeScript 编写。

## W

**winget**：Windows 自带的包管理器。

**winpty**：Windows 上的伪终端工具，为 Git Bash 提供完整的 Windows 控制台支持。

**WLAN AutoConfig**：Windows 的无线网络自动配置服务。

**Windows Terminal**：微软开源的现代化终端应用，支持多标签页、GPU 渲染。
