{ ... }: {
	programs.ssh = {
		startAgent = true;
		extraConfig = ''
			Host *
				IdentityFile ~/.ssh/id_ecdsa
				IdentitiesOnly yes
				AddKeysToAgent yes
		'';
	};
}
