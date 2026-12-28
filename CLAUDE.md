# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

This is a personal dotfiles repository containing configuration files for various development tools and applications. The primary focus is on Neovim configuration with custom plugins and settings.

## Repository Structure

- `nvim/` - Neovim configuration (see below)
- `zsh/`, `.zsh_profile`, `starship`, `tmux/`, `zellij/`, `ghostty/`, `cmux-next/` - Shell and terminal
- `aerospace/`, `sketchybar/` - Window management and menu bar
- `git/`, `.gitignore_global` - Git

Many other directories here are app-generated and untracked. Check `git ls-files` before assuming something is part of the dotfiles.

## Neovim Configuration

Requires Neovim 0.12+ (the nvim-treesitter `main` branch needs it).

- `nvim/init.lua` - Loads `config/`, bootstraps lazy.nvim, imports every file in `lua/plugins/`
- `nvim/lua/config/` - `options.lua`, `mappings.lua`, `autocommands.lua`
- `nvim/lua/plugins/` - One file per plugin or feature

### Plugin Files

- **LSP & completion**: `lsp.lua` (`vim.lsp.config` + Mason), `blink.lua`
- **Formatting & linting**: `conform.lua`, `lint.lua`
- **Syntax**: `treesitter.lua`
- **Search & navigation**: `fzf-lua.lua` (the picker; Telescope is not used), `harpoon.lua`, `trouble.lua`, `todo_comments.lua`
- **Editing & files**: `mini.lua` (surround, comment, ai, files, diff)
- **Git**: `git.lua` (lazygit, git-blame)
- **AI**: `avante.lua` (Claude Code over ACP)
- **UI**: `appearance.lua`, `lualine.lua`, `whichkey.lua`

### Conventions

- `whichkey.lua` lists keymap descriptions separately from where the keys are defined. Update both when changing a mapping.
- Mason servers are enabled automatically. `pyright` is excluded because `basedpyright` replaces it.
- Python linting comes from the ruff LSP, not nvim-lint.
- Format Lua with stylua (`nvim/.stylua.toml`); Mason installs it at `~/.local/share/nvim/mason/bin/stylua`.
- `nvim/lazy-lock.json` is gitignored, so plugin versions are not tracked in this repository.

### Verifying Changes

There is no test suite. Start Neovim, check `:messages`, and run `:checkhealth`.

## Important Notes

- This is a personal configuration repository, not a shared development project
- The configuration is designed for macOS
