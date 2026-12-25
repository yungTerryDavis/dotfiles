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
  opts = {
    keymaps = {
      ["<C-h>"] = false,
      ["<C-l>"] = false,
    },
    watch_for_changes = true,
  },
  -- Optional dependencies
  dependencies = { { "nvim-mini/mini.icons", opts = {} } },
  lazy = false,
}
