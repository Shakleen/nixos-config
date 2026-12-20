{ ... }: {
	programs.git = {
		enable = true;
		config = {
			user = {
				name = "Shakleen Ishfar";
				email = "shakleenishfar@gmail.com";
			};
			gpg.format = "ssh";
			user.signingkey = "~/.ssh/id_ecdsa.pub";
			commit.gpgsign = true;
			tag.gpgsign = true;
			core.editor = "nvim";
			init.defaultBranch = "main";
		};
	};
}
