-- Script path: game:GetService("CorePackages").Packages._Index.RoduxFriends.RoduxFriends.Reducers.Friends.requests.nextPageCursor
-- Decompile time: 0.90 ms

local Parent_2 = script.Parent.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)

require(Parent_2.roduxFriendsTypes)

return function(a1) -- Line: 9; upvalues: Rodux (val)
    local friendsNetworking = a1.friendsNetworking
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[friendsNetworking.GetFriendRequests.Succeeded.name] = function(a1, a2) -- Line: 13
        return a2.responseBody.nextPageCursor
    end

    v1[friendsNetworking.DeclineAllFriendRequests.Succeeded.name] = function(a1, a2) -- Line: 19
        return nil
    end

    return createReducer(nil, v1)
end