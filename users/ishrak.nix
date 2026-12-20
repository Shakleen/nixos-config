{ pkgs, ... }: {
	users.users.ishrak = {
		isNormalUser = true;
		shell = pkgs.zsh;
		description = "Shakleen Ishfar";
		extraGroups = [ "wheel" "networkmanager" "audio" "video" ];
		packages = with pkgs; [
			# User specific programs
		];
	};
}
