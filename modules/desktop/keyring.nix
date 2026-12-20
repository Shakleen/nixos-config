# GNOME Keyring: Secret Service provider (used by gh, etc.), unlocked at login.
{ pkgs, ... }: {
	services.gnome.gnome-keyring.enable = true;
	# Keep the existing OpenSSH agent (programs.ssh.startAgent); gcr would conflict.
	services.gnome.gcr-ssh-agent.enable = false;

	# Auto-unlock the keyring with the login password (greetd = Noctalia greeter).
	security.pam.services.greetd.enableGnomeKeyring = true;
	security.pam.services.login.enableGnomeKeyring = true;

	# Seahorse GUI for managing keyring entries.
	programs.seahorse.enable = true;

	# libsecret is what gh uses to talk to the Secret Service.
	environment.systemPackages = [ pkgs.libsecret ];
}
