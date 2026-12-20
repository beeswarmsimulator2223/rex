-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Reducers.Friends.requests.newFriendRequestsCount
-- Decompile time: 2.88 ms

local Parent_2 = script.Parent.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)

require(Parent_2.roduxFriendsTypes)

local Actions = Parent_2.Actions
local ClearNewFriendRequestsCountUpdated = require(Actions.ClearNewFriendRequestsCountUpdated)

return function(a1) -- Line: 11; upvalues: Rodux (val), ClearNewFriendRequestsCountUpdated (val)
    local friendsNetworking = a1.friendsNetworking
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[ClearNewFriendRequestsCountUpdated.name] = function(a1, a2) -- Line: 14
        return 0
    end

    v1[friendsNetworking.GetNewFriendRequestsCount.Succeeded.name] = function(a1, a2) -- Line: 17
        return a2.responseBody.count
    end

    v1[friendsNetworking.ClearNewFriendRequests.Succeeded.name] = function(a1, a2) -- Line: 23
        return 0
    end

    return createReducer(0, v1)
end