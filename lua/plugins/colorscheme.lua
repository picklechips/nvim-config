return {
  -- Nightfox - Modern, vibrant theme (matches Afterglow well)
  {
    "EdenEast/nightfox.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("nightfox").setup({
        options = {
          transparent = false,
          terminal_colors = true,
          dim_inactive = false,
          styles = {
            comments = "italic",
            keywords = "bold",
            types = "italic,bold",
          },
        },
      })
      vim.cmd.colorscheme("carbonfox")
    end,
  },

  -- Sonokai - Modern Monokai variant (very similar to Afterglow)
  {
    "sainnhe/sonokai",
    lazy = false,
    priority = 999,
    config = function()
      vim.g.sonokai_style = "andromeda" -- Options: default, atlantis, andromeda, shusia, maia, espresso
      vim.g.sonokai_better_performance = 1
      vim.g.sonokai_enable_italic = 1
    end,
  },

  -- Tokyo Night - Clean, modern dark theme
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 998,
    config = function()
      require("tokyonight").setup({
        style = "night",
        transparent = false,
        terminal_colors = true,
        styles = {
          comments = { italic = true },
          keywords = { italic = true },
        },
      })
    end,
  },

  -- Kanagawa - Dark, warm theme inspired by Japanese art
  {
    "rebelot/kanagawa.nvim",
    lazy = false,
    priority = 997,
    config = function()
      require("kanagawa").setup({
        transparent = false,
        terminal_colors = true,
        colors = {
          theme = {
            all = {
              ui = {
                bg_gutter = "none",
              },
            },
          },
        },
      })
    end,
  },

  -- Catppuccin - Pastel theme (backup option)
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 996,
    config = function()
      require("catppuccin").setup({
        flavour = "mocha",
        transparent_background = false,
      })
    end,
  },
}
