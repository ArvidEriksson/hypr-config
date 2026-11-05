-- CachyOS Hyprland Configuration

require("config.animations")
require("config.autostart")
require("config.colors")
require("config.decorations")
require("config.variables")
-- Machine-specific overrides (monitors, devices, apps), only if this machine has one.
local home = os.getenv("XDG_CONFIG_HOME") or (os.getenv("HOME") .. "/.config")
local f = io.open(home .. "/hypr/config/local.lua", "r")
if f then f:close(); require("config.local") end
require("config.environment")
require("config.inputs")
require("config.binds")
require("config.misc")
require("config.monitors")
require("config.windowrules")
require("config.unity-agent")
require("config.workspaces")
require("config.workspace-order")
