-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Hooks.useOpenFlyoutSidePanel
-- Decompile time: 1.24 ms

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local React = require(Parent.React)
local useSetDrawerVisible = require(Parent.Drawer).Hooks.useSetDrawerVisible
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local AppEventIngestService = require(Parent.RoactServiceTags).AppEventIngestService
local FlyoutAnalytics = require(script.Parent.Parent.Analytics.FlyoutAnalytics)
local FlyoutTooltipManager = require(script.Parent.Parent.FlyoutTooltipManager)

return function(a1)
    -- Line: 13
    -- upvalues: useSetDrawerVisible (val), useRoactService (val), AppEventIngestService (val), React (val)
    -- upvalues: FlyoutAnalytics (val), FlyoutTooltipManager (val)
    -- types: a1: string?
    local u2 = useSetDrawerVisible()
    local u5 = useRoactService(AppEventIngestService)

    return React.useCallback(
        function()
            -- Line: 17
            -- upvalues: FlyoutAnalytics (upval), u5 (val), a1 (val), u2 (val), FlyoutTooltipManager (upval)
            FlyoutAnalytics.sendPageLoadEvent(u5, a1)
            u2(true)
            FlyoutTooltipManager:flyoutSidePanelOpened()
        end,
        {u2, u5, a1}
    )
end