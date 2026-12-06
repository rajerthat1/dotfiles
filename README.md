# dotfiles

GNU Stow-managed dotfiles. Each top-level directory is a package whose tree is
mirrored into `$HOME`:

```sh
cd ~/.dotfiles
stow -t ~ fish ghostty home keyd nvim vicinae yazi zed gnome
```

## GNOME

GNOME settings are captured as dconf text dumps:

- `gnome/.config/dconf/gnome.ini` — everything under `/org/gnome/` (shell,
  desktop, mutter, settings-daemon, apps and extension settings)
- `gnome/.config/dconf/gtk.ini` — `/org/gtk/` (GTK file chooser behaviour etc.)

Back them up again with:

```sh
dconf dump /org/gnome/ > ~/.dotfiles/gnome/.config/dconf/gnome.ini
dconf dump /org/gtk/   > ~/.dotfiles/gnome/.config/dconf/gtk.ini
```

Restore them with:

```sh
dconf load /org/gnome/ < ~/.dotfiles/gnome/.config/dconf/gnome.ini
dconf load /org/gtk/   < ~/.dotfiles/gnome/.config/dconf/gtk.ini
```

dconf keys for schemas that are not installed (for example settings for a
disabled or removed extension) are still stored and will take effect if that
extension is installed later.

Other GNOME-related files in the package:

- `gnome/.config/gtk-3.0/settings.ini`, `gnome/.config/gtk-3.0/bookmarks`
- `gnome/.config/gtk-4.0/settings.ini`
- `gnome/.config/user-dirs.dirs`, `gnome/.config/user-dirs.locale`
- `gnome/.config/monitors.xml` — display layout. This is hardware-specific;
  delete it on the new machine if the monitor setup is different.
- `gnome/.config/autostart/random-wallpaper.desktop` and
  `home/.local/bin/random-wallpaper.sh` — randomises the wallpaper at login.

User extensions live in `gnome/.local/share/gnome-shell/extensions/` and are
symlinked into place by Stow:

- `appindicatorsupport@rgcjonas.gmail.com`
- `ding@rastersoft.com`
- `disable-screenshot-notification@local`
- `display-brightness-ddcutil@themightydeity.github.com`
- `just-perfection-desktop@just-perfection`
- `space-bar@luchrioh`

`org.gnome.shell enabled-extensions` in the dconf dump records which ones are
enabled. Extensions shipped by the distro itself (e.g. Ubuntu's
`ubuntu-dock`/`ubuntu-appindicators`, Fedora's `apps-menu`) are not stored here;
install the equivalents and re-enable them on the new system.

`display-brightness-ddcutil` needs `ddcutil` installed.

### Not stored here

- **Fonts** (`~/.local/share/fonts/`, ~240 MB). The configured UI depends on
  `Space Grotesk` and `Space Mono`, which are not distro packages. Copy the
  directory across and run `fc-cache -f`, or re-download the fonts.
- **Wallpapers** (`~/Pictures/Wallpapers/`, ~110 MB), used by the random
  wallpaper autostart script. Copy them across to keep the same picks.
- **Privileged/system settings** under `/etc` (GDM/login screen, system dconf
  databases) are not user dotfiles.

Absolute paths in the dumps assume username/home `/home/raj`. If the new
account differs, rewrite them before loading, e.g.:

```sh
sed -i "s#/home/raj#$HOME#g" gnome/.config/dconf/*.ini gnome/.config/gtk-3.0/bookmarks
```
