return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      javascript = { "biome" },
      typescript = { "biome" },
      javascriptreact = { "biome" },
      typescriptreact = { "biome" },
      json = { "biome" },
      jsonc = { "biome" },
    },

    format_on_save = function(bufnr)
      return {
        timeout_ms = 1000,
        lsp_fallback = false, -- biome LSP does not format
      }
    end,
  },
}
