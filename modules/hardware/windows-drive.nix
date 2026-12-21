# Windows SSD (nvme0n1p2, NTFS) mounted for file exchange. Windows itself is untouched.
# Mounted at boot; nofail keeps boot working if the drive is missing.
{ ... }: {
	boot.supportedFilesystems = [ "ntfs" ];

	# Lets the file manager (luciole) discover drives and list the mount.
	services.udisks2.enable = true;
	services.gvfs.enable = true;

	fileSystems."/mnt/windows" = {
		device = "/dev/disk/by-uuid/F41A0A601A0A206A";
		fsType = "ntfs3";
		options = [
			"uid=1000" "gid=100" "umask=022"
			"windows_names"
			"nofail"
			"x-gvfs-show"
			"x-gvfs-name=Windows"
			"x-systemd.device-timeout=5"
		];
	};
}
