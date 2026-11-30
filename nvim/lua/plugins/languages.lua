return {
  -- Herramientas que no vienen en los extras de LazyVim
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "ada-language-server",
        "clang-format",
      },
    },
  },

  -- Parsers de Treesitter para Ada y CSS
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, { "ada", "css", "scss", "java" })
    end,
  },

  -- LSP para HTML/CSS/Emmet y Ada
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        html = {},
        cssls = {},
        emmet_language_server = {},
        -- Mason instala el paquete "ada-language-server";
        -- el nombre del servidor en nvim-lspconfig es "ada_ls".
        ada_ls = { mason = false },
      },
    },
  },

  -- Formateadores por lenguaje
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        c = { "clang_format" },
        cpp = { "clang_format" },
        python = { "ruff_organize_imports", "ruff_format" },
      },
    },
  },
}
