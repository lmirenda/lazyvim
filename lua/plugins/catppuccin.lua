return {
  -- Disable LazyVim's default colorscheme plugins to prevent conflicts
  { "folke/tokyonight.nvim", enabled = false },
  
  -- Install Catppuccin
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000, -- load before UI plugins
    lazy = false, -- make sure we load this during startup if it is your main colorscheme
    opts = {
      flavour = "mocha", -- latte, frappe, macchiato, mocha
      transparent_background = false, -- set true if you want transparency
      integrations = {
        cmp = true,
        gitsigns = true,
        treesitter = true,
        telescope = true,
        which_key = true,
        mason = true,
        noice = true,
        notify = true,
        lsp_trouble = true,
        leap = true,
        bufferline = true, -- enable bufferline integration
      },
    },
    config = function(_, opts)
      require("catppuccin").setup(opts)
      vim.cmd.colorscheme("catppuccin")
    end,
  },

  -- Completely override LazyVim's colorscheme configuration
  {
    "LazyVim/LazyVim", 
    opts = {
      colorscheme = "catppuccin",
    },
  },
}
