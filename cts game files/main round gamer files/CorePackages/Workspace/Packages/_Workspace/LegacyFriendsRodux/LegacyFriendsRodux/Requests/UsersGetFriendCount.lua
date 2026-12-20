-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.LegacyFriendsRodux.LegacyFriendsRodux.Requests.UsersGetFriendCount
-- Decompile time: 1.69 ms

local Parent = script:FindFirstAncestor("LegacyFriendsRodux").Parent
local Players = game:GetService("Players")
local Url = require(Parent.Http).Url
local isNewFriendsEndpointsEnabled = (require(Parent.SharedFlags)).isNewFriendsEndpointsEnabled

return function(a1) -- Line: 22; upvalues: Url (val), Players (val), isNewFriendsEndpointsEnabled (val)
    local v1 = string.format("%s/user/get-friendship-count?%s", Url.API_URL, (tostring(Players.LocalPlayer.UserId)))

    if isNewFriendsEndpointsEnabled() then
        v1 = string.format("%s/my/friends/count", Url.FRIEND_URL)
    end

    return a1(v1, "GET")
end