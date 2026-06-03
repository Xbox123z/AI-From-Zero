# 第 8 章：常见错误与修复手册

> 本章是**踩坑地图**。每一条错误都来自真实的 AI 编程实践。
> 遇到问题时，先来这里查找。

---

## 错误速查表

| 错误现象 | 跳转到 |
|---------|--------|
| 中文突然打不出来了 | [8.1](#81-中文输入法失效) |
| Wi-Fi 开机后没有网络 | [8.2](#82-wi-fi-开机后断网) |
| "不是内部或外部命令" | [8.3](#83-命令找不到——path-问题) |
| npm install 失败 | [8.4](#84-npm-安装失败) |
| pip install 太慢或失败 | [8.5](#85-pip-安装太慢或失败) |
| Git push 被拒绝 | [8.6](#86-git-推送失败) |
| 文件被锁定删不掉 | [8.7](#87-文件被锁定) |
| API 连接超时/拒绝 | [8.8](#88-api-连接错误) |
| AI 回答明显错误 | [8.9](#89-ai-幻觉识别与应对) |
| 终端命令在 PowerShell 无效 | [8.10](#810-powershell-vs-git-bash-命令不通用) |
| npm node_modules 缺失 | [8.11](#811-node_modules-缺失) |
| 端口被占用 | [8.12](#812-端口被占用) |

---

## 8.1 中文输入法失效

### 现象

在终端里打字，突然中文输入法失效了——切换到中文输入法，打出来的还是英文。

### 原因

Git Bash 的 MSYS2 架构在终端 Raw Mode 下不兼容 Windows IME（输入法编辑器）。这不是你的问题，是 Git Bash 的已知 bug（存在十几年了）。

### 解决方案

#### 方案一：用 winpty 包裹命令（推荐）

在 `~/.bashrc` 中使用 `winpty` 包裹会进入 TUI 模式的命令：

```bash
# 示例：用 winpty 包裹 claude
claude() {
    winpty /c/Users/你的用户名/.local/bin/claude "$@"
}
```

`winpty` 提供了一个完整的 Windows 控制台给程序使用，IME 就正常了。

#### 方案二：切换到 PowerShell

PowerShell 没有这个 IME 问题。在 Windows Terminal 中新建一个 PowerShell 标签页。

#### 方案三：在 Git Bash 中输入 `exec bash`

重新初始化当前终端会话，有时候能恢复。

### 预防

所有 Rust TUI 应用（如 CodeWhale）在 Git Bash 中都建议用 `winpty` 包裹。在 `.bashrc` 中提前配置好。

---

## 8.2 Wi-Fi 开机后断网

### 现象

开机后 Wi-Fi 显示连接但没有网络，需要手动去"服务"里重启 WLAN AutoConfig。

### 原因

Wi-Fi 网卡驱动从深度睡眠（D3 电源状态）恢复时崩溃。旧版 Intel Wi-Fi 驱动（2021 年及之前版本）在 Windows 11 上存在此问题。

### 解决方案

#### 方案一：更新网卡驱动

1. 打开"设备管理器"（按 `Win + X` → 设备管理器）
2. 展开"网络适配器"
3. 右键你的 Wi-Fi 网卡 → "更新驱动程序"
4. 选择"自动搜索驱动程序"

或者去笔记本厂商官网下载最新 Wi-Fi 驱动。

#### 方案二：注册表修复（需要管理员权限）

创建 `fix-wifi.reg` 文件，内容：

```reg
Windows Registry Editor Version 5.00

[HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Class\{4d36e972-e325-11ce-bfc1-08002be10318}\0003]
"PnPCapabilities"=dword:00000018
"LprxEnable"=dword:00000000
```

双击导入，重启电脑。

> ⚠️ `{4d36e972...}\0003` 具体的子键序号可能不同，以你电脑上 Wi-Fi 网卡的实际注册表位置为准。

#### 方案三：配置服务自动恢复

以管理员身份打开终端：

```bash
sc failure wlansvc reset=86400 actions=restart/30000/restart/30000/restart/30000
```

这条命令让 WLAN AutoConfig 服务在崩溃后 30 秒自动重启，最多重试 3 次。

---

## 8.3 命令找不到——PATH 问题

### 现象

```
'python' 不是内部或外部命令，也不是可运行的程序或批处理文件。
```

或者 git bash 中：
```
bash: python: command not found
```

### 原因

你要运行的程序的安装目录不在 PATH 环境变量中。

### 解决方案

#### 第一步：确认程序已安装

```bash
# 找到程序的安装位置
where python
# 或
which python
```

如果有输出（如 `C:\Python313\python.exe`），说明程序已安装但 PATH 没配。

#### 第二步：添加到 PATH

**Git Bash**（编辑 `~/.bashrc`）:
```bash
export PATH="/c/路径/到/程序:$PATH"
```

**PowerShell**（编辑 `$PROFILE`）:
```powershell
$env:PATH = "C:\路径\到\程序;$env:PATH"
```

**永久添加**（对所有程序生效）：
1. 按 `Win + R`，输入 `sysdm.cpl`
2. 高级 → 环境变量
3. 在"用户变量"中找到 `Path`，双击
4. 新建 → 粘贴程序所在文件夹的完整路径
5. 确定 → 重启终端

---

## 8.4 npm 安装失败

### 现象

```
npm ERR! code ECONNREFUSED
npm ERR! errno ECONNREFUSED
```

或安装过程卡住不动。

### 原因

npm 默认从海外服务器下载，在中国大陆可能很慢或连不上。

### 解决方案

#### 方法一：使用国内镜像

```bash
npm config set registry https://registry.npmmirror.com
```

#### 方法二：单次使用镜像安装

```bash
npm install -g 包名 --registry=https://registry.npmmirror.com
```

#### 方法三：如果已安装的包 node_modules 缺失

```bash
# 卸载后重装
npm uninstall -g 包名
npm install -g 包名
```

---

## 8.5 pip 安装太慢或失败

### 现象

```
pip install 包名
# 下载速度只有几 KB/s，或者超时失败
```

### 解决方案

使用国内镜像：

```bash
pip install -i https://mirrors.aliyun.com/pypi/simple/ 包名
```

**永久配置**（推荐）：

```bash
pip config set global.index-url https://mirrors.aliyun.com/pypi/simple/
```

---

## 8.6 Git 推送失败

### 现象

```
error: failed to push some refs to 'https://github.com/...'
```

### 常见原因和修复

#### 原因 1：远程有新提交，本地落后

```bash
git pull --rebase
git push
```

#### 原因 2：分支名不匹配

```bash
# 检查当前分支
git branch

# 推送到正确的分支
git push origin main
# 或者
git push origin master
```

#### 原因 3：没配置用户信息

```bash
git config --global user.name "你的名字"
git config --global user.email "你的邮箱"
```

#### 原因 4：认证失败

GitHub 现在不再支持密码登录，需要使用 Personal Access Token：
1. GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic)
2. 生成新 token，勾选 `repo` 权限
3. 用 token 代替密码

---

## 8.7 文件被锁定

### 现象

```
rm: cannot remove '文件名': Device or resource busy
```

或试图编辑文件时提示"文件被其他程序占用"。

### 解决方案

#### 方法一：重启终端

关掉当前终端窗口，开一个新的，再试。

#### 方法二：检查是否有进程在使用

在 PowerShell 中：
```powershell
# 查找锁定文件的进程
Get-Process | Where-Object { $_.MainWindowTitle -like "*文件名*" }
```

#### 方法三：重启电脑

如果以上方法都不行，重启电脑。

---

## 8.8 API 连接错误

### 现象

```
API Error: Unable to connect to API (ConnectionRefused)
```

或

```
Error: connect ETIMEDOUT
```

### 原因和修复

| 原因 | 检查方法 | 修复 |
|------|---------|------|
| **网络问题** | `ping api.deepseek.com` | 检查网络连接 |
| **API 密钥错误** | 检查配置文件中的密钥 | 重新生成并配置 API 密钥 |
| **超时设置太短** | 查看错误中的 timeout 值 | 增大超时设置（如 600000ms） |
| **账户欠费** | 登录 API 提供商查看余额 | 充值 |
| **API 端点错误** | 检查 `ANTHROPIC_BASE_URL` | 更正为正确的 URL |

### DeepSeek API 端点

```
https://api.deepseek.com/anthropic    ← Claude Code 用这个
https://api.deepseek.com/beta         ← CodeWhale 用这个
```

---

## 8.9 AI 幻觉：识别与应对

### 什么是 AI 幻觉？

AI 有时候会**自信地输出错误信息**。比如：
- 虚构不存在的函数/参数名
- 给出错误的版本号或日期
- 在"看图"时描述出图中没有的内容

### AI 幻觉常见场景

| 场景 | 幻觉示例 |
|------|---------|
| 版本查询 | "最新版本是 X.X.X"（实际是旧版本） |
| 图片描述 | 描述出图中不存在的文字或物体 |
| API 文档 | 虚构不存在的参数名 |
| 事实断言 | "某某技术不支持 Windows"（实际已支持） |

### 应对策略

1. **验证关键信息**：版本号、日期、API 参数——这些要查官方文档确认
2. **交叉验证**：换个方式问同一问题，看 AI 是否给出矛盾答案
3. **要求引用**：让 AI 附上信息来源链接
4. **怀疑"太过自信"的回答**：AI 越确定，越要验证
5. **不依赖 AI 看图验证**：如果你需要确认图片内容是否正确，自己亲眼看一下

---

## 8.10 PowerShell vs Git Bash：命令不通用

### 现象

在 `.bashrc` 里配的 alias，在 PowerShell 里不生效。

### 原因

PowerShell 和 Git Bash 是**两个完全不同的终端**，配置不互通。

- Git Bash 用 `~/.bashrc` 配置
- PowerShell 用 `$PROFILE` 配置

### 解决方案

两个终端的配置要分别写：

**Git Bash** (`~/.bashrc`):
```bash
alias ll='ls -la'
```

**PowerShell** (`$PROFILE`):
```powershell
function ll { Get-ChildItem -Force }
```

---

## 8.11 node_modules 缺失

### 现象

```
Error: Cannot find module 'xxx\node_modules\xxx\bin\xxx.js'
```

### 原因

npm 全局安装的包的 `node_modules` 目录丢失了。

这个问题可能发生在：
- 磁盘清理工具删除了 node_modules
- npm 自身升级后旧安装损坏
- 手动删除 node_modules 后忘记重装

### 解决方案

```bash
# 卸载
npm uninstall -g 包名

# 重装
npm install -g 包名
```

---

## 8.12 端口被占用

### 现象

```
Error: listen EADDRINUSE: address already in use :::3000
```

### 解决方案

```bash
# 查看占用端口的进程
netstat -ano | findstr :3000

# 找到 PID 后，强制结束
taskkill /PID 进程号 /F
```

---

## 小结

遇到错误不要慌，这是学习的一部分。**每个程序员都是在报错中成长的**。

调试错误的标准流程：
1. **读错误信息**：别看都不看就慌了
2. **搜索**：把错误信息复制到搜索引擎
3. **二分定位**：缩小范围，找到是哪个环节出错
4. **尝试修复**：一次只改一个变量
5. **如果失败，换方案**：同一个方法别试 3 次以上

下一步：[第 9 章：实战项目展示](09-real-projects.md)
