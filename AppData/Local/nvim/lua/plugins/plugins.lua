return {
  {
    "tpope/vim-fugitive",
  },
  {
    "folke/snacks.nvim",
    opts = {
      explorer = {
        sources = {
          files = {
            hidden = true,
            auto_close = false,
          },
        },
      },
      picker = {
        sources = {
          files = { hidden = true },
          grep = { hidden = true },
          explorer = { hidden = true },
        },
      },
    },
  },
  {
    "navarasu/onedark.nvim",
    priority = 1000, -- make sure to load this before all the other start plugins
    config = function()
      require("onedark").setup({
        style = "deep",
      })
      require("onedark").load()
    end,
  },
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = function(_, opts)
      opts.sections.lualine_z = {
        function()
          return "✌️"
        end,
      }
    end,
  },
  {
    "saghen/blink.cmp",
    opts = {
      completion = {
        list = {
          selection = {
            preselect = false,
          },
        },
      },

      keymap = {
        preset = "enter",

        ["<Tab>"] = { "select_and_accept", "fallback" },
        ["<Esc>"] = { "cancel", "fallback" },
      },
    },
  },
}
