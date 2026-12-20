{ pkgs, lib, ... }:
let
	keepGenerations = 10;
	keepDays = 7;

	# Delete system generations that are older than `keepDays` days,
	# but always keep the newest `keepGenerations` (and the current one).
	pruneGenerations = pkgs.writeShellScript "prune-generations" ''
		set -eu
		profile=/nix/var/nix/profiles/system
		cutoff=$(${pkgs.coreutils}/bin/date -d "${toString keepDays} days ago" +%s)

		old=$(${pkgs.nix}/bin/nix-env -p "$profile" --list-generations \
			| ${pkgs.coreutils}/bin/head -n -${toString keepGenerations} \
			| while read -r gen day time _; do
				ts=$(${pkgs.coreutils}/bin/date -d "$day $time" +%s)
				if [ "$ts" -lt "$cutoff" ]; then echo "$gen"; fi
			done)

		if [ -n "$old" ]; then
			${pkgs.nix}/bin/nix-env -p "$profile" --delete-generations $old
		fi
	'';
in {
	nix.settings = {
		experimental-features = [ "nix-command" "flakes" ];
		auto-optimise-store = true;
	};
	nixpkgs.config.allowUnfree = true;

	# Weekly: prune old generations, then collect unreferenced store paths.
	nix.gc = {
		automatic = true;
		dates = "weekly";
		persistent = true;
	};
	systemd.services.nix-gc.serviceConfig.ExecStartPre = "${pruneGenerations}";

	# Cap boot menu entries to match.
	boot.loader.systemd-boot.configurationLimit = keepGenerations;
}
