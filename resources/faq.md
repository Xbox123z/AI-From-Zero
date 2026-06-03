# 常见问题 FAQ

## 安装相关

### Q: 安装 Python 后终端里 `python` 命令无效？
**A:** 安装时没勾选"Add Python to PATH"。重新运行安装程序，这次记得勾选。或者手动把 Python 安装目录添加到 PATH 环境变量。

### Q: pip install 报 "SSL Certificate" 错误？
**A:** 可能是网络代理问题。试试：
```bash
pip install --trusted-host pypi.org --trusted-host files.pythonhosted.org 包名
```

### Q: npm install -g 报权限错误？
**A:** 以管理员身份运行终端再试。

### Q: 安装 VS Code 后右键菜单没有"Open with Code"？
**A:** 重新运行 VS Code 安装程序，确保勾选"Add 'Open with Code' action to Windows Explorer file context menu"和"Add 'Open with Code' action to Windows Explorer directory context menu"。

---

## 终端相关

### Q: Git Bash 和 PowerShell 应该用哪个？
**A:** 日常开发用 Git Bash（命令更简洁），Windows 系统操作用 PowerShell。

### Q: 中文在 Git Bash 里显示乱码？
**A:** 在 Git Bash 窗口标题栏右键 → Options → Text → Locale 选择 `zh_CN`，Character set 选 `UTF-8`。

### Q: 终端里粘贴是 `Ctrl+V` 但没反应？
**A:** 在 Windows Terminal 中 `Ctrl+V` 就是粘贴。在其他终端中试试 `Ctrl+Shift+V` 或 `Shift+Insert`。

### Q: 怎么在终端里取消正在运行的命令？
**A:** 按 `Ctrl + C`。

---

## Git/GitHub 相关

### Q: git push 提示输入密码但输了没用？
**A:** GitHub 已经不支持密码验证。需要创建 Personal Access Token 代替密码。在 GitHub → Settings → Developer settings → Personal access tokens 中生成。

### Q: 不小心把 API 密钥上传到 GitHub 了怎么办？
**A:** 立刻去 API 提供商那里作废旧密钥，生成新密钥。GitHub 上的历史记录无法完全删除（除非删除整个仓库）。

### Q: `git push` 报 "failed to push"？
**A:** 先执行 `git pull --rebase` 再 `git push`。

---

## AI 工具相关

### Q: Claude Code 启动后显示 "ConnectionRefused" 错误？
**A:** 检查：
1. 网络连接是否正常
2. `settings.json` 中的 API 密钥是否正确
3. `ANTHROPIC_BASE_URL` 是否正确

### Q: AI 工具用一会就断了？
**A:** 
1. 检查 Wi-Fi 是否稳定
2. 增大 API 超时设置
3. 检查 API 账户余额是否用完

### Q: AI 的回答明显是错的？
**A:** 这是 AI 幻觉。换个方式重新提问，或者提供更多上下文。关键信息（版本号、日期等）自己验证一下。

### Q: CodeWhale 打不开，一直显示 "stdin is not a tty"？
**A:** 在 Git Bash 中用 `winpty` 包裹：
```bash
winpty codewhale-tui
```

---

## 网络相关

### Q: GitHub 打不开或很慢？
**A:** GitHub 国内访问有时不稳定。可以：
1. 多刷新几次
2. 尝试用手机热点
3. 换个时间段

### Q: pip/npm 下载速度很慢？
**A:** 切换到国内镜像：
- pip: `pip config set global.index-url https://mirrors.aliyun.com/pypi/simple/`
- npm: `npm config set registry https://registry.npmmirror.com`

### Q: Wi-Fi 经常断线？
**A:** 参考教程第 8 章 8.2 节。可能是网卡驱动问题，建议更新驱动或应用注册表修复。

---

## 买电脑/选配置

### Q: 学编程需要什么配置的电脑？
**A:** 入门级：任何近 3 年发布的 Windows 笔记本都够用。建议内存 16GB 以上，硬盘 SSD 512GB 以上。

### Q: 一定要买 Mac 吗？
**A:** 不需要。Windows 做 AI 开发完全够用。本教程全部基于 Windows。

### Q: 需要独立显卡吗？
**A:** 入门阶段不需要。日常使用 AI API（云端模型）不需要本地 GPU。
如果你想在本地运行模型（如 Ollama），独立显卡会有帮助，但不是必须的。

---

## 其他

### Q: 我该学什么编程语言？
**A:** Python 是最好的入门语言。语法简单，AI 生态最好。本教程以 Python 为主。

### Q: 英文不好能做编程吗？
**A:** 可以。很多中文资料和工具可用，AI 工具也支持中文输入。但建议慢慢提升英文阅读能力——最好的技术文档大多是英文写的。

### Q: 遇到教程没覆盖的问题怎么办？
**A:**
1. 把错误信息复制到搜索引擎（建议用英文搜技术问题）
2. 在 GitHub 上搜索相关问题
3. 用 AI 工具问——它可能知道答案
4. 如果以上都不行，说明这是个好问题——记录下来，以后可以写到自己的教程里
