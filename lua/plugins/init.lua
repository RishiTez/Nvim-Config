return {
  {
    "stevearc/conform.nvim",
    event = 'BufWritePre', 
    opts = require "configs.conform",
  },
  {
  	"nvim-treesitter/nvim-treesitter",
  	opts = {
  		ensure_installed = {"markdown", "markdown_inline", "vim", "lua", "vimdoc", "html", "css" },
      highlight = { enable = true },
  	},
  },
  -- LSP management
  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        "lua-language-server",
        "pyright",
        "tsserver",
        "gopls",
        "jdtls",
        "html",
        "cssls",
      },
    },
  },

  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = {
      "williamboman/mason.nvim",
    },
    config = function()
      require("mason-lspconfig").setup()
    end,
  },

  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
    },
    config = function()
      require("configs.lspconfig")
    end,
  },

  -- Autocompletion
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "saadparwaiz1/cmp_luasnip",
      "L3MON4D3/LuaSnip",
      "rafamadriz/friendly-snippets",
    },
    config = function()
      local cmp = require("cmp")
      local cmp_mapping = cmp.mapping.preset.insert({
        ["<CR>"] = cmp.mapping.confirm({ select = true }),
      })
      cmp.setup({
        sources = cmp.config.sources({
          { name = "nvim_lsp" },
          { name = "path" },
          { name = "buffer" },
        }),
        mapping = cmp_mapping,
      })
      cmp.setup.filetype("TelescopePrompt", { enabled = false })
    end,
  },
  {
    "ThePrimeagen/refactoring.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = true,
  },
  {
    "folke/noice.nvim",
    dependencies = { "MunifTanjim/nui.nvim" },
  },
  {
    "nvim-telescope/telescope.nvim",
    config = function(_, opts)
      local telescope = require("telescope")
      local actions = require("telescope.actions")
      local cr_map = {
        i = {
          ["<CR>"] = actions.select_default,
          ["<NL>"] = actions.select_default,
        },
        n = {
          ["<CR>"] = actions.select_default,
          ["<NL>"] = actions.select_default,
        },
      }
      opts.defaults = opts.defaults or {}
      opts.defaults.mappings = vim.tbl_deep_extend("force", opts.defaults.mappings or {}, cr_map)
      -- also set per-picker in case defaults don't propagate to live_grep
      opts.pickers = vim.tbl_deep_extend("force", opts.pickers or {}, {
        live_grep = { mappings = cr_map },
        current_buffer_fuzzy_find = { mappings = cr_map },
      })
      telescope.setup(opts)
    end,
  },
}

