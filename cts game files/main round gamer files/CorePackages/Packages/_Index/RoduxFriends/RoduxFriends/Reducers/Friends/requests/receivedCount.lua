-- Script path: game:GetService("CorePackages").Packages._Index.RoduxFriends.RoduxFriends.Reducers.Friends.requests.receivedCount
-- Decompile time: 1.18 ms

local RoduxFriends = script:FindFirstAncestor("RoduxFriends")
local Parent = RoduxFriends.Parent
local Rodux = require(Parent.Rodux)
local Actions = RoduxFriends.Actions
local RequestReceivedCountUpdated = require(Actions.RequestReceivedCountUpdated)

return function(a1) -- Line: 9; upvalues: Rodux (val), RequestReceivedCountUpdated (val)
    local friendsNetworking = a1.friendsNetworking
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[RequestReceivedCountUpdated.name] = function(a1, a2) -- Line: 13
        assert(type(a2.payload.count) == "number", "Expected count to be a number")
        return a2.payload.count
    end

    v1[friendsNetworking.GetFriendRequestsCount.Succeeded.name] = function(a1, a2) -- Line: 19
        return a2.responseBody.count
    end

    return createReducer(0, v1)
end