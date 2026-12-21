# Development toolchain
{ pkgs, ... }: {
	environment.systemPackages = with pkgs; [
		git
		gh
		gcc
		gnumake
		just
		claude-code
	];
}
