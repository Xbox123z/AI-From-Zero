@echo off
chcp 65001 >nul
title AI 编程环境一键安装脚本
echo ============================================
echo   AI-From-Zero 环境安装脚本
echo   适用于: Windows 10/11 新电脑
echo ============================================
echo.

:: ── 检查管理员权限 ──
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [提示] 某些操作需要管理员权限。
    echo 请右键此文件选择"以管理员身份运行"
    echo.
    pause
    exit /b 1
)

echo [1/6] 检查 winget...
where winget >nul 2>&1
if %errorlevel% equ 0 (
    echo   winget 已可用
) else (
    echo   正在安装 winget...
    powershell -Command "Add-AppxPackage -RegisterByFamilyName -MainPackage Microsoft.DesktopAppInstaller_8wekyb3d8bbwe" >nul 2>&1
)

echo.
echo [2/6] 安装 Python...
where python >nul 2>&1
if %errorlevel% equ 0 (
    python --version 2>&1
    echo   Python 已安装
) else (
    echo   正在通过 winget 安装 Python...
    winget install Python.Python.3.13 --accept-package-agreements --accept-source-agreements
    echo   请重启终端后重新运行此脚本
)

echo.
echo [3/6] 安装 Git...
where git >nul 2>&1
if %errorlevel% equ 0 (
    git --version 2>&1
    echo   Git 已安装
) else (
    echo   正在通过 winget 安装 Git...
    winget install Git.Git --accept-package-agreements --accept-source-agreements
)

echo.
echo [4/6] 安装 Node.js...
where node >nul 2>&1
if %errorlevel% equ 0 (
    node --version 2>&1
    echo   Node.js 已安装
) else (
    echo   正在通过 winget 安装 Node.js...
    winget install OpenJS.NodeJS.LTS --accept-package-agreements --accept-source-agreements
)

echo.
echo [5/6] 安装 VS Code...
where code >nul 2>&1
if %errorlevel% equ 0 (
    echo   VS Code 已安装
) else (
    echo   正在通过 winget 安装 VS Code...
    winget install Microsoft.VisualStudioCode --accept-package-agreements --accept-source-agreements
)

echo.
echo [6/6] 安装 Windows Terminal...
winget install Microsoft.WindowsTerminal --accept-package-agreements --accept-source-agreements >nul 2>&1

echo.
echo ============================================
echo   基础环境安装完成！
echo.
echo   下一步手动操作：
echo   1. 配置 Git: git config --global user.name "你的名字"
echo   2. 配置 pip 镜像: pip config set global.index-url https://mirrors.aliyun.com/pypi/simple/
echo   3. 配置 npm 镜像: npm config set registry https://registry.npmmirror.com
echo   4. 安装 AI 工具: npm install -g @anthropic-ai/claude-code
echo ============================================
echo.
pause
