# Development toolchain
{ pkgs, ... }: {
	environment.systemPackages = with pkgs; [
		git
		gh
		gcc
		gnumake
		claude-code
	];
}
