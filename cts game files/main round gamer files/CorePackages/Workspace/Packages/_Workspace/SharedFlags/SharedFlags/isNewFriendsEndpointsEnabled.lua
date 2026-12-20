-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.isNewFriendsEndpointsEnabled
-- Decompile time: 5.67 ms

local Parent = (script:FindFirstAncestor("SharedFlags")).Parent
local Players = game:GetService("Players")
local ThrottleUserId = require(Parent.AppCommonLib).ThrottleUserId

return function() -- Line: 7; upvalues: ThrottleUserId (val), Players (val)
    return ThrottleUserId(game:DefineFastInt("LuaChatUseNewFriendsEndpointsV2", 0), Players.LocalPlayer.UserId)
end