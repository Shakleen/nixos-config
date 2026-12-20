{ ... }: {
	imports = [
		./nix.nix
		./boot.nix
		./networking.nix
		./locale.nix
		./swap.nix
	];
}
