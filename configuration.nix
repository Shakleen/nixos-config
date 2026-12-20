# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, inputs, ... }: {

	imports = [ 
		inputs.noctalia-greeter.nixosModules.default
		# Include the results of the hardware scan.
		/etc/nixos/hardware-configuration.nix
	];

	nix.settings.experimental-features = [ "nix-command" "flakes" ];
	nixpkgs.config.allowUnfree = true;

	boot = {
		loader = {
			systemd-boot.enable = true;
			efi.canTouchEfiVariables = true;
		};
		kernelPackages = pkgs.linuxPackages_latest;
	};

	networking = {
		hostName = "ishrak-nixos";
		networkmanager.enable = true;
		# Configure network proxy if necessary
		# proxy.default = "http://user:password@proxy:port/";
		# proxy.noProxy = "127.0.0.1,localhost,internal.domain";
	};

	time.timeZone = "Asia/Dhaka";
	i18n.defaultLocale = "en_US.UTF-8";

	security.rtkit.enable = true;

	services = {
		pipewire = {
			enable = true;
			pulse.enable = true;
			alsa.enable = true;
			alsa.support32Bit = true;
			wireplumber.enable = true;
		};

		libinput = {
			enable = true;
			touchpad = {
				tapping = true;
				naturalScrolling = true;
				disableWhileTyping = true;
			};
		};

		openssh = {
			enable = true;
			settings = {
				PermitRootLogin = "no";
				PasswordAuthentication = true;
			};
		};

		displayManager.noctalia-greeter.enable = true;
	};

	# Swap devices
	swapDevices = [
		{
			device = "/var/lib/swapfile";
			size = 16 * 1024; # 16 GB
		}
	];

	# Define a user account
	users.users.ishrak = {
		isNormalUser = true;
		description = "Shakleen Ishfar";
		extraGroups = [ "wheel" "networkmanager" "audio" "video" ];
		packages = with pkgs; [
			# User specific programs
		];
	};

	# List packages installed in system profile.
	environment.systemPackages = with pkgs; [
		neovim
		git
		curl
		wget
		gcc
		gnumake
		unzip
		ripgrep
		fd
		fzf
		bat
		eza
		tmux
		bitwarden-desktop
		bitwarden-cli
		google-chrome
		alacritty
		wl-clipboard
		brightnessctl
		playerctl
		pavucontrol
		networkmanagerapplet
		xdg-utils
		claude-code

		inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
	];

	# Configure Programs
	programs = {
		hyprland = {
			enable = true;
			xwayland.enable = true;
		};

		git = {
			enable = true;
			config = {
				user = {
					name = "Shakleen Ishfar";
					email = "shakleenishfar@gmail.com";
				};
				core.editor = "nvim";
				init.defaultBranch = "main";
			};
		};

	};

	system.stateVersion = "26.11";

}

