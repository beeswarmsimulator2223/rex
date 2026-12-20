-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Reducers.Friends.requests.sourceUniverseIds
-- Decompile time: 3.02 ms

local Parent_2 = script.Parent.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)
local Actions = Parent_2.Actions
local FriendRequestCreated = require(Actions.FriendRequestCreated)
local FriendRequestDeclined = require(Actions.FriendRequestDeclined)

require(Parent_2.roduxFriendsTypes)

local removeIdsFromRequestsStore = require(Parent_2.Reducers.Friends.utils.removeIdsFromRequestsStore)
local llama = require(Parent.llama)
local u28 = {}

return function(a1)
    -- Line: 17
    -- upvalues: Rodux (val), u28 (val), removeIdsFromRequestsStore (val), llama (val), FriendRequestCreated (val)
    -- upvalues: FriendRequestDeclined (val)
    local friendsNetworking = a1.friendsNetworking
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[friendsNetworking.AcceptFriendRequestFromUserId.Succeeded.name] = function(a1, a2)
        -- Line: 21
        -- upvalues: removeIdsFromRequestsStore (upval)
        -- types: a1: table
        return removeIdsFromRequestsStore(a1, a2.ids)
    end

    v1[friendsNetworking.DeclineFriendRequestFromUserId.Succeeded.name] = function(a1, a2)
        -- Line: 29
        -- upvalues: removeIdsFromRequestsStore (upval)
        -- types: a1: table
        return removeIdsFromRequestsStore(a1, a2.ids)
    end

    v1[friendsNetworking.GetFriendRequests.Succeeded.name] = function(a1, a2)
        -- Line: 37
        -- upvalues: llama (upval)
        -- types: a1: table
        local v1
        local v2 = {}

        for k, v in pairs(a2.responseBody.data) do
            v1 = tostring(v.id)
            v2[v1] = v.friendRequest.sourceUniverseId
        end

        return (llama.Dictionary.join(a1, v2))
    end

    v1[FriendRequestCreated.name] = function(a1, a2) -- Line: 52; upvalues: llama (upval); types: a1: table
        return llama.Dictionary.join(
            a1,
            {[tostring(a2.requesteeId)] = a2.sourceUniverseId}
        )
    end

    v1[FriendRequestDeclined.name] = function(a1, a2)
        -- Line: 60
        -- upvalues: removeIdsFromRequestsStore (upval)
        -- types: a1: table
        return removeIdsFromRequestsStore(a1, a2.ids)
    end

    v1[friendsNetworking.DeclineAllFriendRequests.Succeeded.name] = function() -- Line: 65
        return {}
    end

    return createReducer(u28, v1)
end