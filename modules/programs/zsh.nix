# Zsh + Starship prompt + Zinit-managed plugins.
# Plugins are fetched by Zinit on first shell start into ~/.local/share/zinit
# and pinned to release tags below.
{ pkgs, ... }: {
	programs.zsh = {
		enable = true;
		# Completion is initialised manually below, after zsh-completions
		# has extended fpath and before fzf-tab is loaded.
		enableCompletion = false;
		# Replaced by the Zinit-managed plugins.
		autosuggestions.enable = false;
		syntaxHighlighting.enable = false;

		interactiveShellInit = ''
			ZINIT_HOME="$HOME/.local/share/zinit"
			typeset -A ZINIT
			ZINIT[HOME_DIR]="$ZINIT_HOME"
			ZINIT[BIN_DIR]="$ZINIT_HOME/bin"
			ZINIT[ZCOMPDUMP_PATH]="$HOME/.cache/zcompdump"
			source ${pkgs.zinit}/share/zinit/zinit.zsh

			# Completion definitions (must precede compinit)
			zinit ice wait lucid blockf ver"0.36.0"
			zinit light zsh-users/zsh-completions

			autoload -Uz compinit && compinit -d "$HOME/.cache/zcompdump"
			zstyle ':completion:*' menu no
			zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
			zstyle ':fzf-tab:complete:cd:*' fzf-preview '${pkgs.eza}/bin/eza -1 --color=always $realpath'

			# fzf-tab must load after compinit and before wrapping plugins
			zinit light-mode ver"v1.3.0" for Aloxaf/fzf-tab
			zinit light-mode ver"v0.7.1" for zsh-users/zsh-autosuggestions
			# Syntax highlighting must be loaded last
			zinit light-mode ver"0.8.0" for zsh-users/zsh-syntax-highlighting

			HISTFILE="$HOME/.zsh_history"
			HISTSIZE=50000
			SAVEHIST=50000
			setopt SHARE_HISTORY HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE
		'';
	};

	programs.starship = {
		enable = true;
		settings = {
			add_newline = false;
			format = "$username$hostname$directory$git_branch$git_status$nix_shell$cmd_duration$line_break$character";

			username = {
				show_always = true;
				format = "[$user]($style)";
				style_user = "bold green";
				style_root = "bold red";
			};
			hostname = {
				ssh_only = false;
				format = "[@$hostname]($style) ";
				style = "bold yellow";
			};
			directory = {
				truncation_length = 3;
				style = "bold cyan";
			};
			git_branch = {
				format = "on [ $branch]($style) ";
				style = "bold purple";
			};
			git_status.style = "bold red";
			nix_shell.format = "via [$symbol$state]($style) ";
			cmd_duration.min_time = 2000;
		};
	};

	# Create an empty ~/.zshrc if missing so zsh skips its first-run wizard.
	# Existing files are left untouched.
	systemd.tmpfiles.rules = [
		"f /home/ishrak/.zshrc 0644 ishrak users - -"
	];
}
