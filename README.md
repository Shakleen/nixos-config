# Nix OS Configuration

This repository contains my NixOS configuration. It's main purpose to have a reproducable OS. In case things go wrong, I can use the contents of this repo to spin up and exact copy of my OS, just the way I like it.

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
