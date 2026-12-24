-- Terminal: PowerShell 7 (-NoLogo) opened in the current working directory with <F7>.
local has_pwsh = vim.fn.executable "pwsh" == 1
  or vim.fn.executable "pwsh.exe" == 1
  -- Windows Store aliases (winget install of PowerShell 7) are symlinks that
  -- Neovim's executable() does not detect, so check the alias directly too.
  or vim.fn.filereadable(vim.fn.expand "~/AppData/Local/Microsoft/WindowsApps/pwsh.exe") == 1

return {
  {
    "akinsho/toggleterm.nvim",
    opts = {
      shell = has_pwsh and "pwsh -NoLogo" or vim.o.shell,
      autochdir = true,
    },
    specs = {
      {
        "AstroNvim/astrocore",
        opts = {
          mappings = {
            n = {
              ["<F7>"] = {
                "<Cmd>lua require('terminal').toggle()<CR>",
                desc = "Toggle terminal (pwsh)",
              },
            },
            t = {
              ["<F7>"] = {
                "<Cmd>lua require('terminal').toggle()<CR>",
                desc = "Toggle terminal (pwsh)",
              },
            },
            i = {
              ["<F7>"] = {
                "<Esc><Cmd>lua require('terminal').toggle()<CR>",
                desc = "Toggle terminal (pwsh)",
              },
            },
          },
        },
      },
    },
  },
}
