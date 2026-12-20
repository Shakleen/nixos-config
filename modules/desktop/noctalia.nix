# Noctalia shell + Noctalia greeter (both from flake inputs).
{ pkgs, inputs, ... }: {
	imports = [
		inputs.noctalia-greeter.nixosModules.default
		inputs.luciole.nixosModules.default
	];

	programs.luciole.enable = true;

	services.displayManager.noctalia-greeter.enable = true;

	environment.systemPackages = [
		inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
	];
}
