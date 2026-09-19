return {
  'stevearc/oil.nvim',
  keys = {
    { "-", "<cmd>Oil<CR>", desc = "Open parent directory" },
    {
      "<leader>th",
      function()
        require("oil").toggle_hidden()
      end,
      desc = "Toggle hidden files",
    },
  },
  ---@module 'oil'
  ---@type oil.SetupOpts
  opts = {},
  -- Optional dependencies
  dependencies = { { "nvim-mini/mini.icons", opts = {} } },
  -- dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if you prefer nvim-web-devicons
  -- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
  lazy = false,
}
