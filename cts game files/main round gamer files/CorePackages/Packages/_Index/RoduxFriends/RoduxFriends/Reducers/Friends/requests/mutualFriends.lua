-- Script path: game:GetService("CorePackages").Packages._Index.RoduxFriends.RoduxFriends.Reducers.Friends.requests.mutualFriends
-- Decompile time: 3.75 ms

local Parent_2 = script.Parent.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)
local Actions = Parent_2.Actions
local FriendRequestCreated = require(Actions.FriendRequestCreated)
local FriendRequestDeclined = require(Actions.FriendRequestDeclined)
local removeIdsFromRequestsStore = require(Parent_2.Reducers.Friends.utils.removeIdsFromRequestsStore)

require(Parent_2.roduxFriendsTypes)

local llama = require(Parent.llama)
local u28 = {}

return function(a1)
    -- Line: 19
    -- upvalues: Rodux (val), u28 (val), removeIdsFromRequestsStore (val), llama (val), FriendRequestCreated (val)
    -- upvalues: FriendRequestDeclined (val)
    local friendsNetworking = a1.friendsNetworking
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[friendsNetworking.AcceptFriendRequestFromUserId.Succeeded.name] = function(a1, a2)
        -- Line: 23
        -- upvalues: removeIdsFromRequestsStore (upval)
        -- types: a1: table
        return removeIdsFromRequestsStore(a1, a2.ids)
    end

    v1[friendsNetworking.DeclineFriendRequestFromUserId.Succeeded.name] = function(a1, a2)
        -- Line: 28
        -- upvalues: removeIdsFromRequestsStore (upval)
        -- types: a1: table
        return removeIdsFromRequestsStore(a1, a2.ids)
    end

    v1[friendsNetworking.GetFriendRequests.Succeeded.name] = function(a1, a2)
        -- Line: 33
        -- upvalues: llama (upval)
        -- types: a1: table
        local v1
        local v2 = {}

        for k, v in pairs(a2.responseBody.data) do
            if v.mutualFriendsList then
                v1 = tostring(v.id)
                v2[v1] = (llama.List.map(
                    v.mutualFriendsList,
                    function(a1) -- Line: 40
                        return (tostring(a1))
                    end
                ))
            end
        end

        return (llama.Dictionary.join(a1, v2))
    end

    v1[FriendRequestCreated.name] = function(a1, a2) -- Line: 49; upvalues: llama (upval); types: a1: table
        local requesteeId = a2.requesteeId
        local mutualFriends = a2.mutualFriends
        local join = llama.Dictionary.join
        local v1 = {}
        local v2 = tostring(requesteeId)
        v1[v2] = (llama.List.map(
            mutualFriends,
            function(a1) -- Line: 54
                return (tostring(a1))
            end
        ))

        return join(a1, v1)
    end

    v1[FriendRequestDeclined.name] = function(a1, a2)
        -- Line: 59
        -- upvalues: removeIdsFromRequestsStore (upval)
        -- types: a1: table
        return removeIdsFromRequestsStore(a1, a2.ids)
    end

    v1[friendsNetworking.DeclineAllFriendRequests.Succeeded.name] = function() -- Line: 64
        return {}
    end

    return createReducer(u28, v1)
end