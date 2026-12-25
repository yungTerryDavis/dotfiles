return {
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      {
        "folke/lazydev.nvim",
        ft = "lua", -- only load on lua files
        opts = {
          library = {
            -- See the configuration section for more details
            -- Load luvit types when the `vim.uv` word is found
            { path = "${3rd}/luv/library", words = { "vim%.uv" } },
          },
        },
      },
    },
    config = function()
      -- vim.lsp.config("*", {
      --   capabilities = require("blink.cmp").get_lsp_capabilities(),
      -- })

      vim.lsp.enable("lua_ls")
      vim.lsp.enable("basedpyright")

      vim.diagnostic.config({
        virtual_text = true,
      })
    end,
  },
}
