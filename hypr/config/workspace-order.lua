-- Ordered workspaces
-- Numbered workspaces always run 1..n from left to right with no gaps: when one
-- empties, every workspace to its right shifts down by one. SUPER + CONTROL + ALT +
-- SHIFT + Left/Right swaps the active workspace with its neighbour.

local mainMod = "SUPER"
local busy = false
local pending = false

-- Numbered (non-special, non-named) workspaces, sorted by id.
local function numbered()
    local list = {}
    for _, ws in ipairs(hl.get_workspaces()) do
        if type(ws.id) == "number" and ws.id > 0 and not ws.special then
            table.insert(list, ws)
        end
    end
    table.sort(list, function(a, b) return a.id < b.id end)
    return list
end

local function move_all(windows, id)
    for _, win in ipairs(windows) do
        hl.dispatch(hl.dsp.window.move({ workspace = id, window = win, follow = false }))
    end
end

local function compact()
    pending = false
    if busy then return end

    local list = numbered()
    local active = hl.get_active_workspace()

    -- If you're sitting on an empty workspace in the middle (e.g. you just closed
    -- its last window), wait until you leave it rather than pulling the next
    -- workspace's windows in underneath you.
    if active and type(active.id) == "number" and active.id > 0 and active.windows == 0 then
        for _, ws in ipairs(list) do
            if ws.id > active.id and ws.windows > 0 then return end
        end
    end

    busy = true
    local target, refocus = 1, nil
    for _, ws in ipairs(list) do
        if ws.windows > 0 then
            if ws.id ~= target then
                move_all(ws:get_windows(), target)
                if active and ws.id == active.id then refocus = target end
            end
            target = target + 1
        end
    end
    if refocus then hl.dispatch(hl.dsp.focus({ workspace = refocus })) end
    busy = false
end

-- Events fire mid-change (a closing window is still counted), so settle first.
local function schedule()
    if pending then return end
    pending = true
    hl.timer(compact, { timeout = 60, type = "oneshot" })
end

for _, event in ipairs({ "window.close", "window.destroy", "window.move_to_workspace",
                         "workspace.removed", "workspace.active" }) do
    hl.on(event, schedule)
end

-- Swap the active workspace's windows with the neighbour in `dir` (-1 or +1).
local function shift(dir)
    local cur = hl.get_active_workspace()
    if not cur or type(cur.id) ~= "number" or cur.id <= 0 or cur.windows == 0 then return end
    local other = hl.get_workspace(cur.id + dir)
    if not other or other.special or other.windows == 0 then return end

    busy = true
    local mine, theirs = cur:get_windows(), other:get_windows()
    move_all(mine, other.id)
    move_all(theirs, cur.id)
    hl.dispatch(hl.dsp.focus({ workspace = other.id }))
    busy = false
end

hl.bind(mainMod .. " + CONTROL + ALT + SHIFT + Left",  function() shift(-1) end)
hl.bind(mainMod .. " + CONTROL + ALT + SHIFT + Right", function() shift(1) end)

-- Also callable as: hyprctl dispatch "function() workspace_shift(1) end"
workspace_shift = shift
