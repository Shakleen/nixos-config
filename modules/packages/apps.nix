# GUI applications
{ pkgs, ... }: {
	environment.systemPackages = with pkgs; [
		google-chrome
		bitwarden-desktop
		bitwarden-cli
		herdr-desktop
		qbittorrent
		obsidian
		mpv
	];
}
