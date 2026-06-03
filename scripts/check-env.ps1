# AI 开发环境检测脚本
# 在 PowerShell 中运行: .\check-env.ps1

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  AI-From-Zero 环境检测" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$allOk = $true

function Test-Command {
    param($Name, $Command)
    Write-Host -NoNewline "[检查] $Name ... "
    try {
        $result = Invoke-Expression $Command 2>&1
        if ($LASTEXITCODE -eq 0 -or $result -match '\d+\.\d+') {
            Write-Host "OK" -ForegroundColor Green
            Write-Host "       $result" -ForegroundColor Gray
            return $true
        } else {
            Write-Host "FAIL" -ForegroundColor Red
            return $false
        }
    } catch {
        Write-Host "未安装" -ForegroundColor Yellow
        return $false
    }
}

# ── 基础工具 ──
Write-Host "`n--- 基础工具 ---" -ForegroundColor Cyan
if (-not (Test-Command "Python" "python --version")) { $allOk = $false }
if (-not (Test-Command "pip" "pip --version")) { $allOk = $false }
if (-not (Test-Command "Node.js" "node --version")) { $allOk = $false }
if (-not (Test-Command "npm" "npm --version")) { $allOk = $false }
if (-not (Test-Command "Git" "git --version")) { $allOk = $false }
if (-not (Test-Command "VS Code" "code --version")) { $allOk = $false }

# ── 开发工具 ──
Write-Host "`n--- 开发工具 ---" -ForegroundColor Cyan
if (-not (Test-Command "Windows Terminal" "wt --version")) { $allOk = $false }

# ── AI 工具 ──
Write-Host "`n--- AI 工具 ---" -ForegroundColor Cyan
if (-not (Test-Command "Claude Code" "claude --version")) { $allOk = $false }

# ── 网络 ──
Write-Host "`n--- 网络检测 ---" -ForegroundColor Cyan
Write-Host -NoNewline "[检查] GitHub 可达性 ... "
try {
    $result = Invoke-WebRequest -Uri "https://github.com" -TimeoutSec 10 -UseBasicParsing
    Write-Host "OK" -ForegroundColor Green
} catch {
    Write-Host "不可达（可能需要特殊网络环境）" -ForegroundColor Yellow
}

Write-Host -NoNewline "[检查] DeepSeek API ... "
try {
    $result = Invoke-WebRequest -Uri "https://api.deepseek.com" -TimeoutSec 10 -UseBasicParsing
    Write-Host "OK" -ForegroundColor Green
} catch {
    Write-Host "不可达" -ForegroundColor Yellow
}

# ── 总结 ──
Write-Host "`n========================================" -ForegroundColor Cyan
if ($allOk) {
    Write-Host "  所有基础工具已安装，环境就绪！" -ForegroundColor Green
} else {
    Write-Host "  部分工具未安装，请运行 setup-all.bat" -ForegroundColor Yellow
}
Write-Host "========================================" -ForegroundColor Cyan
