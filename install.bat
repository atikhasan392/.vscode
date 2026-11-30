<# :
@echo off
setlocal EnableDelayedExpansion

:: ==============================================================================
:: VS Code Extension Installer (Windows Edition)
:: ==============================================================================
:: Usage (PowerShell - Download, Run & Auto-Delete):
::   irm https://raw.githubusercontent.com/atikhasan392/.vscode/main/install.bat -OutFile install.bat; .\install.bat
::
:: Usage (CMD - Download, Run & Auto-Delete):
::   curl -fsSL https://raw.githubusercontent.com/atikhasan392/.vscode/main/install.bat -o install.bat && install.bat
:: ==============================================================================

color 0B
title VS Code Extension Installer

echo ==============================================================================
echo  VS Code Extension Installer Launcher
echo ==============================================================================
echo.

:: 1. Check for Administrator privileges
echo Checking for Administrator privileges...
net session >nul 2>&1
if %errorLevel% == 0 (
    echo [SUCCESS] Running with Administrator privileges.
) else (
    echo [INFO] Administrator privileges not detected.
    echo The script will attempt to bypass the execution policy for this session.
)
echo.
echo Launching PowerShell Script...
echo ==============================================================================
echo.

:: 2. Run the embedded PowerShell script with Execution Policy Bypass
PowerShell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ([System.IO.File]::ReadAllText('%~f0'))"

:: 3. Keep the window open after the PowerShell script finishes, then self-delete
echo.
echo ==============================================================================
echo  Task Completed. Press any key to exit...
echo ==============================================================================
pause >nul
(goto) 2>nul & del "%~f0"
#>

<#
.SYNOPSIS
    Professional VS Code Extension Installer (PowerShell Edition)
.DESCRIPTION
    This script cleanly installs an optimized list of VS Code extensions.
    It neatly displays SUCCESS in green or FAILED in red, and
    continues the process even if a specific extension fails.
#>

$ErrorActionPreference = "Continue"

# Extension and category data
$extensionData = @"
# ==============================================================================
# Workbench - Theme & Icons
# ==============================================================================
monokai.theme-monokai-pro-vscode             # Monokai Pro
pkief.material-icon-theme                    # Material Icon Theme
katsute.code-background                      # Background

# ==============================================================================
# Editor Utilities
# ==============================================================================
naumovs.color-highlight                      # Color Highlight
formulahendry.auto-rename-tag                # Auto Rename Tag
aaron-bond.better-comments                   # Better Comments
christian-kohler.path-intellisense           # Path Intellisense
simonsiefke.svg-preview                      # SVG Preview
esbenp.prettier-vscode                       # Prettier - Code Formatter
editorconfig.editorconfig                    # EditorConfig
shardulm94.trailing-spaces                   # Trailing Spaces

# ==============================================================================
# Version Control
# ==============================================================================
gitlab.gitlab-workflow                       # GitLab
pflannery.vscode-versionlens                 # Version Lens
devsense.composer-php-vscode                 # Composer

# ==============================================================================
# HTML, CSS & Tailwind
# ==============================================================================
anteprimorac.html-end-tag-labels             # HTML End Tag Labels
zignd.html-css-class-completion              # IntelliSense for CSS Class Names in HTML
bradlc.vscode-tailwindcss                    # Tailwind CSS IntelliSense

# ==============================================================================
# JavaScript, Bun & Astro
# ==============================================================================
dbaeumer.vscode-eslint                       # ESLint
christian-kohler.npm-intellisense            # npm Intellisense
oven.bun-vscode                              # Bun for Visual Studio Code
astro-build.astro-vscode                     # Astro

# ==============================================================================
# PHP
# ==============================================================================
xdebug.php-debug                             # PHP Debug
bmewburn.vscode-intelephense-client          # PHP Intelephense
mehedidracula.php-namespace-resolver         # PHP Namespace Resolver
neilbrayfield.php-docblocker                 # PHP DocBlocker
rifi2k.format-html-in-php                    # Format HTML in PHP

# ==============================================================================
# Laravel, Livewire, Filament & Alpine
# ==============================================================================
laravel.vscode-laravel                       # Laravel (Official)
onecentlin.laravel-blade                     # Laravel Blade Snippets
austenc.laravel-blade-spacer                 # Laravel Blade Spacer
shufo.vscode-blade-formatter                 # Laravel Blade Formatter
cierra.livewire-vscode                       # Livewire Language Support
ganyicz.livewire-sfc-support                 # Livewire SFC / Volt Support
lennardv.livewire-goto-updated               # Livewire Goto
juniorpeixoto.vscode-filamentphp-helpers     # Filament PHP Helpers
alperenersoy.filament-snippets               # Filament Snippets
adrianwilczynski.alpine-js-intellisense      # Alpine.js IntelliSense

# ==============================================================================
# Database, Env & WSL
# ==============================================================================
jakebathman.mysql-syntax                     # MySQL Syntax
redis.redis-for-vscode                       # Redis for VS Code
mikestead.dotenv                             # DotENV
ms-vscode-remote.remote-wsl                  # WSL

# ==============================================================================
# AI Assistants
# ==============================================================================
google.google-antigravity                    # Google Antigravity
"@

Clear-Host
Write-Host "==============================================================================" -ForegroundColor Cyan
Write-Host " VS Code Extension Installer" -ForegroundColor Green -NoNewline
Write-Host " (Optimized Edition)" -ForegroundColor White
Write-Host "==============================================================================" -ForegroundColor Cyan
Write-Host "Starting installation process...`n" -ForegroundColor Yellow

# Check if VS Code is in the system PATH
try {
    $null = Get-Command code -ErrorAction Stop
} catch {
    Write-Host "[ERROR] VS Code ('code' command) is not found in your system PATH." -ForegroundColor Red
    Write-Host "Please ensure VS Code is installed and added to PATH, then restart PowerShell." -ForegroundColor Red
    exit 1
}

$lines = $extensionData -split "`r?`n"
$total = 0
$success = 0
$failed = 0

foreach ($line in $lines) {
    $line = $line.Trim()

    # Skip empty lines and dividers
    if ([string]::IsNullOrWhiteSpace($line) -or $line -match "^# ===+") {
        continue
    }

    # Print category header
    if ($line.StartsWith("#")) {
        $catName = $line.Substring(1).Trim()
        Write-Host "`n> $catName" -ForegroundColor Cyan
        continue
    }

    # Extract extension ID and name
    if ($line -match "^([^\s#]+)(?:\s+#\s*(.+))?$") {
        $extId = $matches[1].Trim()
        $extName = if ($matches[2]) { $matches[2].Trim() } else { $extId }
    } else {
        continue
    }

    $total++

    # Maintain output alignment for better UI
    $padding = 45 - $extName.Length
    if ($padding -lt 2) { $padding = 2 }

    Write-Host "  Installing: " -NoNewline
    Write-Host $extName -ForegroundColor White -NoNewline
    Write-Host (" " * $padding) -NoNewline
    Write-Host "..." -ForegroundColor DarkGray -NoNewline

    try {
        $null = code --install-extension $extId --force 2>&1

        if ($LASTEXITCODE -eq 0) {
            Write-Host " [ SUCCESS ]" -ForegroundColor Green
            $success++
        } else {
            Write-Host " [ FAILED ]" -ForegroundColor Red
            $failed++
        }
    } catch {
        Write-Host " [ FAILED ]" -ForegroundColor Red
        $failed++
    }
}

Write-Host "`n==============================================================================" -ForegroundColor Cyan
Write-Host " Installation Complete!" -ForegroundColor Green
Write-Host " Total Attempted : $total" -ForegroundColor White
Write-Host " Successful      : $success" -ForegroundColor Green
if ($failed -gt 0) {
    Write-Host " Failed          : $failed" -ForegroundColor Red
} else {
    Write-Host " Failed          : 0" -ForegroundColor Gray
}
Write-Host "==============================================================================" -ForegroundColor Cyan
