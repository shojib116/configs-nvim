return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").setup({
        install_dir = vim.fn.stdpath("data") .. "/site",
      })

      -- Install parsers
      require("nvim-treesitter").install({
        "c", "typescript", "javascript", "go", "cpp",
        "lua", "vim", "vimdoc", "query", "markdown", "markdown_inline", "sql"
      })

      -- Enable highlighting via autocmd (no built-in highlight module on main)
      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          local buf = args.buf
          local ft = vim.bo[buf].filetype
          local lang = vim.treesitter.language.get_lang(ft)

          if not lang then return end

          -- Skip large files
          local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
          if ok and stats and stats.size > 100 * 1024 then return end

          -- Try to start treesitter; ignore if parser isn't installed
          pcall(vim.treesitter.start, buf, lang)
        end,
      })
    end,
  },
}
