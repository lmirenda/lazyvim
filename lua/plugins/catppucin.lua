return {
  -- Install Catppuccin
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000, -- load before UI plugins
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
        -- add others you use
      },
    },
  },

  -- Tell LazyVim to use it
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin",
    },
  },
}
