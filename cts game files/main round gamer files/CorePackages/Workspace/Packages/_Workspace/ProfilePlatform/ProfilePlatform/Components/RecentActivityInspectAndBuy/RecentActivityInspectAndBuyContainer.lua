-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.RecentActivityInspectAndBuy.RecentActivityInspectAndBuyContainer
-- Decompile time: 2.31 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local React = require(Parent.React)
local useNavigation = require(Parent.Navigation).useNavigation
local RecentActivityInspectAndBuyView = require(script.Parent.RecentActivityInspectAndBuyView)
local useRecentActivityInspectAndBuyViewModel = require(script.Parent.useRecentActivityInspectAndBuyViewModel)
local u23 = {}

return function()
    -- Line: 12
    -- upvalues: useNavigation (val), React (val), u23 (val), useRecentActivityInspectAndBuyViewModel (val)
    -- upvalues: RecentActivityInspectAndBuyView (val)
    local u1 = useNavigation()
    return React.createElement(
        RecentActivityInspectAndBuyView,
        (useRecentActivityInspectAndBuyViewModel({
            assetIds = u1.getParam("assetIds") or u23,
            onClose = React.useCallback(
                function() -- Line: 15; upvalues: u1 (val)
                    u1.goBack()
                end,
                {u1}
            ),
        }))
    )
end