# Neovim with LazyVim. The config lives in ./config/nvim in this repo and is
# linked into ~/.config/nvim on every rebuild (edit it, then rebuild).
{ config, pkgs, ... }:
let
	user = "ishrak";
	home = config.users.users.${user}.home;
	group = config.users.users.${user}.group;
	nvimConfig = ../../config/nvim;
in {
	programs.neovim = {
		enable = true;
		defaultEditor = true;
		viAlias = true;
		vimAlias = true;
	};

	# Tools LazyVim expects; Mason is disabled because it can't run on NixOS.
	environment.systemPackages = with pkgs; [
		git
		gcc
		gnumake
		tree-sitter
		nodejs
		fd
		ripgrep
		lazygit
		fzf
		wl-clipboard
		# LSPs / formatters
		lua-language-server
		stylua
		nil
		nixfmt
		shfmt
		bash-language-server
		# Go
		go
		gopls
		delve
		gofumpt
		gotools
		gomodifytags
		impl
		golangci-lint
		# C / C++
		clang-tools
		gdb
		vscode-extensions.vadimcn.vscode-lldb.adapter # provides `codelldb`
		cmake
		# JavaScript / TypeScript / JSON / Markdown
		vtsls
		vscode-langservers-extracted # eslint, json, html, css servers
		prettierd
		prettier
		marksman
		markdownlint-cli2
		markdown-toc
		# Dart / Flutter
		dart
		flutter
		# Python
		python3
		uv
		pyright
		ruff
		# LazyVim's Python extra expects `debugpy-adapter` on PATH
		(writeShellScriptBin "debugpy-adapter" ''exec ${python3.withPackages (ps: [ ps.debugpy ])}/bin/python -m debugpy.adapter "$@"'')
		# LazyVim's TypeScript extra expects this name for the JS debug adapter
		(writeShellScriptBin "js-debug-adapter" ''exec ${vscode-js-debug}/bin/js-debug "$@"'')
	];

	# The config is read from the Nix store, so nothing depends on where this
	# repo is cloned. ~/.config/nvim stays a real directory so LazyVim can write
	# lazy-lock.json and lazyvim.json; only init.lua and lua/ are linked.
	systemd.tmpfiles.rules = [
		"d ${home}/.config 0755 ${user} ${group} -"
		"d ${home}/.config/nvim 0755 ${user} ${group} -"
		"L+ ${home}/.config/nvim/init.lua - - - - ${nvimConfig}/init.lua"
		"L+ ${home}/.config/nvim/lua - - - - ${nvimConfig}/lua"
	];
}
