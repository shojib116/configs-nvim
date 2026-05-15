return {
  "nvim-mini/mini.files",
  version = "*",
  lazy = false,
  config = function()
    local MiniFiles = require("mini.files")
    MiniFiles.setup()

    local nsMiniFiles = vim.api.nvim_create_namespace("mini_files_diagnostics")

    -- Define highlight groups
    vim.api.nvim_set_hl(0, "MiniFilesError", { fg = "#A32D2D", bold = true })
    vim.api.nvim_set_hl(0, "MiniFilesWarn", { fg = "#BA7517", bold = true })

    local severity_hl = {
      [vim.diagnostic.severity.ERROR] = "MiniFilesError",
      [vim.diagnostic.severity.WARN]  = "MiniFilesWarn",
    }

    -- Build { absolute_path = highest_severity } from all loaded buffers,
    -- then propagate severity up to every ancestor directory.
    local function collect_diagnostics()
      local result = {}
      for _, buf in ipairs(vim.api.nvim_list_bufs()) do
        if vim.api.nvim_buf_is_loaded(buf) then
          local name = vim.api.nvim_buf_get_name(buf)
          if name ~= "" then
            local diags = vim.diagnostic.get(buf, {
              severity = { min = vim.diagnostic.severity.WARN },
            })
            if #diags > 0 then
              -- Lower severity number = more serious (ERROR=1, WARN=2)
              local worst = 99
              for _, d in ipairs(diags) do
                if d.severity < worst then worst = d.severity end
              end
              -- Mark the file
              result[name] = math.min(result[name] or 99, worst)
              -- Propagate to every ancestor directory
              local dir = vim.fs.dirname(name)
              while dir and dir ~= "/" and dir ~= "" do
                result[dir] = math.min(result[dir] or 99, worst)
                dir = vim.fs.dirname(dir)
              end
            end
          end
        end
      end
      return result
    end

    -- Draw a colored dot at the end of lines whose entry has diagnostics
    vim.api.nvim_create_autocmd("User", {
      pattern = "MiniFilesBufferUpdate",
      callback = function(args)
        local buf = args.data.buf_id
        vim.api.nvim_buf_clear_namespace(buf, nsMiniFiles, 0, -1)

        local diag_map = collect_diagnostics()

        for i = 1, vim.api.nvim_buf_line_count(buf) do
          local entry = MiniFiles.get_fs_entry(buf, i)
          if entry and diag_map[entry.path] then
            local hl = severity_hl[diag_map[entry.path]]
            if hl then
              vim.api.nvim_buf_set_extmark(buf, nsMiniFiles, i - 1, 0, {
                virt_text = { { "●", hl } },
                virt_text_pos = "eol",
                hl_mode = "combine",
              })
            end
          end
        end
      end,
    })

    -- Refresh open mini.files windows when diagnostics change
    vim.api.nvim_create_autocmd("DiagnosticChanged", {
      callback = function()
        for _, win in ipairs(vim.api.nvim_list_wins()) do
          local buf = vim.api.nvim_win_get_buf(win)
          if vim.bo[buf].filetype == "minifiles" then
            vim.api.nvim_exec_autocmds("User", {
              pattern = "MiniFilesBufferUpdate",
              data = { buf_id = buf },
            })
          end
        end
      end,
    })
  end,
}
