-- /* ---- 💫 https://github.com/JaKooLit 💫 ---- */  #
-- Workspace rules (migrated from WorkspaceRules.conf, which had no active rules).
-- Example: hl.workspace_rule({ workspace = "1", gaps_out = 0 })

-- Replaces the deprecated dwindle.special_scale_factor = 0.8: windows on special
-- workspaces fill about 80% of the 1920x1200 screen (10% margin per side).
hl.workspace_rule({ workspace = "s[true]", gaps_out = "120 192 120 192" })
