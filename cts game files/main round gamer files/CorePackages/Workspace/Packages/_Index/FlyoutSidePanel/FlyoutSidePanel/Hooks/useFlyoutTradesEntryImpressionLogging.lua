-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Hooks.useFlyoutTradesEntryImpressionLogging
-- Decompile time: 1.88 ms

local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local Parent = FlyoutSidePanel.Parent
local React = require(Parent.React)
local useDrawerVisible = require(Parent.Drawer).Hooks.useDrawerVisible
local FlyoutAnalytics = require(FlyoutSidePanel.Analytics.FlyoutAnalytics)
local FlyoutContentSettings = require(FlyoutSidePanel.Config.FlyoutContentSettings)

return function(a1)
    -- Line: 9
    -- upvalues: useDrawerVisible (val), React (val), FlyoutContentSettings (val), FlyoutAnalytics (val)
    -- types: a1: table
    local u2 = useDrawerVisible()
    local u6 = React.useRef(false)
    local u7 = false

    for i, j in a1 do
        if j.itemType == FlyoutContentSettings.ItemType.Trades then
            u7 = true
            break
        end
    end

    local v1 = {u2, u7}
    React.useEffect(
        function()
            -- Line: 21
            -- upvalues: u2 (val), u6 (val), u7 (ref), FlyoutAnalytics (upval), FlyoutContentSettings (upval)
            if not u2 then
                u6.current = false
                return
            end

            if u7 and not u6.current then
                u6.current = true
                FlyoutAnalytics.onFlyoutContentItemImpressed({
                    source = "impression",
                    integrationId = FlyoutContentSettings.ItemType.Trades,
                })
            end
        end,
        v1
    )
end