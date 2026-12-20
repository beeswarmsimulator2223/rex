-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Hooks.useFlyoutSidePanelExposureLogging
-- Decompile time: 1.17 ms

local IXPService = game:GetService("IXPService")
local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local React = require(Parent.React)
local useDrawerVisible = require(Parent.Drawer).Hooks.useDrawerVisible
local u24 = game:DefineFastString("FlyoutSidePanelIxpLayer", "Universality.MorePage.Exposure")

return function(a1) -- Line: 12; upvalues: useDrawerVisible (val), React (val), u24 (val), IXPService (val)
    local u2 = useDrawerVisible()
    local v1 = {u2, a1}

    React.useEffect(
        function() -- Line: 14; upvalues: u2 (val), u24 (upval), a1 (val), IXPService (upval)
            if u2 and u24 ~= "" then
                (if a1 ~= nil then a1 else IXPService):LogFlagLinkedUserLayerExposure(u24)
            end
        end,
        v1
    )
end