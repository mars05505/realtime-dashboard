# 实时数据看板 - 更新工具

param(
    [string]$Action = "help"
)

$RepoPath = "C:\Users\MaRs\realtime-dashboard"
$DataFile = "data.json"

function Show-Help {
    Write-Host @"
========================================
  实时数据看板 - 更新工具
========================================

用法:
  .\update.ps1 push        - 推送数据到线上
  .\update.ps1 edit        - 打开数据文件编辑
  .\update.ps1 view        - 查看当前数据
  .\update.ps1 open        - 打开在线看板
  .\update.ps1 status      - 查看仓库状态

示例:
  1. 编辑 data.json 修改数据
  2. 运行 .\update.ps1 push 推送到线上
  3. 访问 https://mars05505.github.io/realtime-dashboard/ 查看

"@
}

function Push-Data {
    Set-Location $RepoPath

    Write-Host "正在检查更改..." -ForegroundColor Cyan
    $status = & git status --porcelain

    if (-not $status) {
        Write-Host "没有发现更改，数据已是最新。" -ForegroundColor Yellow
        return
    }

    Write-Host "发现更改，正在提交..." -ForegroundColor Cyan

    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    & git add .
    & git commit -m "更新数据 - $timestamp"
    & git push origin main

    Write-Host "✓ 数据已推送到线上！" -ForegroundColor Green
    Write-Host "访问: https://mars05505.github.io/realtime-dashboard/" -ForegroundColor Cyan
}

function Edit-Data {
    $filePath = Join-Path $RepoPath $DataFile
    Write-Host "打开数据文件: $filePath" -ForegroundColor Cyan
    Start-Process notepad $filePath
}

function View-Data {
    $filePath = Join-Path $RepoPath $DataFile
    Write-Host "`n当前数据:" -ForegroundColor Cyan
    Get-Content $filePath | Write-Host
}

function Open-Dashboard {
    Start-Process "https://mars05505.github.io/realtime-dashboard/"
}

function Show-Status {
    Set-Location $RepoPath
    Write-Host "`n仓库状态:" -ForegroundColor Cyan
    & git status
}

# 执行操作
switch ($Action.ToLower()) {
    "push"   { Push-Data }
    "edit"   { Edit-Data }
    "view"   { View-Data }
    "open"   { Open-Dashboard }
    "status" { Show-Status }
    default  { Show-Help }
}
