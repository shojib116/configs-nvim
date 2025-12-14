return {
  {
    "NeogitOrg/neogit",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "sindrets/diffview.nvim",

      "nvim-telescope/telescope.nvim",
    },

    {
      "lewis6991/gitsigns.nvim",
      dependencies = { "nvim-lua/plenary.nvim" },
      config = function()
        require("gitsigns").setup {
          signs = {
            add          = { text = "+" },
            change       = { text = "│" },
            delete       = { text = "-" },
            topdelete    = { text = "‾" },
            changedelete = { text = "~" },
          },
          numhl = false,  -- highlight line numbers (optional)
          linehl = false, -- highlight entire line (optional)
          watch_gitdir = { interval = 1000 },
        }
      end
    }
  } }
