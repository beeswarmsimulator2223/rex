-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Http.Http.Requests.DEPRECATED_FriendsGetFriendStatuses
-- Decompile time: 1.23 ms

local Players = game:GetService("Players")
local Http = script:FindFirstAncestor("Http")
local Url = require(Http.Url)

return function(a1, a2) -- Line: 39; upvalues: Players (val), Url (val)
    return a1(string.format("%s/users/%s/friends/statuses?userIds=%s", Url.FRIEND_URL, tostring(Players.LocalPlayer.UserId), (table.concat(a2, ","))), "GET")
end