# Auto-mount removable drives (USB sticks, SD cards) when plugged in.
# udisks2 does the mounting; udiskie is the daemon that triggers it.
# Drives appear under /run/media/<user>/<label>.
{ pkgs, ... }: {
	services.udisks2.enable = true;
	services.gvfs.enable = true;

	boot.supportedFilesystems = [ "exfat" "ntfs" "vfat" ];

	environment.systemPackages = [ pkgs.udiskie ];

	# Runs in the user manager (not tied to graphical-session.target, which
	# isn't started without uwsm). No tray, so it needs no display.
	systemd.user.services.udiskie = {
		description = "Automount removable drives";
		wantedBy = [ "default.target" ];
		serviceConfig = {
			ExecStart = "${pkgs.udiskie}/bin/udiskie --automount --notify --no-tray --no-file-manager";
			Restart = "on-failure";
		};
	};
}
