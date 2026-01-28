-- Per-window buffer tracking and display
-- This creates VS Code-like behavior where each pane has its own buffer list

local M = {}

-- Store buffer history per window
-- Format: { [win_id] = { buf1, buf2, buf3, ... } }
M.window_buffers = {}

-- Add buffer to window's history (static order - doesn't reorder on access)
function M.track_buffer(win_id, buf_id)
  if not M.window_buffers[win_id] then
    M.window_buffers[win_id] = {}
  end

  -- Check if buffer already exists in this window's list
  for _, buf in ipairs(M.window_buffers[win_id]) do
    if buf == buf_id then
      return -- Already tracked, don't change order
    end
  end

  -- Add to end of list (only if new)
  table.insert(M.window_buffers[win_id], buf_id)
end

-- Get buffers for a specific window
function M.get_window_buffers(win_id)
  return M.window_buffers[win_id] or {}
end

-- Clean up closed buffers from all windows
function M.cleanup_closed_buffers()
  for win_id, buffers in pairs(M.window_buffers) do
    -- Remove buffers that no longer exist
    local valid_buffers = {}
    for _, buf in ipairs(buffers) do
      if vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].buflisted then
        table.insert(valid_buffers, buf)
      end
    end
    M.window_buffers[win_id] = valid_buffers
  end

  -- Remove windows that no longer exist
  for win_id, _ in pairs(M.window_buffers) do
    if not vim.api.nvim_win_is_valid(win_id) then
      M.window_buffers[win_id] = nil
    end
  end
end

-- Generate winbar string for a window
function M.get_winbar()
  local win_id = vim.api.nvim_get_current_win()
  local current_buf = vim.api.nvim_get_current_buf()
  local buffers = M.get_window_buffers(win_id)

  if #buffers == 0 then
    return ""
  end

  local parts = {}

  for _, buf in ipairs(buffers) do
    if vim.api.nvim_buf_is_valid(buf) then
      local name = vim.api.nvim_buf_get_name(buf)
      local filename = vim.fn.fnamemodify(name, ":t")

      if filename ~= "" then
        local modified = vim.bo[buf].modified
        local is_current = buf == current_buf

        -- Get file icon
        local icon = "󰈔"
        local has_devicons, devicons = pcall(require, "nvim-web-devicons")
        if has_devicons then
          local file_icon, _ = devicons.get_icon(filename, nil, { default = true })
          if file_icon then
            icon = file_icon
          end
        end

        if is_current then
          table.insert(parts, "%#WinBarBufferActive#" .. " " .. icon .. " " .. filename .. (modified and " ●" or "") .. " %*")
        else
          -- Make inactive buffers clickable to switch to them
          local switch_cmd = string.format(":<C-u>lua vim.api.nvim_set_current_buf(%d)<CR>", buf)
          table.insert(parts, "%#WinBarBufferInactive#%" .. buf .. "@v:lua.require('config.window-buffers').switch_to_buffer@" .. " " .. icon .. " " .. filename .. (modified and " ●" or "") .. " %*")
        end
      end
    end
  end

  return table.concat(parts, " ")
end

-- Switch to buffer (for clicking in winbar)
function M.switch_to_buffer(buf_id)
  vim.api.nvim_set_current_buf(tonumber(buf_id))
end

-- Navigate to next buffer in window's list (left to right)
function M.next_buffer()
  local win_id = vim.api.nvim_get_current_win()
  local current_buf = vim.api.nvim_get_current_buf()
  local buffers = M.get_window_buffers(win_id)

  if #buffers <= 1 then
    return -- Nothing to switch to
  end

  -- Find current buffer index
  local current_index = nil
  for i, buf in ipairs(buffers) do
    if buf == current_buf then
      current_index = i
      break
    end
  end

  if current_index then
    -- Go to next buffer (wrap around)
    local next_index = current_index + 1
    if next_index > #buffers then
      next_index = 1
    end
    vim.api.nvim_set_current_buf(buffers[next_index])
  end
end

-- Navigate to previous buffer in window's list (right to left)
function M.prev_buffer()
  local win_id = vim.api.nvim_get_current_win()
  local current_buf = vim.api.nvim_get_current_buf()
  local buffers = M.get_window_buffers(win_id)

  if #buffers <= 1 then
    return -- Nothing to switch to
  end

  -- Find current buffer index
  local current_index = nil
  for i, buf in ipairs(buffers) do
    if buf == current_buf then
      current_index = i
      break
    end
  end

  if current_index then
    -- Go to previous buffer (wrap around)
    local prev_index = current_index - 1
    if prev_index < 1 then
      prev_index = #buffers
    end
    vim.api.nvim_set_current_buf(buffers[prev_index])
  end
end

-- Delete current buffer from window's list (keeps pane open)
function M.delete_buffer()
  local win_id = vim.api.nvim_get_current_win()
  local current_buf = vim.api.nvim_get_current_buf()
  local buffers = M.get_window_buffers(win_id)

  -- Find current buffer index
  local current_index = nil
  for i, buf in ipairs(buffers) do
    if buf == current_buf then
      current_index = i
      break
    end
  end

  if #buffers > 1 and current_index then
    -- Switch to another buffer before deleting
    local next_index = current_index + 1
    if next_index > #buffers then
      next_index = current_index - 1
    end
    vim.api.nvim_set_current_buf(buffers[next_index])
  end

  -- Remove from window's list
  if current_index then
    table.remove(M.window_buffers[win_id], current_index)
  end

  -- Delete the buffer using Bdelete (keeps window open)
  local ok, _ = pcall(vim.cmd, "Bdelete " .. current_buf)
  if not ok then
    -- Fallback to regular delete if Bdelete not available
    vim.cmd("bdelete " .. current_buf)
  end

  -- Update winbar
  vim.wo.winbar = M.get_winbar()
end

-- Setup autocommands
function M.setup()
  -- Track buffer when entering it
  vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter" }, {
    callback = function()
      local win_id = vim.api.nvim_get_current_win()
      local buf_id = vim.api.nvim_get_current_buf()

      -- Only track normal buffers
      if vim.bo[buf_id].buflisted and vim.bo[buf_id].buftype == "" then
        M.track_buffer(win_id, buf_id)
      end
    end,
  })

  -- Update winbar
  vim.api.nvim_create_autocmd({ "BufEnter", "WinEnter", "BufFilePost", "BufWritePost" }, {
    callback = function()
      if vim.bo.filetype ~= "neo-tree" and vim.bo.buftype == "" then
        vim.wo.winbar = M.get_winbar()
      end
    end,
  })

  -- Cleanup on buffer delete
  vim.api.nvim_create_autocmd("BufDelete", {
    callback = function()
      vim.schedule(function()
        M.cleanup_closed_buffers()
        -- Refresh winbar for all windows
        for _, win in ipairs(vim.api.nvim_list_wins()) do
          if vim.api.nvim_win_is_valid(win) then
            local buf = vim.api.nvim_win_get_buf(win)
            if vim.bo[buf].buftype == "" and vim.bo[buf].filetype ~= "neo-tree" then
              vim.api.nvim_win_call(win, function()
                vim.wo.winbar = M.get_winbar()
              end)
            end
          end
        end
      end)
    end,
  })

  -- Set highlight groups
  local function set_highlights()
    vim.api.nvim_set_hl(0, "WinBarBufferActive", { fg = "#89b4fa", bold = true, bg = "#313244" })
    vim.api.nvim_set_hl(0, "WinBarBufferInactive", { fg = "#a6adc8", bg = "#1e1e2e" })
  end

  vim.api.nvim_create_autocmd("ColorScheme", { callback = set_highlights })
  set_highlights()

  -- Disable global tabline
  vim.opt.showtabline = 0
end

return M
