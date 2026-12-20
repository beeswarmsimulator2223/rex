-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.FriendsLandingEntryPoint.mapStateToProps
-- Decompile time: 0.61 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local dependencies = require(FriendsLanding.dependencies)
local getDeepValue = dependencies.SocialLibraries.Dictionary.getDeepValue
local FriendsNetworking = dependencies.FriendsNetworking

return function(a1) -- Line: 8; upvalues: getDeepValue (val), FriendsNetworking (val)
    local v1 = getDeepValue(a1, string.format("FriendsLanding.Friends.byUserId.%s", a1.LocalUserId))
    local v2 = {
        localUserId = a1.LocalUserId,
        screenSize = a1.ScreenSize,
        inactiveFriendsNetworkRequestStatus = FriendsNetworking.GetInactiveFriends.getStatus(a1, a1.LocalUserId),
        friendRequestCount = getDeepValue(a1, "FriendsLanding.Friends.requests.receivedCount") or 0,
    }
    v2.totalFriendCount = v1 and #v1 or 0

    return v2
end