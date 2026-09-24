-- ==================================================
--  KoolDots (2026)
--  Project URL: https://github.com/LinuxBeginnings
--  License: GNU GPLv3
--  SPDX-License-Identifier: GPL-3.0-or-later
-- ==================================================

-- User keybind overrides (auto-generated).
-- Add, override, or rebind keybinds with bind("MODS", "KEY", fn, opts) and unbind("MODS", "KEY").
--
-- 1. ADDING A NEW KEYBIND (combo not used by default):
--    bind("SUPER", "Z", exec_cmd("ghostty"), { description = "Launch Ghostty" })
--    bind("SUPER SHIFT", "V", exec_cmd("pavucontrol"), { description = "Audio Control" })
--
-- 2. OVERRIDING AN EXISTING COMBO WITH A DIFFERENT APP/COMMAND:
--    unbind("SUPER", "Return")
--    bind("SUPER", "Return", exec_cmd("ghostty"), { description = "Launch Ghostty" })
--
-- 3. REBINDING AN ACTION TO A NEW KEY COMBINATION:
--    unbind("SUPER", "E")
--    unbind("SUPER", "F")
--    bind("SUPER", "F", exec_cmd("$HOME/.config/hypr/scripts/LaunchFileManager.sh '$files' '$term'"), { description = "File manager" })
--    bind("SUPER", "E", exec_cmd("emacsclient -c -a 'emacs'"), { description = "Launch Emacs" })
--
-- 4. REBINDING DISPATCHERS (e.g. killactive, workspace):
--    unbind("SUPER", "Q")
--    bind("SUPER", "Q", dispatch("killactive"), { description = "Close active window" })
--
-- 5. BIND OPTIONS (locked, repeating):
--    bind("CTRL ALT", "bracketright", exec_cmd("$HOME/.config/hypr/scripts/Brightness.sh --inc"), { description = "Brightness up", repeating = true })
--    bind("", "XF86AudioMute", exec_cmd("$HOME/.config/hypr/scripts/Volume.sh --toggle"), { description = "Mute audio", locked = true })
--
-- Helper functions live in ${XDG_CONFIG_HOME:-$HOME/.config}/hypr/lua/user_keybinds_helper.lua so they can be updated separately.
local user_keybinds_helper = nil
do
  local source = (debug.getinfo(1, "S") or {}).source or ""
  local source_path = source:match("^@(.+)$")
  local source_dir = source_path and source_path:match("^(.*)/[^/]+$") or nil
  local home = os.getenv("HOME") or ""
  local candidate_paths = {
    source_dir and (source_dir .. "/../lua/user_keybinds_helper.lua") or nil,
    home ~= "" and (home .. "/.config/hypr/lua/user_keybinds_helper.lua") or nil,
    home ~= "" and (home .. "/.config/hypr/user_keybinds_helper.lua") or nil,
  }

  local tried_paths = {}
  for _, helper_path in ipairs(candidate_paths) do
    if helper_path then
      table.insert(tried_paths, helper_path)
      local f = io.open(helper_path, "r")
      if f then
        f:close()
        local loaded_ok, loaded_helpers = pcall(dofile, helper_path)
        if loaded_ok and type(loaded_helpers) == "table" and loaded_helpers.bind then
          user_keybinds_helper = loaded_helpers
          break
        end
      end
    end
  end

  if not user_keybinds_helper then
    error("Failed to load user_keybinds_helper.lua from: " .. table.concat(tried_paths, ", "))
  end
end
local exec_cmd = user_keybinds_helper.exec_cmd
local dispatch = user_keybinds_helper.dispatch
local bind = user_keybinds_helper.bind
local unbind = user_keybinds_helper.unbind

-- Converted from UserKeybinds.conf
bind("SUPER", "V", exec_cmd("code"), { description = "VS Code" })
unbind("SUPER", "J")
bind("SUPER", "J", dispatch("workspace", "empty"), { description = "new empty workspace" })
unbind("SUPER CTRL", "left")
unbind("SUPER CTRL", "right")
unbind("SUPER CTRL", "up")
unbind("SUPER CTRL", "down")
bind("SUPER CTRL", "left", dispatch("workspace", "m-1"), { description = "previous workspace" })
bind("SUPER CTRL", "right", dispatch("workspace", "m+1"), { description = "next workspace" })
bind("SUPER CTRL", "down", dispatch("workspace", "emptym"), { description = "first empty workspace" })
unbind("SUPER SHIFT", "left")
unbind("SUPER SHIFT", "right")
unbind("SUPER SHIFT", "up")
unbind("SUPER SHIFT", "down")
bind("SUPER SHIFT", "left", dispatch("movewindow", "l"), { description = "move window left" })
bind("SUPER SHIFT", "right", dispatch("movewindow", "r"), { description = "move window right" })
bind("SUPER SHIFT", "up", dispatch("movewindow", "u"), { description = "move window up" })
bind("SUPER SHIFT", "down", dispatch("movewindow", "d"), { description = "move window down" })
bind("SUPER CTRL SHIFT", "left", dispatch("movetoworkspace", "m-1"), { description = "move to previous workspace" })
bind("SUPER CTRL SHIFT", "right", dispatch("movetoworkspace", "m+1"), { description = "move to next workspace" })
bind("SUPER CTRL SHIFT", "down", dispatch("movetoworkspace", "emptym"), { description = "move to first empty workspace" })
bind("SUPER ALT SHIFT", "left", dispatch("resizeactive", "-50 0"), { description = "resize left (-50)", ["repeat"] = true })
bind("SUPER ALT SHIFT", "right", dispatch("resizeactive", "50 0"), { description = "resize right (+50)", ["repeat"] = true })
bind("SUPER ALT SHIFT", "up", dispatch("resizeactive", "0 -50"), { description = "resize up (-50)", ["repeat"] = true })
bind("SUPER ALT SHIFT", "down", dispatch("resizeactive", "0 50"), { description = "resize down (+50)", ["repeat"] = true })
unbind("SUPER", "period")
unbind("SUPER", "comma")
unbind("SUPER ALT", "E")
bind("SUPER", "slash", exec_cmd("$HOME/.config/hypr/scripts/RofiEmoji.sh"), { description = "emoji menu" })
unbind("SUPER", "SPACE")
bind("SUPER", "X", dispatch("togglefloating", ""), { description = "Float current window" })
unbind("ALT", "Shift_L")
unbind("ALT", "Shift_R")
unbind("SHIFT", "Alt_L")
unbind("SHIFT", "Alt_R")
bind("SUPER", "space", exec_cmd("$HOME/.config/hypr/scripts/KeyboardLayout.sh switch"), { description = "switch keyboard layout globally", locked = true })
bind("SUPER CTRL SHIFT", "Q", dispatch("forcekillactive", ""), { description = "force kill active window" })
unbind("", "xf86audioraisevolume")
unbind("", "xf86audiolowervolume")
unbind("ALT", "xf86audioraisevolume")
unbind("ALT", "xf86audiolowervolume")
unbind("", "xf86AudioMicMute")
unbind("", "xf86audiomute")
bind("", "xf86audioraisevolume", exec_cmd("swayosd-client --output-volume raise"), { description = "volume up", locked = true, ["repeat"] = true })
bind("", "xf86audiolowervolume", exec_cmd("swayosd-client --output-volume lower"), { description = "volume down", locked = true, ["repeat"] = true })
bind("ALT", "xf86audioraisevolume", exec_cmd("swayosd-client --output-volume 1"), { description = "volume up precise", locked = true, ["repeat"] = true })
bind("ALT", "xf86audiolowervolume", exec_cmd("swayosd-client --output-volume -1"), { description = "volume down precise", locked = true, ["repeat"] = true })
bind("", "xf86AudioMicMute", exec_cmd("swayosd-client --input-volume mute-toggle"), { description = "toggle mic mute", locked = true })
bind("", "xf86audiomute", exec_cmd("swayosd-client --output-volume mute-toggle"), { description = "toggle mute", locked = true })
unbind("", "xf86AudioPlayPause")
unbind("", "xf86AudioPause")
unbind("", "xf86AudioPlay")
unbind("", "xf86AudioNext")
unbind("", "xf86AudioPrev")
unbind("", "xf86audiostop")
bind("", "xf86AudioPlayPause", exec_cmd("swayosd-client --playerctl play-pause"), { description = "play/pause", locked = true })
bind("", "xf86AudioPause", exec_cmd("swayosd-client --playerctl pause"), { description = "pause", locked = true })
bind("", "xf86AudioPlay", exec_cmd("swayosd-client --playerctl play"), { description = "play", locked = true })
bind("", "xf86AudioNext", exec_cmd("swayosd-client --playerctl next"), { description = "next track", locked = true })
bind("", "xf86AudioPrev", exec_cmd("swayosd-client --playerctl prev"), { description = "previous track", locked = true })
bind("", "xf86audiostop", exec_cmd("swayosd-client --playerctl stop"), { description = "stop", locked = true })
unbind("", "xf86KbdBrightnessDown")
unbind("", "xf86KbdBrightnessUp")
unbind("", "xf86MonBrightnessDown")
unbind("", "xf86MonBrightnessUp")
bind("", "xf86KbdBrightnessDown", exec_cmd("swayosd-client --brightness lower --device '*::kbd_backlight'"), { ["repeat"] = true })
bind("", "xf86KbdBrightnessUp", exec_cmd("swayosd-client --brightness raise --device '*::kbd_backlight'"), { ["repeat"] = true })
bind("", "xf86MonBrightnessDown", exec_cmd("swayosd-client --brightness lower"), { ["repeat"] = true })
bind("", "xf86MonBrightnessUp", exec_cmd("swayosd-client --brightness raise"), { ["repeat"] = true })
