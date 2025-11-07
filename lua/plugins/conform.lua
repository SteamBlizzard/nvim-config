return {
  "stevearc/conform.nvim",
  cmd = { "ConformInfo" },
  keys = {
    {
      -- Customize or remove this keymap to your liking
      "<leader>f",
      function()
        require("conform").format({ async = true })
      end,
      mode = "",
      desc = "Format buffer",
    },
  },
  opts = {
      -- Configuration options
      formatters_by_ft = {
        python = { "black" }, -- Example for multiple formatters
      },
      format_on_save = {
        lsp_fallback = true, -- Fallback to LSP formatting if a dedicated formatter isn't found
        async = false,
        timeout_ms = 1000,
      }
  }
}
