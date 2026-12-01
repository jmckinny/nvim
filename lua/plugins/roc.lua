return {
  -- LSP: built into the roc compiler, not available via Mason
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        roc_ls = {
          mason = false, -- tell LazyVim not to look for it in Mason
          cmd = { "roc", "experimental-lsp" },
        },
      },
    },
  },

  -- Syntax highlighting
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, { "roc" })
    end,
  },
  -- Formatter
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = { roc = { "roc_fmt" } },
      formatters = {
        roc_fmt = {
          command = "roc",
          args = { "fmt", "$FILENAME" },
          stdin = false,
        },
      },
    },
  },
}
