-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendRequests.FriendRequests.removeAcceptedFriendRequest
-- Decompile time: 0.67 ms

local Parent = script:FindFirstAncestor("FriendRequests").Parent
local FriendsRequests = require(Parent.DataHydration.FriendsRequests)
local FFlagAddFriendsPageKeepAcceptedRequest = require(Parent.SharedFlags).FFlagAddFriendsPageKeepAcceptedRequest

return function(a1)
    -- Line: 8
    -- upvalues: FFlagAddFriendsPageKeepAcceptedRequest (val), FriendsRequests (val)
    -- types: a1: string
    if FFlagAddFriendsPageKeepAcceptedRequest then
        return
    end

    FriendsRequests.FriendsRequestsStore.get().removeFriendRequestByUserId(a1)
end