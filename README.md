# VS Code Configuration & Setup

A curated, production-ready Visual Studio Code environment engineered for modern full-stack web development with **Laravel**, **Livewire**, **Filament**, **Tailwind CSS**, **Astro**, and **WSL2**.

---

## Repository Structure

| File | Platform | Description |
| :--- | :--- | :--- |
| **`install.bat`** | Windows | Self-contained polyglot script (Batch + PowerShell) that installs all extensions and self-deletes upon completion. |
| **`install.sh`** | Linux / WSL | Native Bash installer with aligned status reporting and automatic cleanup on exit. |
| **`settings.json`** | Global | Core editor preferences, UI theme, icon pack, language formatters, and file watcher exclusions. |
| **`keybindings.json`** | Global | Custom keyboard shortcuts for streamlined navigation and AI workflows. |
| **`wsl.json`** | Remote WSL | Linux-specific path overrides for PHP, Git, and the integrated Bash shell. |

---

## Prerequisites

Before running the setup, verify the following requirements:

- **VS Code CLI:** The `code` command must be registered in your system `PATH`.
- **Typography:** [**Fira Code**](https://github.com/tonsky/FiraCode) installed locally to enable font ligatures.
- **WSL2 Binaries *(Optional)*:** `/usr/bin/php` and `/usr/bin/git` available inside your WSL distribution.

---

## Quick Start

### 1. Automated Extension Installation

Both installer scripts automatically download, execute, and **remove themselves** once finished.

#### Windows
Run either command in your preferred terminal (no Git installation required):

* **PowerShell:**
  ```powershell
  irm https://raw.githubusercontent.com/atikhasan392/.vscode/main/install.bat -OutFile install.bat; .\install.bat
  ```

* **Command Prompt (CMD):**
  ```cmd
  curl -fsSL https://raw.githubusercontent.com/atikhasan392/.vscode/main/install.bat -o install.bat && install.bat
  ```

#### Linux / WSL2
```bash
curl -fsSL https://raw.githubusercontent.com/atikhasan392/.vscode/main/install.sh | tr -d '\r' > install.sh && chmod +x install.sh && ./install.sh
```

---

### 2. Apply Editor Configurations

1. Open the Command Palette in VS Code (`Ctrl + Shift + P`).
2. **User Settings:** Run `Preferences: Open User Settings (JSON)` and paste the contents of `settings.json`.
3. **Keybindings:** Run `Preferences: Open Keyboard Shortcuts (JSON)` and paste the contents of `keybindings.json`.
4. **Remote WSL *(Optional)*:** While connected to a WSL session, run `Preferences: Open Remote Settings (JSON)` and paste the contents of `wsl.json`.

---

## Extension Stack (39 Extensions)

| Category | Included Extensions |
| :--- | :--- |
| **Workbench & UI** | Monokai Pro, Material Icon Theme, Background |
| **Editor Utilities** | Color Highlight, Auto Rename Tag, Better Comments, Path Intellisense, SVG Preview, Prettier, EditorConfig, Trailing Spaces |
| **Version Control & Packages** | GitLab Workflow, Version Lens, Composer |
| **HTML, CSS & Tailwind** | HTML End Tag Labels, CSS Class Completion, Tailwind CSS IntelliSense |
| **JavaScript, Bun & Astro** | ESLint, npm Intellisense, Bun for Visual Studio Code, Astro |
| **PHP Core** | PHP Debug, PHP Intelephense, PHP Namespace Resolver, PHP DocBlocker, Format HTML in PHP |
| **Laravel Ecosystem** | Laravel (Official), Blade Snippets, Blade Spacer, Blade Formatter, Livewire Support, Livewire SFC/Volt, Livewire Goto, Filament Helpers, Filament Snippets, Alpine.js IntelliSense |
| **Database & Environment** | MySQL Syntax, Redis for VS Code, DotENV, Remote - WSL |
| **AI Assistant** | Google Antigravity |

---

## Custom Keybindings

| Shortcut | Command / Action |
| :--- | :--- |
| `Ctrl + R` | Open recent projects and workspaces |
| `Ctrl + Shift + 8` | Start a new Google Antigravity conversation |
