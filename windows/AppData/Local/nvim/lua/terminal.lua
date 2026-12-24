-- Toggle the default terminal (terminal #1), keeping it in Neovim's current working directory.
local M = {}

function M.toggle()
  -- <F7> calls this directly, so make sure toggleterm (and its opts) is loaded first.
  require("lazy").load { plugins = { "toggleterm.nvim" } }
  local cwd = vim.fn.getcwd()
  local terms = require "toggleterm.terminal"
  local term = terms.get(1, true)

  if not term then
    term = terms.Terminal:new {
      id = 1,
      direction = "horizontal",
      hidden = true,
      dir = cwd,
    }
  elseif term.dir and vim.fs.normalize(term.dir) ~= vim.fs.normalize(cwd) then
    if term.job_id and term.bufnr and vim.api.nvim_buf_is_valid(term.bufnr) then
      term:send("cd " .. vim.fn.shellescape(cwd), true)
    end
    term.dir = cwd
  end

  term:toggle()
end

return M
