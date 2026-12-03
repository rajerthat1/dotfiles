# dotfiles

GNU Stow-managed dotfiles. Each top-level directory is a package whose tree is
mirrored into `$HOME`:

```sh
cd ~/.dotfiles
stow -t ~ fish ghostty home keyd nvim vicinae yazi zed gnome
```

## GNOME

`gnome/.config/dconf/gnome.ini` is a text dump of the `/org/gnome/` dconf tree
(shell, desktop, mutter, apps and extension settings).

Back up the current settings again with:

```sh
dconf dump /org/gnome/ > ~/.dotfiles/gnome/.config/dconf/gnome.ini
```

Restore them with:

```sh
dconf load /org/gnome/ < ~/.dotfiles/gnome/.config/dconf/gnome.ini
```

User extensions live in `gnome/.local/share/gnome-shell/extensions/` and are
symlinked into place by Stow:

- `disable-screenshot-notification@local`
- `display-brightness-ddcutil@themightydeity.github.com`
- `just-perfection-desktop@just-perfection`
- `space-bar@luchrioh`

System extensions (`ding@rastersoft.com`, `ubuntu-appindicators@ubuntu.com`,
`ubuntu-dock@ubuntu.com`, `tiling-assistant@ubuntu.com`,
`snapd-prompting@canonical.com`, `snapd-search-provider@canonical.com`,
`web-search-provider@ubuntu.com`) come from Ubuntu packages and are not stored
here. `org.gnome.shell enabled-extensions` in the dconf dump records which ones
are enabled.
