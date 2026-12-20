-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Constants
-- Decompile time: 1.05 ms

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local FlyoutSidePanelIXP = require(Parent.SharedExperimentDefinition).FlyoutSidePanelIXP
local FFlagEnableChartsInFlyout = require(Parent.SharedFlags).FFlagEnableChartsInFlyout
local v1 = {
    FLYOUT_SIDE_PANEL_WIDTH = 351,
    FLYOUT_SIDE_PADDING = 42,
    FAVORITES_URI = "roblox://navigation/experience_sort?sortId=Favorites",
    CONTINUE_PLAYING_URI = "roblox://navigation/experience_sort?sortId=Continue",
    SORT_ID_FAVORITES = "100000001",
    SORT_ID_CONTINUE_PLAYING = "100000003",
    ROBLOX_LOGO_ASPECT_RATIO = 5.222222222222222,
    MAX_SHOWN_STATUS_INDICATOR_COUNT = 99,
}
local v2 = {
    MyLibrary = {
        if not require(Parent.SharedFlags).FFlagUserLibrary then "Favorites" else "UserLibrary",
        "ContinuePlaying",
        if not FFlagEnableChartsInFlyout then
            nil
        else
            if not FlyoutSidePanelIXP.isChartsInFlyoutEnabled() then nil else "Charts",
        "Connections",
        "Communities",
        "Inventory",
        "Trades",
        "Messages",
        "Blackbird",
        "Premium",
        "GiftCards",
        "Redeem",
        "Settings",
        "AdjustScreen",
        "HelpAndSafety",
    },
}
v2.AdditionalNavigation = {"Events", "Moments", "Learn", "CreateGames"}
v1.FLYOUT_DEFAULT_POLICY = v2

return v1