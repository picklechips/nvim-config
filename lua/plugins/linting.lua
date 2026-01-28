return {
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      local lint = require("lint")

      lint.linters_by_ft = {
        javascript = { "eslint_d" },
        typescript = { "eslint_d" },
        javascriptreact = { "eslint_d" },
        typescriptreact = { "eslint_d" },
        python = { "pylint" },
      }

      local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })

      -- Safe linting function that catches errors
      local function safe_lint()
        local success, err = pcall(lint.try_lint)
        if not success then
          -- Silently ignore linting errors (linter not installed, etc.)
          -- Uncomment the line below if you want to see errors:
          -- vim.notify("Linting error: " .. tostring(err), vim.log.levels.WARN)
        end
      end

      vim.api.nvim_create_autocmd({ "BufWritePost" }, {
        group = lint_augroup,
        callback = safe_lint,
      })

      vim.keymap.set("n", "<leader>l", safe_lint, { desc = "Trigger linting for current file" })
    end,
  },
}
