return {
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!

{
  "neovim/nvim-lspconfig",
  config = function()
    local lspconfig = require("lspconfig")
    local capabilities = require("cmp_nvim_lsp").default_capabilities()

    -- Global diagnostic configuration
    vim.diagnostic.config({
      virtual_text = true,   -- inline error messages
      signs = true,          -- show signs in gutter
      underline = true,      -- underline errors
      update_in_insert = false,
      severity_sort = true,
    })

    -- Optional: set keymaps for diagnostics
    vim.keymap.set("n", "<leader>ee", vim.diagnostic.open_float, { desc = "Show diagnostics float" })
    vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Go to previous diagnostic" })
    vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Go to next diagnostic" })

    -- Setup clangd (C/C++)
    lspconfig.clangd.setup({
      capabilities = capabilities,
    })

    -- Setup pyright (Python)
    lspconfig.pyright.setup({
      capabilities = capabilities,
    })

    -- Setup gopls (Go)
    lspconfig.gopls.setup({
      capabilities = capabilities,
    })
  end,
},

  {
    "hrsh7th/nvim-cmp",
    version = false,
    event = "InsertEnter",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "hrsh7th/cmp-cmdline",         -- Optional
      "hrsh7th/cmp-vsnip",
      "rafamadriz/friendly-snippets"
    },
    opts = function()
      return require("configs.cmp")  -- <-- load config from separate file
    end,
  },
  {
  "L3MON4D3/LuaSnip",
  dependencies = { "rafamadriz/friendly-snippets" },
  config = function()
    require("luasnip.loaders.from_vscode").lazy_load()
  end,
},

{
  "saadparwaiz1/cmp_luasnip",
  dependencies = { "L3MON4D3/LuaSnip" },
},

  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2", -- latest version (requires >= Neovim 0.8)
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      local harpoon = require("harpoon")
      harpoon:setup()
    end,
  },

  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    config = function()
      local telescope = require("telescope")

      telescope.setup {
        defaults = {
          mappings = {
            i = {
              ["<C-j>"] = "move_selection_next",
              ["<C-k>"] = "move_selection_previous",
            },
          },
        },
      }
    end,
  },

  {
    "RRethy/vim-illuminate",
          lazy = false,
    config = function()
      -- Default config is usually good enough
      require("illuminate").configure({
        delay = 200,
        large_file_cutoff = 2000,
        filetypes_denylist = {
          "NvimTree",
          "neo-tree",
          "alpha",
          "dashboard",
          "lazy",
          "TelescopePrompt",
        },
      })
    end,
  },
{
  "gbprod/yanky.nvim",
  lazy = false,
  config = function()
    require("yanky").setup({
      highlight = {
        on_put = true,
        on_yank = true,
        timer = 200,
      },
    })
  end,
}
}

