return {
  -- Colorscheme (Everforest Soft for low eye strain)
  {
    "sainnhe/everforest",
    priority = 1000,
    config = function()
      vim.g.everforest_background = "soft"
      vim.g.everforest_better_performance = 1
      vim.cmd([[colorscheme everforest]])
    end,
  },

  -- Status line
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        theme = "everforest",
        component_separators = "|",
        section_separators = "",
      },
    },
  },
  
  -- Icons
  { "nvim-tree/nvim-web-devicons", lazy = true },
}