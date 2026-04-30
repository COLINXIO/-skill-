# 将 6 个 skill 安装到 Claude Code 的 ~/.claude/skills/ 目录（Windows PowerShell）
# 用法: pwsh ./install.ps1 [-Target <path>]
# 默认 Target = $env:USERPROFILE\.claude\skills

param(
    [string]$Target = (Join-Path $env:USERPROFILE ".claude/skills")
)

$ErrorActionPreference = "Stop"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$SourceDir = Join-Path $ScriptDir "skills"

if (-not (Test-Path $SourceDir)) {
    Write-Host "❌ 错误：skills 目录不存在: $SourceDir" -ForegroundColor Red
    exit 1
}

if (-not (Test-Path $Target)) {
    New-Item -ItemType Directory -Path $Target -Force | Out-Null
}

Write-Host "📦 安装位置: $Target"
Write-Host "----------------------------------"

$skills = @("剧本分幕", "人物表演", "动作分镜", "中级分镜表", "高级分镜-无轴线")
foreach ($skill in $skills) {
    $src = Join-Path $SourceDir $skill
    $dst = Join-Path $Target $skill

    if (Test-Path $dst) {
        $stamp = [int][double]::Parse((Get-Date -UFormat %s))
        $bak = "$dst.bak.$stamp"
        Write-Host "⚠️  已存在，备份: $dst → $bak" -ForegroundColor Yellow
        Move-Item $dst $bak
    }

    Copy-Item -Recurse $src $dst
    Write-Host "✅ $skill" -ForegroundColor Green
}

Write-Host "----------------------------------"
Write-Host "🎉 安装完成！重启 Claude Code 后按顺序调用：" -ForegroundColor Cyan
Write-Host "   /剧本分幕 -> /人物表演 -> /动作分镜 -> /中级分镜表 -> /高级分镜-无轴线" -ForegroundColor Cyan
