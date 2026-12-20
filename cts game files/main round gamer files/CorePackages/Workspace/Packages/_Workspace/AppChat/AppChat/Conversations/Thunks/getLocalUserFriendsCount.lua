-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.getLocalUserFriendsCount
-- Decompile time: 1.00 ms

local Players = game:GetService("Players")
local AppChat = script:FindFirstAncestor("AppChat")
local NetworkingFriends = require(AppChat.Http.NetworkingFriends)

return function() -- Line: 7; upvalues: Players (val), NetworkingFriends (val)
    return function(a1) -- Line: 8; upvalues: Players (upval), NetworkingFriends (upval)
        if Players.LocalPlayer then
            return a1:dispatch((NetworkingFriends.GetFriendsCountFromUserId.API(Players.LocalPlayer.UserId)))
        end
    end
end