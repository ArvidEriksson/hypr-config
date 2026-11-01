-- Workspace rules wiki https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- Add your workspace rules here. Increment the workspace number as you go. Do not have duplicate workspaces.
-- No numbered rules on purpose: without a `persistent = true` rule a workspace exists
-- only while it holds a window or has focus, so SUPER + CONTROL + Down lands on a fresh
-- one and empty workspaces clean themselves up. Add rules like the commented ones below
-- to pin workspaces that should stay visible while empty.
hl.workspace_rule({ workspace = "name:gaming", monitor = PRIMARY_MONITOR, default = true })
-- hl.workspace_rule({ workspace = "1", monitor = MONITOR1, default = true, persistent = true })
-- hl.workspace_rule({ workspace = "2", monitor = MONITOR1, default = true, persistent = true })
-- hl.workspace_rule({ workspace = "3", monitor = MONITOR1, default = true, persistent = true })
