{ ... }: {
	programs.git = {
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
}
