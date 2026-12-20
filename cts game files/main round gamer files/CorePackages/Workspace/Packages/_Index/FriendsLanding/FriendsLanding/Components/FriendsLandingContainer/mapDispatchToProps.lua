-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.FriendsLandingContainer.mapDispatchToProps
-- Decompile time: 0.67 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local FriendsNetworking = require(FriendsLanding.dependencies).FriendsNetworking

return function(a1) -- Line: 6; upvalues: FriendsNetworking (val)
    return {
        fetchFriends = function(a1_2) -- Line: 8; upvalues: a1 (val), FriendsNetworking (upval)
            return a1(FriendsNetworking.GetFriendsFromUserId.API(a1_2))
        end,
        getFriendRequestsCount = function() -- Line: 11; upvalues: a1 (val), FriendsNetworking (upval)
            return a1(FriendsNetworking.GetFriendRequestsCount.API())
        end,
        getInactiveFriends = function(a1_2) -- Line: 14; upvalues: a1 (val), FriendsNetworking (upval)
            return a1(FriendsNetworking.GetInactiveFriends.API(a1_2))
        end,
    }
end