{ ... }: {
	imports = [
		./audio.nix
		./input.nix
		./amd-gpu.nix
		./windows-drive.nix
		./usb-automount.nix
	];
}
