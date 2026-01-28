# My Neovim Configuration

A modern, feature-rich Neovim setup with IDE-like capabilities.

## Features

- 🎨 **Multiple Modern Themes** - Carbonfox, Sonokai, Kanagawa, Tokyo Night, Catppuccin
- 📁 **File Explorer** - Neo-tree with git integration
- 🔍 **Fuzzy Finder** - Telescope for files, text search, and more
- 🪟 **Per-Window Buffer Lists** - VS Code-style buffer tabs at the top of each pane
- ⚡ **LSP Support** - Language servers via Mason for intelligent code completion
- ✨ **Auto-completion** - nvim-cmp with snippets
- 🎯 **Syntax Highlighting** - Treesitter for 25+ languages
- 🔧 **Auto-formatting** - Format on save with Prettier, Stylua, Black, etc.
- 🐛 **Linting** - ESLint, Pylint support (graceful fallback if not installed)
- 🌿 **Git Integration** - Gitsigns for diffs, vim-fugitive for git commands
- 📊 **Status Line** - Beautiful lualine
- 🖥️ **Integrated Terminal** - Toggleterm for floating terminal
- 💾 **Session Management** - Persistence for workspace sessions
- 🔔 **Diagnostics** - Trouble for better error viewing
- 🎯 **Which-key** - Interactive keybinding hints

## Requirements

- Neovim >= 0.11.0
- Git
- A Nerd Font (for icons)
- ripgrep (for live grep in Telescope)
- Node.js (for some LSP servers)

## Installation

### Backup existing config

```bash
mv ~/.config/nvim ~/.config/nvim.backup
mv ~/.local/share/nvim ~/.local/share/nvim.backup
```

### Clone this config

```bash
git clone https://github.com/picklechips/nvim-config.git ~/.config/nvim
```

### Install plugins

```bash
nvim
```

Plugins will install automatically on first launch via lazy.nvim.

## Key Bindings

Leader key: `Space`

### File Navigation
- `Space + e` - Toggle file explorer
- `Space + f + f` - Find files
- `Space + f + s` - Search text in project
- `Space + f + r` - Recent files
- `Space + f + b` - Find buffers

### LSP
- `gd` - Go to definition
- `gr` - Show references (Telescope)
- `K` - Show documentation
- `Space + ca` - Code actions
- `Space + rn` - Rename symbol
- `[d` / `]d` - Previous/Next diagnostic

### Window Management
- `Ctrl + h/j/k/l` - Navigate windows
- `Space + sv` - Split vertically
- `Space + sh` - Split horizontally

### Terminal
- `Ctrl + \` - Toggle floating terminal

### Git
- `Space + hs` - Stage hunk
- `Space + hp` - Preview hunk
- `]c` / `[c` - Next/Previous hunk

See [KEYBINDINGS.md](./KEYBINDINGS.md) for complete reference.

## Per-Window Buffer Management (VS Code Style!)

This config features a unique per-window buffer system:
- **Each pane maintains its own buffer list** at the top
- Buffers appear in the order you opened them
- `Shift+h/l` cycles through buffers in visual order (left to right)
- Just like VS Code editor groups!

```
┌────────────────────┬────────────────────┐
│  file1  file2     │  file3  file4     │ ← Each pane has its own list
├────────────────────┼────────────────────┤
│ (content)          │ (content)          │
└────────────────────┴────────────────────┘
```

## Themes

Current default: **Carbonfox** (matches Afterglow terminal theme)

Try different themes with:
```vim
:Telescope colorscheme
```

Available themes:
- Nightfox collection (carbonfox, nightfox, duskfox, nordfox, terafox, dayfox)
- Sonokai (andromeda, atlantis, shusia, maia, espresso)
- Kanagawa (wave, dragon, lotus)
- Tokyo Night (night, storm, moon, day)
- Catppuccin (mocha, macchiato, frappe, latte)

## Customization

### Change Theme

Edit `lua/plugins/colorscheme.lua` and change:
```lua
vim.cmd.colorscheme("carbonfox")
```

### Add Plugins

Create a new file in `lua/plugins/` or add to existing plugin files:
```lua
return {
  {
    "author/plugin-name",
    config = function()
      -- plugin configuration
    end,
  },
}
```

### Modify Settings

Edit `lua/config/options.lua` for Neovim options.
Edit `lua/config/keymaps.lua` for custom keybindings.

## File Structure

```
~/.config/nvim/
├── init.lua              # Entry point
├── lua/
│   ├── config/
│   │   ├── lazy.lua     # Plugin manager setup
│   │   ├── options.lua  # Neovim options
│   │   └── keymaps.lua  # Custom keybindings
│   └── plugins/
│       ├── colorscheme.lua  # Themes
│       ├── treesitter.lua   # Syntax highlighting
│       ├── telescope.lua    # Fuzzy finder
│       ├── neo-tree.lua     # File explorer
│       ├── lsp.lua          # Language servers
│       ├── completion.lua   # Auto-completion
│       ├── formatting.lua   # Code formatting
│       ├── linting.lua      # Linting
│       ├── git.lua          # Git integration
│       ├── ui.lua           # UI plugins
│       ├── session.lua      # Session management
│       └── extras.lua       # Additional tools
├── README.md
├── KEYBINDINGS.md
└── .gitignore
```

## Language Server Setup

Install language servers via Mason:
```vim
:Mason
```

Navigate and press `i` to install servers for:
- Lua (lua_ls)
- Python (pyright)
- TypeScript/JavaScript (ts_ls)
- HTML, CSS, Tailwind
- Rust (rust_analyzer)
- Go (gopls)
- And more...

## Troubleshooting

### Check health
```vim
:checkhealth
```

### Sync plugins
```vim
:Lazy sync
```

### Update plugins
```vim
:Lazy update
```

### Clear cache
```bash
rm -rf ~/.local/share/nvim
rm -rf ~/.local/state/nvim
```

Then restart Neovim to reinstall everything.

## Credits

Built with:
- [lazy.nvim](https://github.com/folke/lazy.nvim) - Plugin manager
- [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) - Syntax highlighting
- [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) - Fuzzy finder
- [neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim) - File explorer
- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) - LSP configuration
- [mason.nvim](https://github.com/williamboman/mason.nvim) - LSP installer
- And many more amazing plugins!

## License

MIT
