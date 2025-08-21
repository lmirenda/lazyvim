return {
  -- Completely disable LazyVim's bufferline configuration
  {
    "akinsho/bufferline.nvim",
    enabled = false, -- Disable the LazyVim version
  },
  
  -- Install our own bufferline with proper dependencies and timing
  {
    "akinsho/bufferline.nvim",
    version = "*",
    event = "VeryLazy", -- Load after other plugins
    dependencies = {
      "nvim-tree/nvim-web-devicons",
      "catppuccin/nvim", -- Ensure colorscheme is loaded first
    },
    config = function()
      -- Wait for colorscheme to be available
      vim.schedule(function()
        require("bufferline").setup({
          options = {
            mode = "buffers",
            themable = true,
            numbers = "none",
            close_command = "bdelete! %d",
            right_mouse_command = "bdelete! %d",
            left_mouse_command = "buffer %d",
            middle_mouse_command = nil,
            indicator = {
              icon = "▎",
              style = "icon",
            },
            buffer_close_icon = "󰅖",
            modified_icon = "●",
            close_icon = "",
            left_trunc_marker = "",
            right_trunc_marker = "",
            max_name_length = 30,
            max_prefix_length = 30,
            tab_size = 21,
            diagnostics = false,
            diagnostics_update_in_insert = false,
            offsets = {
              {
                filetype = "NvimTree",
                text = "File Explorer",
                text_align = "left",
                separator = true,
              },
            },
            color_icons = true,
            show_buffer_icons = true,
            show_buffer_close_icons = true,
            show_close_icon = true,
            show_tab_indicators = true,
            persist_buffer_sort = true,
            separator_style = "thin",
            enforce_regular_tabs = true,
            always_show_bufferline = false,
            sort_by = "insert_after_current",
          },
        })
      end)
    end,
    keys = {
      { "<leader>bp", "<Cmd>BufferLineTogglePin<CR>", desc = "Toggle pin" },
      { "<leader>bP", "<Cmd>BufferLineGroupClose ungrouped<CR>", desc = "Delete non-pinned buffers" },
      { "<S-h>", "<cmd>BufferLineCyclePrev<cr>", desc = "Prev buffer" },
      { "<S-l>", "<cmd>BufferLineCycleNext<cr>", desc = "Next buffer" },
    },
  },
}
