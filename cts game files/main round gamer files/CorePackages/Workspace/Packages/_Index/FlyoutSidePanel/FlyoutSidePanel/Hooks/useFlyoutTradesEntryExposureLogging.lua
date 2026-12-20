-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Hooks.useFlyoutTradesEntryExposureLogging
-- Decompile time: 0.99 ms

local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local Parent = FlyoutSidePanel.Parent
local React = require(Parent.React)
local useDrawerVisible = require(Parent.Drawer).Hooks.useDrawerVisible
local logFlyoutTradesEntryExposure = require(FlyoutSidePanel.Utils.logFlyoutTradesEntryExposure)

return function() -- Line: 8; upvalues: useDrawerVisible (val), React (val), logFlyoutTradesEntryExposure (val)
    local u1 = useDrawerVisible()
    local v1 = {u1}

    React.useEffect(
        function() -- Line: 10; upvalues: u1 (val), logFlyoutTradesEntryExposure (upval)
            if u1 then
                logFlyoutTradesEntryExposure()
            end
        end,
        v1
    )
end