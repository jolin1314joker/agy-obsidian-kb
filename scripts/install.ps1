# Antigravity Obsidian Knowledge Base Plugin — Windows One-Click Installer
param(
    [string]$VaultPath = (Join-Path ([Environment]::GetFolderPath("Desktop")) "Obsidian"),
    [switch]$InitVault
)

$ErrorActionPreference = "Stop"
$srcDir = Split-Path -Parent $PSScriptRoot
$dstDir = Join-Path $env:USERPROFILE ".gemini\config\plugins\obsidian-kb"

Write-Host "Installing obsidian-kb plugin to: $dstDir" -ForegroundColor Cyan
New-Item -ItemType Directory -Force -Path (Join-Path $dstDir "rules") | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $dstDir "assets") | Out-Null

Copy-Item (Join-Path $srcDir "plugin.json") $dstDir -Force
Copy-Item (Join-Path $srcDir "assets\logo.svg") (Join-Path $dstDir "assets") -Force
Copy-Item (Join-Path $srcDir "rules\AGENTS.example.md") (Join-Path $dstDir "rules") -Force

$agentsTarget = Join-Path $dstDir "rules\AGENTS.md"
if (-not (Test-Path $agentsTarget)) {
    $tpl = [System.IO.File]::ReadAllText((Join-Path $srcDir "rules\AGENTS.example.md"), [System.Text.Encoding]::UTF8)
    $tpl = $tpl -replace "YOUR_OBSIDIAN_VAULT_PATH", $VaultPath
    [System.IO.File]::WriteAllText($agentsTarget, $tpl, [System.Text.UTF8Encoding]::new($false))
    Write-Host "Initialized rules\AGENTS.md from template (please edit with your own info)." -ForegroundColor Green
} else {
    Write-Host "Kept existing rules\AGENTS.md unchanged." -ForegroundColor Yellow
}

if ($InitVault) {
    $dirs = @(
        "01-核心档案",
        "02-基础设施与凭证",
        "03-项目库",
        "04-设计规范与提示词",
        "05-知识库运维与同步",
        "99-模板",
        "99-附件"
    )
    foreach ($d in $dirs) {
        New-Item -ItemType Directory -Force -Path (Join-Path $VaultPath $d) | Out-Null
    }
    Write-Host "Initialized Obsidian vault folders at: $VaultPath" -ForegroundColor Green
}

Write-Host "Done! Restart Antigravity (or refresh Plugins) and open $agentsTarget to customize your profile." -ForegroundColor Cyan
