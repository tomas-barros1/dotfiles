return {
  {
    -- blink.cmp's signature help is more reliable than AstroLSP's basic
    -- trigger-char autocmd: it shows docs, highlights the active parameter,
    -- refreshes while typing/navigating args and works after accepting a
    -- completion (auto-brackets).
    "saghen/blink.cmp",
    opts = {
      signature = {
        enabled = true,
        trigger = {
          show_on_keyword = false,
          show_on_trigger_character = true,
          show_on_insert_on_trigger_character = true,
          show_on_accept_on_trigger_character = true,
        },
        window = {
          show_documentation = true,
        },
      },
    },
  },
  {
    "AstroNvim/astrolsp",
    ---@type AstroLSPOpts
    opts = {
      features = {
        -- hand signature help over to blink.cmp (avoid duplicate popups)
        signature_help = false,
      },
      formatting = {
        format_on_save = {
          enabled = true,
        },
      },
      config = {
        ols = {
          settings = {
            ols = {
              -- signature help inside composite literals / struct constructors
              enable_comp_lit_signature_help = true,
              enable_comp_lit_signature_help_use_docs = true,
            },
          },
        },
      },
    },
  },
}
