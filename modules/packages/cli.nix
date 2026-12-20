# Command-line utilities
{ pkgs, ... }: {
	environment.systemPackages = with pkgs; [
		neovim
		curl
		wget
		unzip
		ripgrep
		fd
		fzf
		bat
		eza
		tmux
	];
}
