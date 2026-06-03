# 第 2 章：终端和命令行入门

## 目标

读完本章后，你将了解：
- 什么是"终端"和"命令行"
- 为什么程序员离不开终端
- 如何安装 Windows Terminal
- 什么是 Git Bash 和 PowerShell
- 基本命令：cd、ls、mkdir

---

## 2.1 什么是终端？

终端（Terminal）是一个**文字界面**，你输入命令，电脑执行并返回结果。

你可能已经习惯了在 Windows 上**点来点去**（图形界面）。终端是另一种方式——**打字来操作电脑**。

### 为什么需要终端？

很多开发工具**没有图形界面**，只能在终端里用：
- Python、Node.js 的包管理器（pip、npm）
- Git（版本控制）
- AI 编程助手（Claude Code、CodeWhale 等）
- 各种开发框架的命令行工具

**程序员**一天中大部分时间都在终端里工作。

---

## 2.2 安装 Windows Terminal

Windows 自带的终端不好用。我们装一个更好的。

### 方法一：Microsoft Store（推荐）

1. 点击任务栏的"开始"按钮
2. 输入 `Microsoft Store`，打开
3. 在商店里搜索 `Windows Terminal`
4. 点击"安装"
5. 安装完成后，在开始菜单搜索 `Windows Terminal` 打开

### 方法二：使用 winget

如果你已经能打开终端（比如 PowerShell），输入：

```powershell
winget install Microsoft.WindowsTerminal
```

> **什么是 winget？** winget 是 Windows 自带的包管理器，类似手机上的应用商店。

---

## 2.3 认识 Windows Terminal 界面

打开 Windows Terminal 后你会看到：

- **标签页**：顶部，可以同时打开多个终端窗口
- **内容区**：黑色背景，白色文字
- **提示符**：类似 `PS C:\Users\你的用户名>` ——这就是"命令行提示符"，表示电脑在等你输入命令
- **光标**：提示符后面闪烁的竖线，输入的文字会出现在这里

> 如果看到的是蓝色背景的 PowerShell 窗口，也是正常的。Windows Terminal 默认打开的就是 PowerShell。

---

## 2.4 两种终端：PowerShell vs Git Bash

在 Windows 上，主要有两种终端：

| | PowerShell | Git Bash |
|---|---|---|
| **后缀** | `.ps1` 脚本 | `.sh` 脚本 |
| **命令风格** | `Get-ChildItem` | `ls` |
| **来源** | Windows 自带 | 安装 Git 后附带 |
| **用途** | Windows 系统管理 | 开发用（Linux 风格命令） |

**新手建议**：两个都要会用。日常开发用 Git Bash（命令更简洁），Windows 系统操作用 PowerShell。

### 如何在 Windows Terminal 中打开 Git Bash

1. 首先确保安装了 Git（后面会教）
2. 在 Windows Terminal 中，点击标签页旁边的 `+` 下拉按钮
3. 选择 "Git Bash"

---

## 2.5 你的第一个命令

打开终端，输入以下命令，然后按 `Enter`（回车）：

```bash
whoami
```

它会显示你的 Windows 用户名。恭喜，你执行了人生中第一个终端命令！

再试试这些：

```bash
# 显示当前日期
date

# 清空屏幕
clear
```

---

## 2.6 基本导航命令

终端里，你总是在**某个文件夹**中。这叫做"当前工作目录"。

| 命令 | 功能 | 示例 |
|------|------|------|
| `pwd` | 显示当前在哪个文件夹 | `pwd` |
| `ls` | 列出当前文件夹的内容 | `ls` |
| `cd 文件夹名` | 进入某个文件夹 | `cd Desktop` |
| `cd ..` | 返回上一级文件夹 | `cd ..` |
| `cd ~` | 回到用户主目录 | `cd ~` |

试着手动操作：

```bash
# 1. 看看你现在在哪里
pwd

# 2. 看看当前目录有什么
ls

# 3. 进入桌面
cd Desktop

# 4. 看看桌面有什么文件
ls

# 5. 回到主目录
cd ~
```

---

## 2.7 创建、复制、删除

| 命令 | 功能 | 示例 |
|------|------|------|
| `mkdir 名称` | 创建新文件夹 | `mkdir my-project` |
| `touch 文件名` | 创建空文件 | `touch hello.txt` |
| `cp 源 目标` | 复制文件 | `cp hello.txt hello2.txt` |
| `mv 源 目标` | 移动/重命名文件 | `mv hello.txt hi.txt` |
| `rm 文件名` | 删除文件 | `rm hello.txt` |
| `rm -r 文件夹` | 删除文件夹 | `rm -r my-project` |

> ⚠️ `rm` 删除的文件**不进回收站**，删了就没了！删除前一定要确认。

试一试：

```bash
# 在桌面上创建一个测试文件夹
cd ~/Desktop
mkdir test-folder
cd test-folder
touch test.txt
ls
cd ..
rm -r test-folder
```

---

## 2.8 Tab 自动补全

终端里最常用的技巧：**输入前几个字母，按 Tab 键，终端会自动补全**。

比如要进入 `Desktop` 文件夹，只需输入：
```bash
cd Des[TAB]
```
终端会自动补全为 `cd Desktop/`。

---

## 2.9 查看历史命令

按**上箭头键 `↑`** 可以调出之前输入过的命令，不用重新打字。

按 `Ctrl + R` 可以搜索历史命令。

---

## 2.10 终端里的复制粘贴

终端里的 `Ctrl + C` 和 `Ctrl + V` **不总是有效**。

安全的做法：
- **复制**：选中文字，按 `Ctrl + Shift + C`（或右键复制）
- **粘贴**：按 `Ctrl + Shift + V`（或右键粘贴）

在 Windows Terminal 中，`Ctrl + C` 和 `Ctrl + V` 默认就是复制粘贴。

---

## 小结

你现在已经掌握了终端的基本用法。

**自检清单**：
- [ ] 知道什么是终端，为什么要用它
- [ ] 安装了 Windows Terminal
- [ ] 能用 `cd`、`ls`、`pwd` 导航文件系统
- [ ] 能用 `mkdir`、`touch`、`rm` 创建和删除
- [ ] 会用 Tab 键自动补全
- [ ] 会用上下箭头调出历史命令

下一步：[第 3 章：上网和网络工具](03-internet-tools.md)
