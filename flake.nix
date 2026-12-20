{
	description = "NixOS 26.11 configuration with Hyprland, Noctalia, and Noctalia-greeter";

	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
		noctalia.url = "github:noctalia-dev/noctalia";
		luciole = {
			url = "github:noctalia-dev/luciole/v1.2.0";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		noctalia-greeter = {
			url = "github:noctalia-dev/noctalia-greeter";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = { self, nixpkgs, ...}@inputs: {
		nixosConfigurations."ishrak-nixos" = nixpkgs.lib.nixosSystem {
			system = "x86_64-linux";
			specialArgs = { inherit inputs; };
			modules = [ ./hosts/ishrak-nixos ];
		};
	};
}
