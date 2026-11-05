-- Agent-launched Unity Editors open out of the way
-- Claude Code / Codex / Orca agents start Unity Editors (unity-wt, unity CLI) while
-- you work. Their windows go to the hidden special:unity workspace instead of
-- the active workspace. SUPER + U shows or hides it. To keep an Editor, move it to a
-- normal workspace (SUPER + SHIFT + CONTROL + 1..n). After that its popups open
-- next to it as usual.
-- An Editor counts as agent-launched when its process environment has CLAUDECODE,
-- CODEX_* or ORCA_AGENT_LAUNCH. Editors you start yourself (Super+D "Client") are
-- left alone.

local mainMod = "SUPER"
local parking = "special:unity"

local function launchedByAgent(pid)
    local result = false
    local f = io.open("/proc/" .. pid .. "/environ", "rb")
    if f then
        local env = "\0" .. (f:read("*a") or "")
        f:close()
        result = env:find("\0CLAUDECODE=1", 1, true) ~= nil
            or env:find("\0ORCA_AGENT_LAUNCH=", 1, true) ~= nil
            or env:find("\0CODEX_", 1, true) ~= nil
    end
    return result
end

-- True when another window of this Editor sits on a normal workspace, i.e. you
-- have adopted it and its new windows (dropdowns, dialogs) should follow it.
local function adopted(win)
    for _, other in ipairs(hl.get_windows()) do
        if other.pid == win.pid and other.address ~= win.address
            and other.workspace and not other.workspace.special then
            return true
        end
    end
    return false
end

hl.on("window.open", function(win)
    if not win or win.class ~= "Unity" or not win.pid or win.pid <= 0 then return end
    if not launchedByAgent(win.pid) then return end
    if adopted(win) then return end
    hl.dispatch(hl.dsp.window.move({ workspace = parking, window = win, follow = false }))
end)

-- Unity requests activation on its own (after compiles, domain reloads, play
-- mode). With misc.focus_on_activate that drags you to its workspace, or pops
-- special:unity open. Unity windows never get focus that way.
hl.window_rule({ match = { class = "^Unity$" }, focus_on_activate = false })

-- Answer "No" to the "Scene backups from a previous Editor session have been detected"
-- dialog on agent Editors, after copying the backups to
-- ~/.local/state/unity-scene-backups/. unity-wt and ui-preview.sh clear stale backups
-- before launching, but an agent that runs the Editor binary directly skips that, and
-- the dialog then blocks the Editor until someone clicks it. Escape answers "No"
-- (verified 2026-11-04: nothing is copied into Assets/_Recovery). Other dialogs (Safe
-- Mode, corrupted Library) aren't answered here: their Escape answer isn't verified.
local answered = {}

local function projectOf(pid)
    local f = io.open("/proc/" .. pid .. "/cmdline", "rb")
    if not f then return nil end
    local args = f:read("*a") or ""
    f:close()
    local want = false
    for arg in args:gmatch("[^%z]+") do
        if want then return arg end
        if arg:lower() == "-projectpath" then want = true end
    end
    return nil
end

local function answerBackupDialog(win)
    if not win or win.class ~= "Unity" or win.title ~= "Recovering Scene Backups" then return end
    if answered[win.address] or not win.pid or not launchedByAgent(win.pid) then return end
    answered[win.address] = true
    local project = projectOf(win.pid)
    if project then
        local q = "'" .. project:gsub("'", "'\\''") .. "'"
        os.execute("d=\"$HOME/.local/state/unity-scene-backups/dialog-$(basename " .. q .. ")-$(date +%Y%m%d-%H%M%S)\"; "
            .. "[ -d " .. q .. "/Temp/__Backupscenes ] && mkdir -p \"$d\" && cp -a " .. q .. "/Temp/__Backupscenes/. \"$d\"/")
    end
    local address = win.address
    hl.timer(function()
        hl.dispatch(hl.dsp.send_shortcut({ mods = "", key = "Escape", window = "address:" .. address }))
    end, { timeout = 500, type = "oneshot" })
end

hl.on("window.open", answerBackupDialog)
hl.on("window.title", answerBackupDialog)
hl.on("window.destroy", function(win) if win then answered[win.address] = nil end end)

hl.bind(mainMod .. " + U", hl.dsp.workspace.toggle_special("unity"))
