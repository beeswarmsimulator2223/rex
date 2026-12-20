-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Integrations.Constants
-- Decompile time: 0.46 ms

local Settings = script:FindFirstAncestor("Settings")
return {
    GAMESETTINGS = {
        PAGE_ID = "gamesettings",
        TAB_HEADER = {NAME = "GameSettingsTab", TEXT = "Settings", ICON = "icons/common/settings"},
        LAYOUT_ORDER = (require(Settings.Resources.GameSettingsConstants)).SETTINGS_MENU_LAYOUT_ORDER,
    },
    TRAVERSAL_HISTORY = {TAB_HEADER = {NAME = "TraversalHistoryWrapper", TEXT_KEY = "CoreScripts.TopBar.Traversal.History"}},
}