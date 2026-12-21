# Herdr config. Lives in ./config/herdr and is linked into ~/.config/herdr
# on every rebuild (edit it, then rebuild). The app itself is in packages/apps.nix.
{ config, ... }:
let
	user = "ishrak";
	home = config.users.users.${user}.home;
	group = config.users.users.${user}.group;
in {
	systemd.tmpfiles.rules = [
		"d ${home}/.config 0755 ${user} ${group} -"
		"d ${home}/.config/herdr 0755 ${user} ${group} -"
		"L+ ${home}/.config/herdr/config.toml - - - - ${../../config/herdr/config.toml}"
	];
}
