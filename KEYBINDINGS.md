# LazyVim Keybindings Reference

Leader key: `<Space>`

## File Navigation

| Key | Action |
|-----|--------|
| `<leader>e` | Toggle file explorer (Neo-tree) |
| `<leader>ef` | Focus file explorer |
| `<leader>ff` | Fuzzy find files |
| `<leader>fr` | Find recent files |
| `<leader>fs` | Find string in project |
| `<leader>fc` | Find string under cursor |
| `<leader>fb` | Find buffers |
| `<leader>fp` | Find projects |

## Window Management

| Key | Action |
|-----|--------|
| `<leader>sv` | Split window vertically |
| `<leader>sh` | Split window horizontally |
| `<leader>se` | Make splits equal size |
| `<leader>sx` | Close current split |
| `<C-h/j/k/l>` | Navigate windows |
| `<C-arrows>` | Resize windows |

## Buffer Navigation

| Key | Action |
|-----|--------|
| `<S-h>` | Previous buffer |
| `<S-l>` | Next buffer |
| `<leader>bd` | Delete buffer |

## LSP (Language Server)

| Key | Action |
|-----|--------|
| `gd` | Go to definition |
| `gD` | Go to declaration |
| `gi` | Go to implementation |
| `gt` | Go to type definition |
| `gR` | Show references |
| `K` | Show documentation |
| `<leader>ca` | Code actions |
| `<leader>rn` | Rename symbol |
| `<leader>d` | Show line diagnostics |
| `<leader>D` | Show buffer diagnostics |
| `[d` | Previous diagnostic |
| `]d` | Next diagnostic |

## Completion

| Key | Action |
|-----|--------|
| `<C-Space>` | Trigger completion |
| `<C-j/k>` | Navigate completion menu |
| `<Tab>` | Accept Supermaven suggestion |
| `<CR>` | Confirm selection |
| `<C-e>` | Abort completion |

## Git

| Key | Action |
|-----|--------|
| `<leader>hs` | Stage hunk |
| `<leader>hr` | Reset hunk |
| `<leader>hS` | Stage buffer |
| `<leader>hp` | Preview hunk |
| `<leader>hb` | Blame line |
| `<leader>tb` | Toggle line blame |
| `[c` | Previous hunk |
| `]c` | Next hunk |

## Formatting & Linting

| Key | Action |
|-----|--------|
| `<leader>mp` | Format file/range |
| `<leader>l` | Trigger linting |

## Diagnostics (Trouble)

| Key | Action |
|-----|--------|
| `<leader>xx` | Toggle Trouble |
| `<leader>xw` | Workspace diagnostics |
| `<leader>xd` | Document diagnostics |

## Terminal

| Key | Action |
|-----|--------|
| `<C-\>` | Toggle floating terminal |
| `<Esc>` | Exit terminal mode |

## Session Management

| Key | Action |
|-----|--------|
| `<leader>qs` | Restore session |
| `<leader>ql` | Restore last session |
| `<leader>qd` | Don't save session |

## Misc

| Key | Action |
|-----|--------|
| `<leader>w` | Save file |
| `<leader>q` | Quit |
| `<leader>nh` | Clear search highlights |
| `gcc` | Toggle line comment |
| `gbc` | Toggle block comment |
| `]t` | Next todo comment |
| `[t` | Previous todo comment |

## Text Manipulation

| Key | Action |
|-----|--------|
| `J` (visual) | Move text down |
| `K` (visual) | Move text up |
| `<` (visual) | Indent left |
| `>` (visual) | Indent right |
| `<C-d>` | Scroll down (centered) |
| `<C-u>` | Scroll up (centered) |

## Features Included

- **File Tree**: Neo-tree with git integration
- **Fuzzy Finder**: Telescope for files, text, and more
- **Auto-completion**: nvim-cmp with LSP support
- **LLM Completion**: Supermaven for AI-powered suggestions
- **Syntax Highlighting**: Treesitter with multiple languages
- **LSP**: Full language server support via Mason
- **Formatting**: Conform.nvim with Prettier, Stylua, Black, etc.
- **Linting**: nvim-lint with ESLint, Pylint, etc.
- **Git Integration**: Gitsigns and Fugitive
- **Status Line**: Lualine with buffer line
- **Terminal**: Toggleterm for integrated terminal
- **Session Management**: Persistence for workspace sessions
- **Diagnostics**: Trouble for better error viewing
- **Which-key**: Interactive keybinding hints
- **And much more!**

## Getting Started

1. Open Neovim: `nvim`
2. Wait for plugins to install automatically
3. Restart Neovim
4. Use `:Mason` to install language servers
5. Use `:Lazy` to manage plugins
6. Use `:checkhealth` to verify setup

Enjoy your IDE-like Neovim experience!
