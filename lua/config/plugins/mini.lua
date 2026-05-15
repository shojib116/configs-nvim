return {
  {
    "nvim-mini/mini.nvim",
    enabled = true,
    config = function()
      local statusline = require("mini.statusline")
      statusline.setup({ use_icons = true })
      statusline.section_location = function()
        return "%2l:%-2v"
      end

      -- Update statusline color based on buffer diagnostics
      local function update_statusline_color()
        local buf = vim.api.nvim_get_current_buf()
        local diags = vim.diagnostic.get(buf)

        local has_error, has_warn = false, false
        for _, d in ipairs(diags) do
          if d.severity == vim.diagnostic.severity.ERROR then
            has_error = true
            break
          elseif d.severity == vim.diagnostic.severity.WARN then
            has_warn = true
          end
        end

        local bg = "#0F6E56" -- green = clean
        if has_error then
          bg = "#A32D2D"     -- red
        elseif has_warn then
          bg = "#BA7517"     -- amber
        end

        vim.api.nvim_set_hl(0, "MiniStatuslineModeNormal", { bg = bg, fg = "#ffffff", bold = true })
        vim.api.nvim_set_hl(0, "MiniStatuslineModeInsert", { bg = bg, fg = "#ffffff", bold = true })
        vim.api.nvim_set_hl(0, "MiniStatuslineModeVisual", { bg = bg, fg = "#ffffff", bold = true })
        vim.api.nvim_set_hl(0, "MiniStatuslineModeCommand", { bg = bg, fg = "#ffffff", bold = true })
        vim.api.nvim_set_hl(0, "MiniStatuslineModeOther", { bg = bg, fg = "#ffffff", bold = true })
      end

      vim.api.nvim_create_autocmd({ "DiagnosticChanged", "BufEnter" }, {
        callback = update_statusline_color,
      })
    end,
  },
  {
    "nvim-mini/mini.pairs",
    version = "*",
  },
}
