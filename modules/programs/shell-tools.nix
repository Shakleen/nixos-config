# Modern CLI tooling wired into zsh: fzf (+ fzf-git), fd, bat, eza, zoxide.
# Everything is configured here; no dotfiles needed on a fresh machine.
{ pkgs, ... }:
let
	bat = "${pkgs.bat}/bin/bat";
	eza = "${pkgs.eza}/bin/eza";
	fd = "${pkgs.fd}/bin/fd";

	# Preview: syntax-highlighted file via bat, directory tree via eza.
	previewCmd = ''if [ -d {} ]; then ${eza} --tree --level=2 --color=always --icons=auto {}; else ${bat} --style=numbers --color=always --line-range=:300 {}; fi'';
in {
	# Ctrl-T (files), Ctrl-R (history), Alt-C (cd). Completion (**) is left to
	# fzf-tab, which owns <Tab>.
	programs.fzf = {
		keybindings = true;
		fuzzyCompletion = false;
	};

	programs.zoxide.enable = true; # provides `z` and `zi`

	programs.bat = {
		enable = true;
		settings = {
			theme = "TwoDark";
			style = "numbers,changes";
		};
		extraPackages = with pkgs.bat-extras; [ batman batdiff batgrep ];
	};

	# fd and eza need the pkgs. prefix: the let bindings above shadow them inside `with`
	environment.systemPackages = with pkgs; [ fzf-git-sh pkgs.fd pkgs.eza btop fastfetch ];

	environment.variables = {
		FZF_DEFAULT_COMMAND = "${fd} --type f --hidden --follow --exclude .git";
		FZF_CTRL_T_COMMAND = "${fd} --hidden --follow --exclude .git";
		FZF_ALT_C_COMMAND = "${fd} --type d --hidden --follow --exclude .git";
		FZF_DEFAULT_OPTS = "--height=60% --layout=reverse --border --info=inline";
		FZF_CTRL_T_OPTS = "--preview '${previewCmd}' --preview-window=right:60%";
		FZF_ALT_C_OPTS = "--preview '${eza} --tree --level=2 --color=always {}'";

		# Man pages rendered through bat.
		MANPAGER = "sh -c 'col -bx | ${bat} -l man -p'";
		MANROFFOPT = "-c";
	};

	programs.zsh = {
		shellAliases = {
			ls = "${eza} --group-directories-first --icons=auto";
			ll = "${eza} -lah --group-directories-first --icons=auto --git";
			la = "${eza} -a --group-directories-first --icons=auto";
			lt = "${eza} --tree --level=2 --icons=auto";
			cat = "${bat} --paging=never";
		};

		interactiveShellInit = ''
			# fzf-git: Ctrl-G Ctrl-{F,B,T,R,H,S,L,W,E} for files/branches/tags/remotes/hashes/stashes/...
			source ${pkgs.fzf-git-sh}/share/fzf-git-sh/fzf-git.sh

			# fzf-tab previews for files and directories
			zstyle ':fzf-tab:complete:*:*' fzf-preview 'if [ -d $realpath ]; then ${eza} -1 --color=always $realpath; else ${bat} --color=always --style=numbers --line-range=:200 $realpath 2>/dev/null; fi'
		'';
	};
}
