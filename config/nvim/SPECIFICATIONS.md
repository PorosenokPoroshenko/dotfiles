# Neovim Configuration Specifications

## Goal
Create a modern, fast, and extensible Neovim configuration from scratch using Lua.

## Core Architecture
- **Language**: 100% Lua.
- **Plugin Manager**: [`lazy.nvim`](https://github.com/folke/lazy.nvim) for lazy-loading and speed.
- **Structure**: Modular configuration (plugins separated into their own files).

## Key Features & Plugins

### 1. UX/UI
- **Colorscheme**: `tokyonight.nvim` (Modern, clean aesthetic).
- **Status Line**: `lualine.nvim`.
- **Icons**: `nvim-web-devicons` (requires a Nerd Font).
- **Start Screen**: `dashboard-nvim` or similar (optional, but nice).
- **Which Key**: `which-key.nvim` to help remember keybindings.

### 2. Navigation
- **Fuzzy Finder**: `telescope.nvim` (Files, Grep, Buffers).
- **File Explorer**: `neo-tree.nvim` (Side panel file management).

### 3. Coding Intelligence (IDE features)
- **Syntax Highlighting**: `nvim-treesitter` (Better highlighting based on AST).
- **LSP (Language Server Protocol)**: 
    - `nvim-lspconfig` (Configs).
    - `mason.nvim` (Installer for LSPs/Formatters).
    - `mason-lspconfig.nvim` (Bridge).
- **Autocompletion**: `nvim-cmp` (with snippets `LuaSnip`).
- **Formatting**: `conform.nvim` (Lightweight formatter manager).
- **Linting**: `nvim-lint` (if needed separate from LSP).

### 4. Editing
- **Comments**: `Comment.nvim` (Easy commenting).
- **Autopairs**: `nvim-autopairs`.

## Directory Structure
```text
~/.config/nvim/
├── init.lua             # Entry point
├── lua/
│   ├── config/          # Core options and keymaps
│   │   ├── lazy.lua     # Lazy.nvim bootstrap
│   │   ├── options.lua  # vim.opt settings (line numbers, etc.)
│   │   └── keymaps.lua  # General keymaps
│   └── plugins/         # Plugin specs (lazy.nvim modules)
│       ├── ui.lua       # Colorscheme, lualine
│       ├── lsp.lua      # LSP, Mason, CMP
│       ├── editor.lua   # Telescope, Treesitter, Neo-tree
│       └── coding.lua   # Formatting, comments
```

## Next Steps
1. Create directory structure.
2. Setup `init.lua` to bootstrap `lazy.nvim`.
3. Implement core options.
4. Add plugins group by group.
