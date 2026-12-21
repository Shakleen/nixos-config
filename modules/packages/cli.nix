# Command-line utilities
{ pkgs, ... }: {
	environment.systemPackages = with pkgs; [
		curl
		wget
		unzip
		ripgrep
		tmux
	];
}
