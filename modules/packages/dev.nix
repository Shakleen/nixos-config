# Development toolchain
{ pkgs, ... }: {
	environment.systemPackages = with pkgs; [
		git
		gcc
		gnumake
		claude-code
	];
}
