-- ==================================================
--  KoolDots (2026)
--  Project URL: https://github.com/LinuxBeginnings
--  License: GNU GPLv3
--  SPDX-License-Identifier: GPL-3.0-or-later
-- ==================================================

-- User settings overrides (auto-generated).
-- This file is intentionally split from other user overrides.
-- Add only user-specific Lua overrides here.
-- Example:
-- hl.config({ general = { gaps_in = 4, gaps_out = 8 } })

-- Source reference from UserSettings.conf (hyprlang):
-- misc {
-- initial_workspace_tracking = 2
-- }
-- input {
-- kb_layout = us,se
-- kb_options = grp:alt_shift_toggle
-- touchpad {
-- natural_scroll = false
-- }
-- }
-- gestures {
-- workspace_swipe_invert = false
-- }
-- misc {
-- focus_on_activate = true
-- }
-- cursor {
-- no_hardware_cursors = 1 # amdgpu (Krackan 840M/860M) ghost/shadow cursor DOES still reproduce: kernel 7.1.5-200.fc44, Hyprland 0.56.1, Mesa 26.1.5. Verified 2026-08-27 by toggling this at runtime. Costs a little latency + battery vs the KMS cursor plane; retest before setting back to 0.
-- }

hl.config({
  input = {
    kb_layout = "us,se",
    kb_options = "grp:alt_shift_toggle",
    touchpad = {
      natural_scroll = false,
    },
  },
  gestures = {
    workspace_swipe_invert = false,
  },
  misc = {
    initial_workspace_tracking = 2,
    focus_on_activate = true,
  },
  cursor = {
    no_hardware_cursors = 1,
  },
})
