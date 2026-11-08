# Personal dotfiles

Dotfiles for Omarchy Linux (Arch-based) with Hyprland, Neovim & tmux configuration.

## Setup

Run the interactive installer from this directory:

```bash
./setup.sh
```

You can also pass the selection directly as an argument (no prompt):

```bash
./setup.sh all
./setup.sh 1,3
./setup.sh 1 2 4
```

Choose `all` or one or more numbers, separated by commas or spaces (e.g. `1,2,3` or `1 2 3`):

1. `bash` — symlinks `bash/.bashrc` to `~/.bashrc`
2. `hypr` — symlinks `hypr` to `${XDG_CONFIG_HOME:-$HOME/.config}/hypr`
3. `nvim` — symlinks `nvim` to `${XDG_CONFIG_HOME:-$HOME/.config}/nvim`
4. `tmux` — symlinks `tmux` to `${XDG_CONFIG_HOME:-$HOME/.config}/tmux`

Existing files that aren't already the intended symlink are backed up with a unique timestamp (including nanoseconds) before being replaced, so nothing is silently overwritten. A destination that is already the correct symlink is skipped.

Restart your shell (or reload Hyprland, Neovim, tmux) after installing to pick up the changes.
