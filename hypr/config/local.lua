-- Machine-specific overrides for the work laptop (Lenovo, AMD Radeon 860M).
-- Loaded from hyprland.lua right after variables.lua, via pcall, so a machine
-- without this file just uses the shared defaults.

FILE_MANAGER = "nautilus --new-window"

-- Environment that CachyOS sets system-wide (/etc/profile.d/Hyprland.sh) but Fedora doesn't.
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("XCURSOR_SIZE", "24")

-- Office monitors, internal screen to the right of whichever is connected.
hl.monitor({ output = "desc:Philips Consumer Electronics Company PHL 325E1", mode = "2560x1440@75", position = "0x0", scale = "1.0" })
hl.monitor({ output = "desc:Dell Inc. DELL P3223QE",                         mode = "3840x2160@60", position = "0x0", scale = "1.25" })
hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto-right", scale = "1" })

-- Touchpad
hl.device({ name = "elan0676:00-04f3:3195-touchpad", sensitivity = 0.5 })

-- Lid: with an external monitor connected, closing the lid turns the internal
-- screen off; opening it brings it back. Without one, the lid does nothing here
-- (logind handles suspend). Never disables the only screen.
local INTERNAL = "eDP-1"
local function externals()
    local n = 0
    for _, m in ipairs(hl.get_monitors()) do
        if m.name ~= INTERNAL and m.name ~= "FALLBACK" then n = n + 1 end
    end
    return n
end
hl.bind("switch:on:Lid Switch", function()
    if externals() > 0 then hl.monitor({ output = INTERNAL, disabled = true }) end
end)
hl.bind("switch:off:Lid Switch", function()
    hl.monitor({ output = INTERNAL, mode = "preferred", position = "auto-right", scale = "1" })
end)
-- Unplugging the last external monitor while the lid is closed: bring the internal screen back.
hl.on("monitor.removed", function()
    if externals() == 0 then
        hl.monitor({ output = INTERNAL, mode = "preferred", position = "auto-right", scale = "1" })
    end
end)
