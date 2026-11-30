# VS Code Setup & Configuration

A curated, ready-to-use Visual Studio Code setup tailored for full-stack development with **Laravel**, **Livewire**, **Filament**, **Tailwind CSS**, **Astro**, and **WSL2**.

## Repository Structure

* **`install.bat`** — Self-contained Windows polyglot script (Batch + PowerShell) for one-click extension installation.
* **`install.sh`** — Bash script for installing extensions on Linux or WSL.
* **`settings.json`** — Global user settings (UI theme, custom icons, formatters, background images, and watcher exclusions).
* **`keybindings.json`** — Custom keyboard shortcuts.
* **`wsl.json`** — Remote WSL/Linux overrides for PHP, Git, and the integrated Bash terminal.

---

## Quick Start

### 1. Install Extensions

**Windows:**
Double-click `install.bat` or run it from your terminal:
```powershell
irm https://raw.githubusercontent.com/atikhasan392/.vscode/main/install.bat -OutFile install.bat; .\install.bat
```

```cmd
curl -fsSL https://raw.githubusercontent.com/atikhasan392/.vscode/main/install.bat -o install.bat && install.bat
```

**Linux / WSL:**
Ensure proper line endings and execute permissions, then run the script:
```bash
curl -fsSL https://raw.githubusercontent.com/atikhasan392/.vscode/main/install.sh | tr -d '\r' > install.sh && chmod +x install.sh && ./install.sh
```

### 2. Apply Settings & Keybindings

1. Open the Command Palette in VS Code (`Ctrl + Shift + P`).
2. Select **Preferences: Open User Settings (JSON)** and paste the contents of `settings.json`.
3. Select **Preferences: Open Keyboard Shortcuts (JSON)** and paste the contents of `keybindings.json`.
4. *(WSL Users)* While connected to WSL, open **Preferences: Open Remote Settings (JSON)** and paste the contents of `wsl.json`.

---

## Included Extensions (37 Total)

* **UI & Theme:** Monokai Pro, Material Icon Theme, Background
* **Utilities:** Color Highlight, Auto Rename Tag, Better Comments, Path Intellisense, SVG Preview, Prettier, EditorConfig, Trailing Spaces
* **Git & DevOps:** GitLab Workflow, DotENV, Remote - WSL
* **Frontend (HTML/CSS/JS/Astro):** HTML End Tag Labels, CSS Class Completion, Tailwind CSS IntelliSense, ESLint, npm Intellisense, Bun, Astro
* **PHP & Laravel Ecosystem:** PHP Debug, Intelephense, Namespace Resolver, DocBlocker, Format HTML in PHP, Laravel Official, Blade (Snippets, Spacer, Formatter), Livewire (Language Support, SFC/Volt, Goto), Filament (Helpers, Snippets), Alpine.js IntelliSense
* **Database & AI:** MySQL Syntax, Redis, Google Antigravity

---

## Custom Shortcuts & Requirements

| Shortcut | Action |
| :--- | :--- |
| `Ctrl + R` | Open recent projects/workspaces |
| `Ctrl + Shift + 8` | Start a new Antigravity conversation |

**Prerequisites:** Ensure `code` is available in your system `PATH`, **Fira Code** font is installed for ligatures, and `/usr/bin/php` & `/usr/bin/git` exist in your WSL environment.
