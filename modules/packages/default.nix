# System packages, grouped by purpose. Add a new file per group.
{ ... }: {
	imports = [
		./cli.nix
		./dev.nix
		./llm.nix
		./apps.nix
		./android.nix
	];
}
