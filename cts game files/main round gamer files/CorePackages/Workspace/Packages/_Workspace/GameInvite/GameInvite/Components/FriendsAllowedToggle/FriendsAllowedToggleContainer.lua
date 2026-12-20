-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Components.FriendsAllowedToggle.FriendsAllowedToggleContainer
-- Decompile time: 1.20 ms

local Parent = (script:FindFirstAncestor("GameInvite")).Parent
local React = require(Parent.React)
local FriendsAllowedToggleView = require(script.Parent.FriendsAllowedToggleView)
local useFriendsAllowedToggleViewModel = require(script.Parent.useFriendsAllowedToggleViewModel)

return function(a1)
    -- Line: 11
    -- upvalues: useFriendsAllowedToggleViewModel (val), React (val), FriendsAllowedToggleView (val)
    local v1 = useFriendsAllowedToggleViewModel(a1)

    if v1 == nil then
        return nil
    end

    return React.createElement(FriendsAllowedToggleView, v1)
end