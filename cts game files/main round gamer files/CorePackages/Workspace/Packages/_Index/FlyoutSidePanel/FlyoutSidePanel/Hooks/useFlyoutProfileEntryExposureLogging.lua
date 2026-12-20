-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Hooks.useFlyoutProfileEntryExposureLogging
-- Decompile time: 1.27 ms

local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local Parent = FlyoutSidePanel.Parent
local React = require(Parent.React)
local useDrawerVisible = require(Parent.Drawer).Hooks.useDrawerVisible
local FStringFlyoutProfileEntryIxpLayer = require(FlyoutSidePanel.Flags.FStringFlyoutProfileEntryIxpLayer)
local IXPService = game:GetService("IXPService")

return function(a1)
    -- Line: 10
    -- upvalues: useDrawerVisible (val), React (val), IXPService (val), FStringFlyoutProfileEntryIxpLayer (val)
    local u2 = useDrawerVisible()
    local v1 = {u2, a1}

    React.useEffect(
        function()
            -- Line: 12
            -- upvalues: u2 (val), a1 (val), IXPService (upval), FStringFlyoutProfileEntryIxpLayer (upval)
            if u2 then
                (a1 or IXPService):LogFlagLinkedUserLayerExposure(FStringFlyoutProfileEntryIxpLayer)
            end
        end,
        v1
    )
end