<#
.SYNOPSIS
  安裝 OpenCode 工作流技能包（startup + shutdown + project-init）

.DESCRIPTION
  下載技能包並安裝到 %USERPROFILE%\.config\opencode\skills\
  重啟 OpenCode 後即可使用。

.USAGE
  # 直接安裝（需要 PowerShell 5.1+）：
  irm https://raw.githubusercontent.com/homiwu-ui/opencode-workspace-skills/main/install.ps1 | iex

  # 或手動執行：
  .\install.ps1
#>

$ErrorActionPreference = "Stop"
$RepoUrl  = "https://github.com/homiwu-ui/opencode-workspace-skills.git"
$TempDir  = "$env:TEMP\opencode-skills-install"
$DestDir  = "$env:USERPROFILE\.config\opencode\skills"
$Version  = "v1.0.0"

Write-Host "╔══════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  OpenCode 工作流技能包安裝程式 $Version   ║" -ForegroundColor Cyan
Write-Host "╚══════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# ── 步驟 1：檢查前置 ──
Write-Host "🔍 [1/4] 檢查前置需求..." -ForegroundColor Yellow

# 檢查 Git
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Error "❌ Git 未安裝。請先安裝 Git：https://git-scm.com/"
    exit 1
}
Write-Host "  ✅ Git $(git --version | Select-String -Pattern '[\d.]+' | ForEach-Object { $_.Matches.Value })"

# 檢查 OpenCode 設定目錄
if (-not (Test-Path "$env:USERPROFILE\.config\opencode")) {
    Write-Warning "  ⚠️ OpenCode 設定目錄不存在，將自動建立"
}
Write-Host "  ✅ OpenCode 設定目錄：$env:USERPROFILE\.config\opencode"

# ── 步驟 2：下載技能包 ──
Write-Host ""
Write-Host "📥 [2/4] 下載技能包..." -ForegroundColor Yellow

# 清除舊暫存
if (Test-Path $TempDir) {
    Remove-Item -Recurse -Force $TempDir
}

# Clone repo
git clone --depth 1 $RepoUrl $TempDir 2>&1 | Out-Null
if (-not (Test-Path "$TempDir\skills")) {
    Write-Error "❌ 下載失敗，請檢查網路連線或 repo 是否存在"
    exit 1
}
Write-Host "  ✅ 下載完成"

# ── 步驟 3：安裝技能 ──
Write-Host ""
Write-Host "📂 [3/4] 安裝技能到 $DestDir ..." -ForegroundColor Yellow

# 建立目標目錄
if (-not (Test-Path $DestDir)) {
    New-Item -ItemType Directory -Path $DestDir -Force | Out-Null
}

# 複製每個技能
$Skills = Get-ChildItem "$TempDir\skills" -Directory
foreach ($Skill in $Skills) {
    $SkillDest = "$DestDir\$($Skill.Name)"
    Copy-Item -Recurse -Force $Skill.FullName $SkillDest
    Write-Host "  ✅ $($Skill.Name)/SKILL.md"
}

# 清除暫存
Remove-Item -Recurse -Force $TempDir

# ── 步驟 4：完成 ──
Write-Host ""
Write-Host "✅ [4/4] 安裝完成！" -ForegroundColor Green
Write-Host ""
Write-Host "╔══════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  已安裝 3 個技能：                        ║" -ForegroundColor Cyan
Write-Host "║                                          ║" -ForegroundColor Cyan
Write-Host "║  • startup     — 開工接續                 ║" -ForegroundColor Cyan
Write-Host "║  • shutdown    — 收工同步                 ║" -ForegroundColor Cyan
Write-Host "║  • project-init — 專案初始化              ║" -ForegroundColor Cyan
Write-Host "║                                          ║" -ForegroundColor Cyan
Write-Host "║  請「重啟 OpenCode」讓技能生效。           ║" -ForegroundColor Cyan
Write-Host "║                                          ║" -ForegroundColor Cyan
Write-Host "║  使用方式：                                ║" -ForegroundColor Cyan
Write-Host "║  說「開工」→ 開始工作                     ║" -ForegroundColor Cyan
Write-Host "║  說「收工」→ 結束同步                     ║" -ForegroundColor Cyan
Write-Host "║  說「初始化」→ 開新專案                   ║" -ForegroundColor Cyan
Write-Host "╚══════════════════════════════════════════╝" -ForegroundColor Cyan
