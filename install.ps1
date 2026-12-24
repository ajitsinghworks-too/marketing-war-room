<#
.SYNOPSIS
    One-command installer for Marketing War Room (`marketing-war-room`).
.DESCRIPTION
    Installs `marketing-war-room` (all skills, 25 agents, 100+ scripts, and manifests)
    for Antigravity, Claude Code, Cursor, or Codex - globally or into a project.
.EXAMPLE
    .\install.ps1
.EXAMPLE
    .\install.ps1 -TargetHost antigravity -Scope global
.EXAMPLE
    .\install.ps1 -TargetHost all -Scope project -ProjectPath "C:\MyMarketingWorkspace"
#>
[CmdletBinding()]
param(
    [ValidateSet("antigravity", "claude", "cursor", "codex", "all")]
    [string]$TargetHost = "",

    [ValidateSet("global", "project")]
    [string]$Scope = "",

    [string]$ProjectPath = "",

    [switch]$Uninstall
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$RepoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$PluginName = "marketing-war-room"

if (-not (Test-Path (Join-Path $RepoRoot "plugin.json"))) {
    Write-Error "Could not find plugin.json next to install.ps1 ($RepoRoot)."
}

if (-not $TargetHost) {
    Write-Host ""
    Write-Host "=== Marketing War Room Installer ===" -ForegroundColor Cyan
    Write-Host "1) Antigravity (Recommended)"
    Write-Host "2) Claude Code"
    Write-Host "3) Cursor"
    Write-Host "4) Codex"
    Write-Host "5) All of the above"
    $c = Read-Host "Choose your AI tool [1-5] (default: 1)"
    $TargetHost = switch ($c) {
        "2" { "claude" }
        "3" { "cursor" }
        "4" { "codex" }
        "5" { "all" }
        default { "antigravity" }
    }
}

if (-not $Scope) {
    Write-Host ""
    Write-Host "Install scope:"
    Write-Host "1) Global (all projects - Recommended)"
    Write-Host "2) Project only"
    $s = Read-Host "Choose scope [1-2] (default: 1)"
    $Scope = if ($s -eq "2") { "project" } else { "global" }
}

if ($Scope -eq "project" -and -not $ProjectPath) {
    $ProjectPath = Read-Host "Enter target project folder path (default: current directory)"
    if (-not $ProjectPath) { $ProjectPath = (Get-Location).Path }
}

$hosts = if ($TargetHost -eq "all") { @("antigravity", "claude", "cursor", "codex") } else { @($TargetHost) }

foreach ($h in $hosts) {
    if ($h -eq "antigravity") {
        $dest = if ($Scope -eq "global") {
            Join-Path $env:USERPROFILE ".gemini\config\plugins\$PluginName"
        } else {
            Join-Path $ProjectPath ".agents\plugins\$PluginName"
        }
        if ($Uninstall) {
            if (Test-Path $dest) { Remove-Item $dest -Recurse -Force; Write-Host "Removed $dest" }
            continue
        }
        New-Item -ItemType Directory -Force -Path $dest | Out-Null
        Get-ChildItem $RepoRoot -Force | Where-Object { $_.Name -ne ".git" } | ForEach-Object {
            Copy-Item $_.FullName -Destination (Join-Path $dest $_.Name) -Recurse -Force
        }
        Write-Host "Installed $PluginName plugin for Antigravity -> $dest" -ForegroundColor Green
    } else {
        $skillsDest = switch ($h) {
            "claude" { if ($Scope -eq "global") { Join-Path $env:USERPROFILE ".claude\skills" } else { Join-Path $ProjectPath ".claude\skills" } }
            "cursor" { if ($Scope -eq "global") { Join-Path $env:USERPROFILE ".cursor\skills" } else { Join-Path $ProjectPath ".cursor\skills" } }
            "codex"  { if ($Scope -eq "global") { Join-Path $env:USERPROFILE ".codex\skills" } else { Join-Path $ProjectPath ".codex\skills" } }
        }
        if ($Uninstall) {
            Get-ChildItem (Join-Path $RepoRoot "skills") -Directory | ForEach-Object {
                $t = Join-Path $skillsDest $_.Name
                if (Test-Path $t) { Remove-Item $t -Recurse -Force }
            }
            Write-Host "Uninstalled $PluginName skills from $skillsDest"
            continue
        }
        New-Item -ItemType Directory -Force -Path $skillsDest | Out-Null
        Get-ChildItem (Join-Path $RepoRoot "skills") -Directory | ForEach-Object {
            Copy-Item $_.FullName -Destination (Join-Path $skillsDest $_.Name) -Recurse -Force
        }
        Write-Host "Installed $PluginName skills for $h -> $skillsDest" -ForegroundColor Green
    }
}
