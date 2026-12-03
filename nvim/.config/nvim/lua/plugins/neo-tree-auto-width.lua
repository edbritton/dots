local WIDE, NARROW = 140, 130

local function tree_win()
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    if vim.bo[vim.api.nvim_win_get_buf(win)].filetype == "neo-tree" then
      return win
    end
  end
end

local function is_file(buf)
  buf = buf or vim.api.nvim_get_current_buf()
  if not vim.api.nvim_buf_is_valid(buf) then
    return false
  end
  if vim.bo[buf].buftype ~= "" then
    return false
  end
  if vim.bo[buf].filetype == "snacks_dashboard" or vim.bo[buf].filetype == "neo-tree" then
    return false
  end
  -- neo-tree's own buffers are named "neo-tree <source> [n]"; match that raw
  -- name, not the resolved path, so real files containing "neo-tree" work.
  local raw = vim.fn.bufname(buf)
  if raw == "" or raw:match("^neo%-tree ") then
    return false
  end
  if vim.api.nvim_buf_get_name(buf):match("^%a[%w+.-]*://") then
    return false
  end
  return true
end

-- Any normal (non-floating) window showing a real file counts. This makes
-- opening a file from the snacks dashboard/picker work: the file lands in the
-- main window while the picker float still has focus.
local function has_file_window()
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    if vim.api.nvim_win_get_config(win).relative == "" and is_file(vim.api.nvim_win_get_buf(win)) then
      return true
    end
  end
  return false
end

local function show_tree()
  if tree_win() or vim.o.columns < WIDE or not has_file_window() then
    return
  end
  require("neo-tree.command").execute({
    action = "show",
    source = "filesystem",
    dir = require("lazyvim.util").root(),
  })
end

local function hide_tree()
  if vim.o.columns < NARROW and tree_win() then
    require("neo-tree.command").execute({ action = "close" })
  end
end

return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = { close_if_last_window = true },
  init = function()
    local group = vim.api.nvim_create_augroup("NeoTreeAutoWidth", { clear = true })

    vim.api.nvim_create_autocmd("BufWinEnter", {
      group = group,
      callback = function()
        if vim.fn.getcmdtype() ~= "" then
          return
        end
        vim.schedule(show_tree)
      end,
    })

    vim.api.nvim_create_autocmd("VimResized", {
      group = group,
      callback = function()
        vim.schedule(function()
          if vim.o.columns >= WIDE then
            show_tree()
          else
            hide_tree()
          end
        end)
      end,
    })

    vim.schedule(function()
      if vim.o.columns >= WIDE then
        show_tree()
      else
        hide_tree()
      end
    end)
  end,
}
