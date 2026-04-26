# PromptCraft 一键部署脚本
# 运行方式: 右键 -> 使用 PowerShell 运行

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  PromptCraft 一键部署脚本" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 检查 git
$gitCheck = Get-Command git -ErrorAction SilentlyContinue
if (-not $gitCheck) {
    Write-Host "[ERROR] Git 未安装" -ForegroundColor Red
    Write-Host "请先安装 Git: https://git-scm.com/download/win" -ForegroundColor Yellow
    Write-Host "安装时勾选 'Git Bash Here' 和 'Git GUI Here'" -ForegroundColor Yellow
    exit 1
}

# 检查 node
$nodeCheck = Get-Command node -ErrorAction SilentlyContinue
if (-not $nodeCheck) {
    Write-Host "[ERROR] Node.js 未安装" -ForegroundColor Red
    Write-Host "请先安装 Node.js: https://nodejs.org/" -ForegroundColor Yellow
    exit 1
}

Write-Host "[OK] Git 和 Node.js 已安装" -ForegroundColor Green
Write-Host ""

# 获取项目路径
$projectPath = $PSScriptRoot
if (-not $projectPath) {
    $projectPath = Get-Location
}
Write-Host "项目路径: $projectPath" -ForegroundColor Cyan
Write-Host ""

# 1. Git 初始化
Write-Host "[1/5] 初始化 Git 仓库..." -ForegroundColor Yellow
Set-Location $projectPath

if (Test-Path ".git") {
    Write-Host "  Git 仓库已存在，跳过" -ForegroundColor Gray
} else {
    git init
    git add .
    git commit -m "Initial commit: PromptCraft AI Prompt Generator"
    Write-Host "  Git 初始化完成" -ForegroundColor Green
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  下一步操作说明" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. 打开 https://github.com/new 创建一个新仓库" -ForegroundColor White
Write-Host "   - Repository name: promptcraft" -ForegroundColor Gray
Write-Host "   - 选择 Public" -ForegroundColor Gray
Write-Host "   - 不要勾选任何初始化选项" -ForegroundColor Gray
Write-Host ""
Write-Host "2. 运行以下命令将代码推送到 GitHub:" -ForegroundColor White
Write-Host ""
Write-Host "   git remote add origin https://github.com/YOUR_USERNAME/promptcraft.git" -ForegroundColor Cyan
Write-Host "   git branch -M main" -ForegroundColor Cyan
Write-Host "   git push -u origin main" -ForegroundColor Cyan
Write-Host ""
Write-Host "3. 打开 https://vercel.com 部署:" -ForegroundColor White
Write-Host "   - Sign up with GitHub" -ForegroundColor Gray
Write-Host "   - New Project -> Import promptcraft" -ForegroundColor Gray
Write-Host "   - Deploy!" -ForegroundColor Gray
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan

# 打开 GitHub
$openGithub = Read-Host "是否现在打开 GitHub 创建仓库? (y/n)"
if ($openGithub -eq "y") {
    Start-Process "https://github.com/new"
}