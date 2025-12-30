# ❄️ Dotfiles: Managed by Nix & Home Manager

This repository contains my personal development environment, managed
declaratively using the [Nix package manager](https://nixos.org/) and [Home
Manager](https://github.com/nix-community/home-manager).

## 🚀 Quick Start (New Machine)

To replicate this environment on a fresh Linux installation, run the following
one-liner.

> **Warning**: Ensure `git` and `curl` are installed via your system package
> manager (apt, dnf, pacman, etc.) before running.

```bash
mkdir -p ~/.config/home-manager && \
git clone https://github.com/derkling/derkxos.git ~/.config/home-manager && \
cd ~/.config/home-manager && \
bash bootstrap.sh && \
home-manager switch
```

## 📂 Structure

The configuration is modularized to keep the logic clean and easy to maintain:

* **`home.nix`**: The entry point. Handles identity, global state, and imports.
* **`bootstrap.sh`**: Automated script to install Nix, set up channels, and
  install Home Manager.
* **`modules/`**:
* `nvim.nix`: Full Neovim setup including LSPs (Lua, Nix), Treesitter, and
  Telescope.

## 🛠️ Daily Workflow

### Applying Changes

After editing any file in `modules/` or `home.nix`, apply the changes with:

```bash
home-manager switch
```

### Adding New Packages

Search for package names on
[search.nixos.org](https://search.nixos.org/packages), then add them to the
`home.packages` list in `home.nix` or the `extraPackages` section of a specific
module.

### Rollbacks

If a change breaks your environment, you can instantly roll back:

```bash
home-manager generations  # Find the ID of a working state
home-manager switch --switch-to-generation <ID>
```

## 🔧 Maintenance

To update all packages and Home Manager itself to the latest versions on the
current channel:

```bash
nix-channel --update
home-manager switch
```

