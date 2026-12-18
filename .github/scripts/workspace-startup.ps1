#!/usr/bin/env pwsh
# Workspace Startup Script
# Called by the "Agents: Workspace Startup" task on folder open

Write-Host '╔══════════════════════════════════════╗' -ForegroundColor Cyan
Write-Host '║    Technical Workspace — Initializing    ║' -ForegroundColor Cyan
Write-Host '╚══════════════════════════════════════╝' -ForegroundColor Cyan
Write-Host ''

Write-Host '[1/3] Syncing with remote...' -ForegroundColor Yellow
$hasRemote = git remote 2>&1
if ($LASTEXITCODE -eq 0 -and $hasRemote) {
    git pull --rebase 2>&1
}
else {
    Write-Host '  No remote configured — skipping pull' -ForegroundColor DarkGray
}
git status --short
Write-Host ''

Write-Host '[2/3] Checking environment...' -ForegroundColor Yellow
Write-Host 'Git: ' -NoNewline
git --version
Write-Host "PowerShell: $($PSVersionTable.PSVersion)"
Write-Host ''

Write-Host '[3/3] Checking work item access...' -ForegroundColor Yellow
Write-Host '  Azure DevOps work items use the Microsoft account signed in to VS Code.' -ForegroundColor Green
Write-Host '  Extension commands need no command-line sign-in or extra tool.' -ForegroundColor DarkGray
Write-Host '  If a work item command reports that you are signed out, sign in from the Accounts menu in VS Code.' -ForegroundColor DarkGray
Write-Host '  Checking Azure CLI...' -ForegroundColor Yellow
$azPath = Get-Command az -ErrorAction SilentlyContinue
if ($azPath) {
    $null = az account show 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host '  az login: signed in' -ForegroundColor Green
    }
    else {
        Write-Host '  ⚠ az login: NOT signed in' -ForegroundColor Red
        Write-Host '    Run: az login' -ForegroundColor Yellow
        Write-Host '    Agents need it to create and update Azure Boards Work Items.' -ForegroundColor Yellow
    }
    $null = az extension show --name azure-devops 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host '  azure-devops extension: installed' -ForegroundColor Green
    }
    else {
        Write-Host '  ⚠ azure-devops extension: NOT installed' -ForegroundColor Red
        Write-Host '    Run: az extension add --name azure-devops' -ForegroundColor Yellow
    }
}
else {
    Write-Host '  ✗ Azure CLI: NOT INSTALLED' -ForegroundColor Red
    Write-Host '    Azure CLI is REQUIRED for Azure Boards governance tracking by agents.' -ForegroundColor Red
    Write-Host '    Install: https://learn.microsoft.com/cli/azure/install-azure-cli' -ForegroundColor Yellow
    Write-Host '    - macOS:   brew install azure-cli' -ForegroundColor Yellow
    Write-Host '    - Windows: winget install Microsoft.AzureCLI' -ForegroundColor Yellow
    Write-Host '    - Container: rebuild to pick up devcontainer feature' -ForegroundColor Yellow
}
Write-Host ''

Write-Host 'Skills available:' -ForegroundColor Yellow
Get-ChildItem '.github/skills' -File -Filter '*.md' -ErrorAction SilentlyContinue |
ForEach-Object { Write-Host "  - $($_.BaseName)" }
Write-Host ''

Write-Host 'Workspace ready' -ForegroundColor Green
