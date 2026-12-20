-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.App.AppFriendsCallingCallPip
-- Decompile time: 1.13 ms

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local React = require(Parent.React)
local CallPip = require(FriendsCalling.Components.CallPip.CallPip)
local u17 = {
    isInExperience = false,
    followsAppColorMode = true,
    displayOrder = (require(FriendsCalling.CallPipDisplayOrder)).InApp,
}

return function() -- Line: 16; upvalues: React (val), CallPip (val), u17 (val)
    return React.createElement(
        CallPip,
        {host = u17}
    )
end