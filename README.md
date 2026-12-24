# NixOS Configuration

A flake-based NixOS configuration for my machine (`ishrak-nixos`): AMD GPU (RX 9060 XT), Hyprland on Wayland, a Neovim/zsh dev setup, and local LLM tooling. It exists so I can rebuild an exact copy of my OS from this repo if things go wrong.

## What's installed

| Group | Contents |
|---|---|
| `modules/core` | systemd-boot with the latest kernel, NetworkManager, locale, swap, nix/flake settings |
| `modules/hardware` | AMD GPU (ROCm/Mesa), PipeWire audio, libinput, Windows NTFS SSD mounted at `/mnt/windows` (udisks2/gvfs) |
| `modules/desktop` | Hyprland (+ XWayland), Noctalia shell and greeter, Luciole file manager, keybinds, keyring; helpers: Alacritty, brightnessctl, playerctl, pavucontrol, nm-applet, wl-clipboard |
| `modules/services` | OpenSSH (no root login), rootless Docker |
| `modules/programs` | Configured tools: Neovim (LazyVim, with LSPs/formatters for Nix, Lua, Go, C/C++, TS/JS, Python, Dart/Flutter, Markdown), zsh (Starship, Zinit plugins, fzf-tab), fzf/fd/bat/eza/zoxide, git (SSH-signed commits), SSH agent, mise (dev tool manager, with nix-ld), Alacritty and Herdr configs, JetBrainsMono Nerd Font |
| `modules/packages/cli` | curl, wget, unzip, ripgrep, tmux |
| `modules/packages/dev` | git, gh, gcc, gnumake, claude-code |
| `modules/packages/llm` | llama.cpp built for ROCm (gfx1200 only), pi (official TypeScript agent, pinned prebuilt binary; extensions listed in `config/pi/settings.json`) |
| `modules/packages/apps` | Google Chrome, Bitwarden (desktop + CLI), Herdr, qBittorrent, mpv |
| `config/` | Dotfiles (nvim, alacritty) symlinked into `~/.config` on each rebuild |
| `users/` | User account |

## Layout

```
flake.nix                  # inputs + nixosConfigurations (one entry per host)
hosts/
  ishrak-nixos/default.nix # host-specific: hardware, hostname, stateVersion
modules/                   # shared NixOS modules, one concern per file
  default.nix              # imports every category below
  core/                    # nix settings, boot, networking, locale, swap
  hardware/                # audio (pipewire), input (libinput)
  services/                # openssh, ...
  desktop/                 # hyprland, noctalia shell + greeter
  programs/                # programs.* configs (git, ...)
  packages/                # environment.systemPackages grouped: cli, dev, apps
users/
  ishrak.nix               # user account
```

### Extending

- **New setting/program**: create a file in the matching `modules/<category>/` and add it to that folder's `default.nix` imports.
- **New category**: create `modules/<category>/default.nix` and add `./<category>` to `modules/default.nix`.
- **New machine**: add `hosts/<name>/default.nix` and a matching `nixosConfigurations.<name>` entry in `flake.nix`.
- New files must be `git add`ed before rebuilding — flakes ignore untracked files.

### Rebuild

`hardware-configuration.nix` is read from `/etc/nixos` (not committed), so `--impure` is required:

```
sudo nixos-rebuild switch --flake .#ishrak-nixos --impure
```
