-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Hooks.useCTAChangeMorePageFlyoutButtonTextExposureLogging
-- Decompile time: 0.97 ms

local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local Parent = FlyoutSidePanel.Parent
local React = require(Parent.React)
local useDrawerVisible = require(Parent.Drawer).Hooks.useDrawerVisible
local logCTAChangeMorePageFlyoutButtonTextExposure = require(FlyoutSidePanel.Utils.logCTAChangeMorePageFlyoutButtonTextExposure)

return function()
    -- Line: 8
    -- upvalues: useDrawerVisible (val), React (val), logCTAChangeMorePageFlyoutButtonTextExposure (val)
    local u1 = useDrawerVisible()
    local v1 = {u1}

    React.useEffect(
        function() -- Line: 10; upvalues: u1 (val), logCTAChangeMorePageFlyoutButtonTextExposure (upval)
            if u1 then
                logCTAChangeMorePageFlyoutButtonTextExposure()
            end
        end,
        v1
    )
end