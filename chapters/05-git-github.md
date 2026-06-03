# 第 5 章：Git 和 GitHub 实战

## 目标

读完本章后，你将：
- 理解 Git 的基本工作流程
- 会创建 GitHub 仓库
- 会上传代码到 GitHub
- 理解 README.md 的作用
- 会 clone 别人的项目

---

## 5.1 Git 是什么？为什么需要它？

Git 是**版本控制系统**。它帮你记录代码的每一次修改。

### 没有 Git 的困境

```
论文初稿.docx
论文初稿(修改).docx
论文初稿(修改)(1).docx
论文最终版.docx
论文最终版(真的).docx
论文最终版(真的)(1).docx
```

是不是很熟悉？

### 有 Git 之后

你每次修改后保存一次（这叫做 **commit**），Git 会自动记录：
- 谁改的
- 什么时候改的
- 改了什么

你可以随时回到**任何一个历史版本**。

---

## 5.2 Git 的三个区域

| 区域 | 说明 | 类比 |
|------|------|------|
| **工作区** | 你正在编辑的文件 | 你的书桌 |
| **暂存区** | 准备保存的文件（`git add` 之后） | 放到"待办"篮子里 |
| **仓库** | 已经保存的历史记录（`git commit` 之后） | 归档到档案柜 |

### 基本工作流程

```bash
# 1. 修改文件...
# 2. 把修改加入暂存区
git add 文件名

# 3. 提交到仓库
git commit -m "描述这次改了什么"

# 4. 上传到 GitHub
git push origin main
```

---

## 5.3 创建你的第一个仓库

### 在本地创建

```bash
# 1. 创建一个新文件夹
mkdir my-first-project
cd my-first-project

# 2. 初始化为 Git 仓库
git init

# 3. 创建一个文件
echo "# 我的第一个项目" > README.md

# 4. 查看状态
git status

# 5. 添加到暂存区
git add README.md

# 6. 提交
git commit -m "初始提交：添加README"

# 7. 查看提交历史
git log
```

---

## 5.4 连接 GitHub

### 在 GitHub 创建远程仓库

1. 打开 `github.com`，登录
2. 点击右上角的 `+` → **New repository**
3. 输入仓库名称（英文，如 `my-first-project`）
4. 选择 **Public**（公开，免费）
5. **不要**勾选"Add a README file"（因为你本地已经有了）
6. 点击 **Create repository**

### 关联本地仓库并推送

GitHub 创建完成后会显示一段代码，类似：

```bash
git remote add origin https://github.com/你的用户名/my-first-project.git
git branch -M main
git push -u origin main
```

把这些命令复制到终端执行。完成后刷新 GitHub 页面，你会看到你的 README.md！

---

## 5.5 Git 常用命令速查

| 命令 | 用途 |
|------|------|
| `git init` | 初始化新仓库 |
| `git status` | 查看当前状态（改了哪些文件） |
| `git add .` | 添加所有修改 |
| `git commit -m "信息"` | 提交修改 |
| `git push` | 推送到 GitHub |
| `git pull` | 从 GitHub 拉取最新代码 |
| `git clone 地址` | 下载别人的仓库到本地 |
| `git log` | 查看提交历史 |
| `git diff` | 查看具体改了什么 |

---

## 5.6 README.md — 项目的名片

README.md 是你项目的"自我介绍"。别人打开你的 GitHub 仓库，第一眼看到的就是它。

### Markdown 基础语法

Markdown（`.md` 文件）是一种简单的标记语言：

```markdown
# 一级标题
## 二级标题
### 三级标题

**粗体文字**
*斜体文字*

- 列表项 1
- 列表项 2

1. 有序列表 1
2. 有序列表 2

[链接文字](https://网址)

![图片描述](图片地址)

`行内代码`

​```
代码块
​```
```

---

## 5.7 常见 Git 错误处理

### 错误 1：`fatal: not a git repository`

原因：当前目录没有 Git 仓库。

解决：先执行 `git init`，或者 `cd` 到正确的目录。

### 错误 2：`fatal: remote origin already exists`

原因：已经关联过远程仓库。

解决：
```bash
git remote set-url origin https://github.com/用户名/仓库名.git
```

### 错误 3：`failed to push some refs`

原因：远程仓库有你本地没有的修改。

解决：先 `git pull` 再 `git push`。

### 错误 4：LF/CRLF 警告

```
warning: LF will be replaced by CRLF
```

这是 Windows 和 Linux 换行符不兼容的提示，通常不影响使用，可以忽略。

### 错误 5：`Author identity unknown`

原因：没配置 Git 用户名和邮箱。

解决：
```bash
git config --global user.name "你的名字"
git config --global user.email "你的邮箱"
```

---

## 小结

**自检清单**：
- [ ] 理解 Git 的三个区域（工作区、暂存区、仓库）
- [ ] 会用 `git init`、`git add`、`git commit`
- [ ] 创建并推送了一个 GitHub 仓库
- [ ] 会写基本的 Markdown
- [ ] 知道怎么处理常见 Git 错误

下一步：[第 6 章：AI 编程工具安装](06-ai-tools-install.md)
