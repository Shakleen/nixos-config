# GUI applications
{ pkgs, lib, ... }: {
	environment.systemPackages = with pkgs; [
		google-chrome
		bitwarden-desktop
		bitwarden-cli
		herdr-desktop
		qbittorrent
		obsidian
		mpv
	];

	# Flutter web looks for Chrome here
	environment.variables.CHROME_EXECUTABLE = lib.getExe pkgs.google-chrome;
}
