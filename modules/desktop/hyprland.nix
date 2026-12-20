{ pkgs, ... }: {
	programs.hyprland = {
		enable = true;
		xwayland.enable = true;
	};

	# Wayland desktop helpers
	environment.systemPackages = with pkgs; [
		alacritty
		wl-clipboard
		brightnessctl
		playerctl
		pavucontrol
		networkmanagerapplet
		xdg-utils
	];
}
