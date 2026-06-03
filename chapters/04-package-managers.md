# 第 4 章：包管理器和开发环境

## 目标

读完本章后，你将了解：
- 什么是包管理器
- 如何安装 Python 和 pip
- 如何安装 Node.js 和 npm
- 如何安装 Git
- 如何安装 VS Code

---

## 4.1 什么是包管理器？

**包管理器** = 软件安装工具。你告诉它安装什么，它自动下载、安装、配置好。

类比手机上的应用商店：
- **Apple App Store** → iPhone 安装软件
- **应用宝/华为应用市场** → 安卓安装软件
- **pip** → 安装 Python 包
- **npm** → 安装 JavaScript/Node.js 包
- **winget** → Windows 通用包管理器

### 为什么需要包管理器？

假设你要装一个 Python 库来画图表。没有包管理器的话，你需要：
1. 去作者网站下载
2. 解压到某个文件夹
3. 手动配置路径
4. 处理各种依赖

有了包管理器，一行命令搞定：`pip install matplotlib`

---

## 4.2 安装 Python

**Python** 是目前最流行的编程语言之一，也是很多 AI 工具的基础。

### 下载安装

1. 打开浏览器，输入 `python.org/downloads`
2. 点击黄色大按钮 **Download Python**
3. 下载完成后，双击安装文件
4. ⚠️ **重要**：安装页面最下方，**勾选 "Add Python to PATH"**（把 Python 加到 PATH 里）
5. 点击 **Install Now**
6. 等待安装完成

### 验证安装

打开终端，输入：

```bash
python --version
```

应该输出类似 `Python 3.13.x`。如果报错"不是内部或外部命令"，说明 PATH 没配置好。

### pip：Python 的包管理器

pip 随 Python 一起安装。验证：

```bash
pip --version
```

基本用法：
```bash
# 安装包
pip install 包名

# 使用国内镜像（更快）
pip install -i https://mirrors.aliyun.com/pypi/simple/ 包名

# 查看已安装的包
pip list

# 卸载包
pip uninstall 包名
```

> ⚠️ **新手必读**：在中国大陆使用 pip 下载可能很慢。每次安装时加上 `-i https://mirrors.aliyun.com/pypi/simple/` 使用阿里云镜像，速度快很多。

---

## 4.3 安装 Node.js 和 npm

**Node.js** 是 JavaScript 的服务器端运行环境。很多 AI 编程工具（如 Claude Code）基于 Node.js。

### 下载安装

1. 打开浏览器，输入 `nodejs.org`
2. 下载 **LTS 版本**（长期支持版，更稳定）
3. 双击安装文件
4. 一路点 **Next**，保持默认选项
5. 安装完成后重启终端

### 验证安装

```bash
node --version
npm --version
```

### npm：JavaScript 的包管理器

基本用法：
```bash
# 全局安装（工具类）
npm install -g 包名

# 查看全局安装的包
npm list -g

# 卸载
npm uninstall -g 包名
```

### npm 常见问题

1. **安装速度慢**：使用国内镜像
   ```bash
   npm config set registry https://registry.npmmirror.com
   ```

2. **node_modules 缺失**：重新安装
   ```bash
   npm install -g 包名
   ```

3. **权限错误**：在以管理员身份打开的终端里执行

---

## 4.4 安装 Git

**Git** 是版本控制工具——记录你的代码每一次修改，可以随时"回到过去"。

### 下载安装

1. 打开浏览器，输入 `git-scm.com`
2. 点击 **Download for Windows**
3. 双击安装文件
4. 一路保持默认，不断点 **Next**
5. 安装完成后重启终端

### 验证安装

```bash
git --version
```

### Git 基本配置

安装后立刻配置用户名和邮箱：

```bash
git config --global user.name "你的GitHub用户名"
git config --global user.email "你的邮箱"
```

### Git Bash

安装 Git 后，你会得到一个 **Git Bash** 终端。它是一个可以在 Windows 上运行 Linux 风格命令的终端。

在终端里使用 Git Bash 风格的命令（`ls`、`cd`、`pwd` 等）比 PowerShell 更简洁。

### Git 基本操作速览

```bash
# 初始化一个仓库
git init

# 查看状态
git status

# 添加文件到暂存区
git add 文件名

# 提交
git commit -m "提交信息"

# 推送到 GitHub
git push origin main
```

---

## 4.5 安装 VS Code

**VS Code**（Visual Studio Code）是目前最流行的代码编辑器。

### 下载安装

1. 打开浏览器，输入 `code.visualstudio.com`
2. 点击 **Download for Windows**
3. 双击安装文件
4. 保持默认选项，点 **Next**
5. 安装完成后启动 VS Code

### 推荐 VS Code 扩展

打开 VS Code，点击左侧的扩展图标（四个方块），搜索并安装：

| 扩展名 | 用途 |
|--------|------|
| **Chinese (Simplified) Language Pack** | 中文界面 |
| **Python** | Python 支持 |
| **Prettier** | 代码自动格式化 |
| **Markdown Preview Enhanced** | 预览 .md 文件 |

### VS Code 内置终端

VS Code 内置了终端！按 `` Ctrl + ` ``（Tab 键上面那个键）就能打开。这样不用来回切窗口，写代码和敲命令在同一界面。

---

## 4.6 PATH 环境变量详解

你会发现很多错误信息提到"找不到命令"或"不是内部命令"——这通常和 PATH 有关。

### PATH 是什么？

PATH 是一个**文件夹列表**。当你在终端输入一个命令（比如 `python`），系统会：
1. 在这些文件夹里依次查找
2. 找到就叫执行
3. 找不到就报错"不是内部或外部命令"

### 查看当前 PATH

**Git Bash**:
```bash
echo $PATH
```

**PowerShell**:
```powershell
$env:PATH
```

### 为什么"Add to PATH"很重要？

安装 Python 时如果没勾选"Add Python to PATH"，就会报错"python 不是内部或外部命令"。

**修复方法**：重新运行安装程序，这次记得勾选，或者手动添加。

---

## 小结

**自检清单**：
- [ ] Python + pip 安装完成
- [ ] Node.js + npm 安装完成
- [ ] Git 安装并配置完成
- [ ] VS Code 安装完成
- [ ] 理解了 PATH 的概念

下一步：[第 5 章：Git 和 GitHub 实战](05-git-github.md)
