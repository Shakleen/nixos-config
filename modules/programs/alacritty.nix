# Alacritty config + JetBrainsMono Nerd Font. Config lives in ./config/alacritty and is
# linked into ~/.config/alacritty on every rebuild (edit it, then rebuild).
# The alacritty package itself is in desktop/hyprland.nix.
{ config, pkgs, ... }:
let
	user = "ishrak";
	home = config.users.users.${user}.home;
	group = config.users.users.${user}.group;
in {
	fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];

	systemd.tmpfiles.rules = [
		"d ${home}/.config 0755 ${user} ${group} -"
		"d ${home}/.config/alacritty 0755 ${user} ${group} -"
		"L+ ${home}/.config/alacritty/alacritty.toml - - - - ${../../config/alacritty/alacritty.toml}"
	];
}
