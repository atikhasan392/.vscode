#!/usr/bin/env bash

# ==============================================================================
# VS Code Extension Installer (Linux Edition)
# ==============================================================================
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/atikhasan392/.vscode/main/install.sh | tr -d '\r' > install.sh && chmod +x install.sh && ./install.sh
# ==============================================================================

set -uo pipefail

# Auto-delete this script file upon exit (completion, error, or Ctrl+C)
SCRIPT_PATH="$(readlink -f "$0" 2>/dev/null || realpath "$0" 2>/dev/null || echo "$0")"
cleanup() {
    [[ -f "$SCRIPT_PATH" ]] && rm -f "$SCRIPT_PATH"
}
trap cleanup EXIT

# Terminal Colors
CYAN='\033[0;36m'
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
WHITE='\033[1;37m'
GRAY='\033[0;90m'
NC='\033[0m'

EXTENSIONS=$(cat << 'EOF'
# ==============================================================================
# Workbench — Theme & Icons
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
esbenp.prettier-vscode                       # Prettier — Code Formatter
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
EOF
)

clear
echo -e "${CYAN}==============================================================================${NC}"
echo -e "${GREEN} VS Code Extension Installer${NC} ${WHITE}(Linux Edition)${NC}"
echo -e "${CYAN}==============================================================================${NC}"

# Verify VS Code CLI availability
if ! command -v code &> /dev/null; then
    echo -e "${RED}[ERROR] VS Code ('code' command) not found in PATH.${NC}"
    echo -e "${YELLOW}Hint: Ensure VS Code is installed and 'code' is available in /usr/bin or ~/.local/bin.${NC}"
    exit 1
fi

total=0
success=0
failed=0
failed_list=()

while IFS= read -r line || [[ -n "$line" ]]; do
    # Trim leading and trailing whitespace
    line="${line#"${line%%[![:space:]]*}"}"
    line="${line%"${line##*[![:space:]]}"}"

    # Skip empty lines and horizontal divider lines
    [[ -z "$line" || "$line" == "# ==="* ]] && continue

    # Print category headers
    if [[ "$line" == "#"* ]]; then
        echo -e "\n${CYAN}> ${line#\# }${NC}"
        continue
    fi

    # Parse Extension ID and Display Name
    ext_id="${line%%[[:space:]#]*}"
    if [[ "$line" == *"#"* ]]; then
        ext_name="${line#*#}"
        ext_name="${ext_name#"${ext_name%%[![:space:]]*}"}"
    else
        ext_name="$ext_id"
    fi

    ((total++))

    # Accurate character width calculation for clean alignment
    char_len=$(printf "%s" "$ext_name" | wc -m)
    padding=$(( 45 - char_len ))
    [[ $padding -lt 2 ]] && padding=2
    pad_spaces=$(printf '%*s' "$padding" "")

    printf "  Installing: ${WHITE}%s${NC}%s${GRAY}... ${NC}" "$ext_name" "$pad_spaces"

    if code --install-extension "$ext_id" --force < /dev/null &> /dev/null; then
        echo -e "${GREEN}[ SUCCESS ]${NC}"
        ((success++))
    else
        echo -e "${RED}[ FAILED ]${NC}"
        ((failed++))
        failed_list+=("$ext_name ($ext_id)")
    fi
done <<< "$EXTENSIONS"

echo -e "\n${CYAN}==============================================================================${NC}"
echo -e "${GREEN} Done!${NC} Total: ${WHITE}${total}${NC} | Success: ${GREEN}${success}${NC} | Failed: ${RED}${failed}${NC}"

if [[ $failed -gt 0 ]]; then
    echo -e "${YELLOW} Failed Extensions:${NC}"
    for item in "${failed_list[@]}"; do
        echo -e "   ${RED}-${NC} $item"
    done
fi
echo -e "${CYAN}==============================================================================${NC}"
