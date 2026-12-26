-- LSP/formatação/lint para shell: .sh, .bash, .zsh e .fish
return {
  { import = "astrocommunity.pack.bash" },
  { import = "astrocommunity.pack.fish" },

  {
    "AstroNvim/astrolsp",
    ---@type AstroLSPOpts
    opts = {
      config = {
        bashls = {
          filetypes = { "sh", "bash", "zsh" },
          settings = {
            bashIde = {
              globPattern = "*@(.sh|.inc|.bash|.command)",
              shellcheckPath = "shellcheck",
            },
          },
        },
        -- fish-lsp não está no Mason: precisa do binário no PATH (npm i -g fish-lsp)
        fish_lsp = {
          cmd = { "fish-lsp", "start" },
          filetypes = { "fish" },
          root_markers = { "config.fish", ".git" },
        },
      },
      servers = vim.fn.executable("fish-lsp") == 1 and { "fish_lsp" } or {},
    },
  },

  {
    "nvimtools/none-ls.nvim",
    optional = true,
    opts = function(_, opts)
      local nls = require "null-ls"
      -- shellcheck já é usado pelo bashls; o none-ls cuida só da formatação
      opts.sources = require("astrocore").list_insert_unique(opts.sources or {}, {
        nls.builtins.formatting.shfmt,
      })
    end,
  },

  {
    "stevearc/conform.nvim",
    optional = true,
    opts = {
      formatters_by_ft = {
        bash = { "shfmt", "shellcheck" },
      },
    },
  },

  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = {
      linters_by_ft = {
        bash = { "shellcheck" },
      },
    },
  },
}
