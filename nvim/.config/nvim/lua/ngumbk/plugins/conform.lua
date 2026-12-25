return {
  "stevearc/conform.nvim",
  event = "BufWritePre",
  cmd = "ConformInfo",
  keys = {
    {
      "<leader>f",
      function()
        require("conform").format({ async = true })
      end,
      desc = "Format buffer",
    },
    {
      "<leader>jb",
      function()
        require("conform").format({
          formatters = { "jq_body" },
          lsp_format = "never",
        })
      end,
      desc = "Parse JSON body",
    },

  },
  ---@module "conform"
  ---@type conform.setupOpts
  opts = {
    formatters_by_ft = {
      json = { "jq" },
    },

    formatters = {
      jq_body = {
        command = "jq",
        args = { ".body |= fromjson" },
        strdin = true,
      },
    },

    default_format_opts = {
      lsp_format = "fallback",
    },

    format_on_save = {
      timeout_ms = 1000,
    },
  },
}
