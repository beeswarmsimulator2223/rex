-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.FriendsLandingEntryPoint.mapDispatchToProps
-- Decompile time: 1.41 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local dependencies = require(FriendsLanding.dependencies)
local Promise = dependencies.Promise
local t = dependencies.t
local FriendsNetworking = dependencies.FriendsNetworking
local u23 = t.strictInterface({
    localUserId = t.string,
    inactiveFriendsNetworkRequestStatus = t.string,
    onResolve = t.union(t.callback, t.table),
    onError = t.union(t.callback, t.table),
})

return function(a1) -- Line: 16; upvalues: u23 (val), FriendsNetworking (val), Promise (val)
    return {
        refreshPageData = function(a1_2) -- Line: 18; upvalues: u23 (upval), a1 (val), FriendsNetworking (upval), Promise (upval)
            assert((u23(a1_2)))

            local v1 = {}
            table.insert(v1, (a1((FriendsNetworking.GetFriendRequestsCount.API()))))

            return ((Promise.all(v1)):andThen(a1_2.onResolve)):catch(a1_2.onError)
        end,
        getFriendRequestsCount = function() -- Line: 26; upvalues: a1 (val), FriendsNetworking (upval)
            return a1(FriendsNetworking.GetFriendRequestsCount.API())
        end,
    }
end