-- Language support. Extras are enabled in lua/config/lazy.lua; the tools they
-- need (LSPs, formatters, linters, debug adapters) are installed by Nix in
-- modules/programs/neovim.nix, since Mason is disabled on NixOS.
return {
  -- Dart / Flutter (no LazyVim extra exists): LSP, hot reload, DAP, devices
  {
    "nvim-flutter/flutter-tools.nvim",
    ft = "dart",
    dependencies = { "nvim-lua/plenary.nvim", "stevearc/dressing.nvim" },
    opts = {
      lsp = {
        settings = { showTodos = true, completeFunctionCalls = true },
      },
      debugger = { enabled = true, run_via_dap = true },
    },
  },

  -- Syntax highlighting parsers (compiled locally with gcc)
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        "dart", "python", "ninja", "rst", "go", "gomod", "gosum", "gowork", "c", "cpp", "cmake", "make",
        "javascript", "typescript", "tsx", "jsdoc", "json", "jsonc",
        "markdown", "markdown_inline", "html", "css", "yaml", "toml",
      })
    end,
  },

  -- Dart formatting comes from the Dart analysis server (dart format)
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      opts.formatters_by_ft.dart = { "dart_format" }
    end,
  },
}
