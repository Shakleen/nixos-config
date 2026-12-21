-- NixOS: Mason's prebuilt binaries don't run here, so LSPs/formatters come
-- from Nix (modules/programs/neovim.nix) and Mason is disabled.
return {
  { "mason-org/mason.nvim", enabled = false },
  { "mason-org/mason-lspconfig.nvim", enabled = false },
  { "jay-babu/mason-nvim-dap.nvim", enabled = false },
  -- Treesitter parsers compile locally with gcc (provided by Nix).
}
