return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        ruff = {},
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        python = { "ruff_format" },
      },
    },
  },
}
