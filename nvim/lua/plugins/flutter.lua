return {
  -- Flutter tools (wraps Dart LSP)
  {
    "akinsho/flutter-tools.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "mfussenegger/nvim-dap",
    },
    config = function()
      require("flutter-tools").setup({

        lsp = {
          on_attach = function(client, bufnr)
            require("lazyvim.plugins.lsp.keymaps").on_attach(client, bufnr)
          end,
          capabilities = vim.lsp.protocol.make_client_capabilities(),
        },
      })
    end,
  },

  -- Snippets
  {
    "L3MON4D3/LuaSnip",
    dependencies = {
      "rafamadriz/friendly-snippets",
    },
    config = function()
      require("luasnip.loaders.from_vscode").lazy_load()
    end,
  },
}
