# Neural Archive — Windows PowerShell installer
# Usage: .\install.ps1
# Note: Windows always gets the standard ASCII variant.
#       For high-res Unicode art, use WSL + bash install.sh --highres

$ErrorActionPreference = "Stop"

$SkillDir = "$env:USERPROFILE\.claude\skills\brain-quest"

Write-Host ""
Write-Host "  N E U R A L   A R C H I V E"
Write-Host "  =========== = =========== ="
Write-Host ""
Write-Host "  Variant: standard (ASCII)"
Write-Host "  Installing to $SkillDir ..."
Write-Host ""

if (-Not (Test-Path $SkillDir)) {
    New-Item -ItemType Directory -Path $SkillDir -Force | Out-Null
}

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$SourceFile = Join-Path $ScriptDir "skill\SKILL.md"

if (Test-Path $SourceFile) {
    Copy-Item $SourceFile -Destination (Join-Path $SkillDir "SKILL.md") -Force
} else {
    Write-Host "  ERROR: skill\SKILL.md not found."
    Write-Host "  Run this script from the neural-archive directory."
    exit 1
}

Write-Host "  +------------------------------------+"
Write-Host "  |  * INSTALLATION COMPLETE *         |"
Write-Host "  |                                    |"
Write-Host "  |  Start Claude Code and type:       |"
Write-Host "  |  /brain-quest start                |"
Write-Host "  |                                    |"
Write-Host "  |  Jack in, operative.               |"
Write-Host "  +------------------------------------+"
Write-Host ""
Write-Host "  Tip: For high-res Unicode art, use"
Write-Host "  WSL + bash install.sh --highres"
Write-Host ""
