-- Odin language support: syntax highlighting, LSP, formatting, run/build and debugging

local function is_odin_file(name)
  return name:match("%.odin$") ~= nil
end

---Find the Odin project root: `ols.json` / `.git`, otherwise the nearest
---directory containing `.odin` files (using the parent when that directory is `src`).
local function find_odin_root()
  local buf = vim.api.nvim_buf_get_name(0)
  if buf == "" then return vim.uv.cwd() end

  local root = vim.fs.root(buf, { "ols.json", ".git" })
  if root then return root end

  local dir = vim.fs.dirname(buf)
  while dir do
    if #vim.fs.find(function(name) return is_odin_file(name) end, { path = dir, type = "file", limit = 1 }) > 0 then
      if vim.fs.basename(dir) == "src" then
        local parent = vim.fs.dirname(dir)
        if parent then return parent end
      end
      return dir
    end
    local parent = vim.fs.dirname(dir)
    if not parent or parent == dir then break end
    dir = parent
  end

  return vim.fs.dirname(buf)
end

---Which path (`src` or `.`) should be passed to `odin run/build`.
local function odin_target(root)
  local src = vim.fs.joinpath(root, "src")
  if
    vim.fn.isdirectory(src) == 1
    and #vim.fs.find(function(name) return is_odin_file(name) end, { path = src, type = "file", limit = 1 }) > 0
  then
    return "src"
  end
  if #vim.fs.find(function(name) return is_odin_file(name) end, { path = root, type = "file", limit = 1 }) > 0 then
    return "."
  end
  local file_dir = vim.fs.dirname(vim.api.nvim_buf_get_name(0))
  return vim.fs.relpath(root, file_dir) or "."
end

local function odin_task(name, subcmd)
  return function()
    local root = find_odin_root()

    vim.cmd "write"

    local overseer = require "overseer"
    local task = overseer.new_task {
      name = name,
      cmd = { "odin", subcmd, odin_target(root) },
      cwd = root,
    }
    task:start()
    overseer.open { enter = false } -- abre o painel sem roubar o foco
  end
end

---Build a debug binary into Neovim's cache dir and return its path.
local function build_debug_exe(root)
  local target = odin_target(root)
  local project = vim.fs.basename(root)
  local cache = vim.fs.joinpath(vim.fn.stdpath "cache", "odin-dap", ("%s-%s"):format(project, vim.fn.sha256(root):sub(1, 8)))
  vim.fn.mkdir(cache, "p")
  local exe = vim.fs.joinpath(cache, project .. "-debug.exe")

  local result = vim
    .system({ "odin", "build", target, "-debug", "-out:" .. exe }, { cwd = root, text = true })
    :wait()
  if result.code ~= 0 then
    error("Odin build failed:\n" .. (result.stderr or result.stdout or ""))
  end
  return exe
end

local function setup_odin_dap()
  local dap = require "dap"
  dap.configurations.odin = {
    {
      type = "codelldb",
      request = "launch",
      name = "Launch Odin project (debug)",
      program = function()
        vim.cmd "write"
        return build_debug_exe(find_odin_root())
      end,
      cwd = function() return find_odin_root() end,
      stopOnEntry = false,
    },
  }
end

return {
  {
    "stevearc/overseer.nvim",
    opts = {},
    keys = {
      { "<F6>", odin_task("Odin Run", "run"), ft = "odin", desc = "Run Odin project" },
      { "<F7>", odin_task("Odin Build", "build"), ft = "odin", desc = "Build Odin project" },
    },
  },
  {
    "mfussenegger/nvim-dap",
    lazy = true,
    config = function()
      require("astronvim.plugins.configs.nvim-dap")()
      setup_odin_dap()
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "odin" } },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        odin = { "odinfmt" },
      },
    },
  },
}
