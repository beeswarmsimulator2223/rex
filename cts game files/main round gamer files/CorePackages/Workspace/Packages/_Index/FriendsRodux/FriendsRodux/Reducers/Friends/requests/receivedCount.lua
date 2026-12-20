-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Reducers.Friends.requests.receivedCount
-- Decompile time: 1.23 ms

local FriendsRodux = script:FindFirstAncestor("FriendsRodux")
local Parent = FriendsRodux.Parent
local Rodux = require(Parent.Rodux)
local Actions = FriendsRodux.Actions

require(FriendsRodux.roduxFriendsTypes)

local RequestReceivedCountUpdated = require(Actions.RequestReceivedCountUpdated)

return function(a1) -- Line: 10; upvalues: Rodux (val), RequestReceivedCountUpdated (val)
    local friendsNetworking = a1.friendsNetworking
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[RequestReceivedCountUpdated.name] = function(a1, a2) -- Line: 14
        assert(type(a2.payload.count) == "number", "Expected count to be a number")
        return a2.payload.count
    end

    v1[friendsNetworking.GetFriendRequestsCount.Succeeded.name] = function(a1, a2) -- Line: 20
        return a2.responseBody.count
    end

    return createReducer(0, v1)
end