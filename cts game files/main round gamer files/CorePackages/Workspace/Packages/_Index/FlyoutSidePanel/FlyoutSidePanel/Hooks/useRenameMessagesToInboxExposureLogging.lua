-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Hooks.useRenameMessagesToInboxExposureLogging
-- Decompile time: 1.97 ms

local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local Parent = FlyoutSidePanel.Parent
local React = require(Parent.React)
local useDrawerVisible = require(Parent.Drawer).Hooks.useDrawerVisible
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local FlyoutContentSettings = require(FlyoutSidePanel.Config.FlyoutContentSettings)
local logRenameMessagesToInboxExposure = require(FlyoutSidePanel.Utils.logRenameMessagesToInboxExposure)

return function(a1)
    -- Line: 10
    -- upvalues: useDrawerVisible (val), useSelector (val), React (val), FlyoutContentSettings (val)
    -- upvalues: logRenameMessagesToInboxExposure (val)
    -- types: a1: table
    local u2 = useDrawerVisible()
    local u5 = useSelector(function(a1) -- Line: 12
        return a1.LocalUserId
    end)
    local v1 = {u2, a1, u5}

    React.useEffect(
        function()
            -- Line: 15
            -- upvalues: u2 (val), a1 (val), FlyoutContentSettings (upval), logRenameMessagesToInboxExposure (upval)
            -- upvalues: u5 (val)
            if not u2 then
                return
            end

            for i, j in a1 do
                if j.itemType == FlyoutContentSettings.ItemType.Messages then
                    logRenameMessagesToInboxExposure("SidePanel", u5)
                    return
                end
            end
        end,
        v1
    )
end