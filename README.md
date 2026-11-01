# dotfiles

Hyprland (Lua config) + [Noctalia](https://github.com/noctalia-dev/noctalia) shell. Copy-based mirror of `~/.config`.

| Path | Goes to |
|---|---|
| `hypr/`, `noctalia/`, `kitty/`, `btop/`, `gtk-3.0/`, `gtk-4.0/`, `qt5ct/`, `qt6ct/`, `uwsm/`, ... | `~/.config/<same>` |
| `noctalia-state/settings.toml` | `~/.local/state/noctalia/settings.toml` (theme + wallpaper choices made in the settings UI) |

`hypr/config/local.lua` holds machine-specific overrides (monitors, touchpad, lid, file manager) and is
loaded only if present. The one here is the work laptop's; delete or replace it on other machines.

Noctalia regenerates the `noctalia.*` colour files in kitty/btop/gtk/qt from the wallpaper.
Wallpaper expected at `~/Pictures/wallpaper.jpg` (not tracked).

Fedora packages: `hyprland` (sdegler/hyprland COPR), `noctalia`, `kitty`, `satty`, `grim`, `slurp`,
`hyprpicker`, `rsms-inter-fonts`, `adw-gtk3-theme`, Bibata-Modern-Ice cursor in `~/.icons`.
