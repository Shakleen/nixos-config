# mise: per-project dev tool/runtime manager (node, python, go, ...).
# Tools are downloaded to ~/.local/share/mise; nix-ld lets those prebuilt
# (non-Nix) binaries run on NixOS.
{ pkgs, ... }: {
	environment.systemPackages = [ pkgs.mise ];

	programs.nix-ld.enable = true;

	programs.zsh.interactiveShellInit = ''
		eval "$(${pkgs.mise}/bin/mise activate zsh)"
	'';
}
