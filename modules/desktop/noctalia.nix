# Noctalia shell + Noctalia greeter (both from flake inputs).
{ pkgs, inputs, ... }: {
	imports = [
		inputs.noctalia-greeter.nixosModules.default
	];

	services.displayManager.noctalia-greeter.enable = true;

	environment.systemPackages = [
		inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
	];
}
