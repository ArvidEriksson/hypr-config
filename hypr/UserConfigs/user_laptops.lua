-- ==================================================
--  KoolDots (2026)
--  Project URL: https://github.com/LinuxBeginnings
--  License: GNU GPLv3
--  SPDX-License-Identifier: GPL-3.0-or-later
-- ==================================================

-- User laptops overrides (auto-generated).
-- This file is intentionally split from other user overrides.
-- Add only user-specific Lua overrides here.
-- Example:
-- hl.config({ general = { gaps_in = 4, gaps_out = 8 } })

-- Source reference from Laptops.conf (hyprlang):
-- $mainMod = SUPER
-- $scriptsDir = $HOME/.config/hypr/scripts
-- $UserConfigs = $HOME/.config/hypr/UserConfigs
-- bindl = , switch:off:Lid Switch,exec,hyprctl keyword monitor "eDP-1, preferred, auto, 1"
-- bindl = , switch:on:Lid Switch,exec,hyprctl keyword monitor "eDP-1, disable"
-- unbind = , xf86KbdBrightnessDown
-- unbind = , xf86KbdBrightnessUp
-- unbind = , xf86MonBrightnessDown
-- unbind = , xf86MonBrightnessUp
-- binde = , xf86KbdBrightnessDown, exec, swayosd-client --brightness lower --device '*::kbd_backlight'
-- binde = , xf86KbdBrightnessUp, exec, swayosd-client --brightness raise --device '*::kbd_backlight'
-- binde = , xf86MonBrightnessDown, exec, swayosd-client --brightness lower
-- binde = , xf86MonBrightnessUp, exec, swayosd-client --brightness raise
-- device {
-- name = elan0676:00-04f3:3195-touchpad
-- sensitivity = 0.5   # touchpad-only speed (range -1.0 to 1.0; higher = faster)
-- }

hl.device({
  name = "elan0676:00-04f3:3195-touchpad",
  sensitivity = 0.5,
})

hl.bind("switch:on:Lid Switch", function()
  os.execute("$HOME/.config/hypr/scripts/LidSwitch.sh close")
end)
hl.bind("switch:off:Lid Switch", function()
  os.execute("$HOME/.config/hypr/scripts/LidSwitch.sh open")
end)
