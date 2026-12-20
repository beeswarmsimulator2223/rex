-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Reducers.Friends.requests.sentAt
-- Decompile time: 2.93 ms

local Parent_2 = script.Parent.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)

require(Parent_2.roduxFriendsTypes)

local Actions = Parent_2.Actions
local FriendRequestCreated = require(Actions.FriendRequestCreated)
local FriendRequestDeclined = require(Actions.FriendRequestDeclined)
local FriendshipCreated = require(Actions.FriendshipCreated)
local removeIdsFromRequestsStore = require(Parent_2.Reducers.Friends.utils.removeIdsFromRequestsStore)
local llama = require(Parent.llama)
local u31 = {}

return function(a1)
    -- Line: 19
    -- upvalues: Rodux (val), u31 (val), removeIdsFromRequestsStore (val), llama (val), FriendRequestCreated (val)
    -- upvalues: FriendRequestDeclined (val), FriendshipCreated (val)
    local friendsNetworking = a1.friendsNetworking
    local createReducer = Rodux.createReducer
    local v1 = u31
    local v2 = {}

    v2[friendsNetworking.AcceptFriendRequestFromUserId.Succeeded.name] = function(a1, a2)
        -- Line: 23
        -- upvalues: removeIdsFromRequestsStore (upval)
        -- types: a1: table
        return removeIdsFromRequestsStore(a1, a2.ids)
    end

    v2[friendsNetworking.DeclineFriendRequestFromUserId.Succeeded.name] = function(a1, a2)
        -- Line: 28
        -- upvalues: removeIdsFromRequestsStore (upval)
        -- types: a1: table
        return removeIdsFromRequestsStore(a1, a2.ids)
    end

    v2[friendsNetworking.GetFriendRequests.Succeeded.name] = function(a1, a2)
        -- Line: 33
        -- upvalues: llama (upval)
        -- types: a1: table
        local v1
        local v2 = {}

        for k, v in pairs(a2.responseBody.data) do
            v1 = tostring(v.id)
            v2[v1] = (DateTime.fromIsoDate(v.friendRequest.sentAt))
        end

        return llama.Dictionary.join(a1, v2)
    end

    v2[FriendRequestCreated.name] = function(a1, a2) -- Line: 47; upvalues: llama (upval); types: a1: table
        local v1 = tostring(a2.requesteeId)
        local sentAt = a2.sentAt
        local join = llama.Dictionary.join
        local v2 = {}
        v2[v1] = (DateTime.fromIsoDate(sentAt))

        return join(a1, v2)
    end

    v2[FriendRequestDeclined.name] = function(a1, a2)
        -- Line: 55
        -- upvalues: removeIdsFromRequestsStore (upval)
        -- types: a1: table
        return removeIdsFromRequestsStore(a1, a2.ids)
    end

    v2[FriendshipCreated.name] = function(a1, a2)
        -- Line: 60
        -- upvalues: removeIdsFromRequestsStore (upval)
        -- types: a1: table
        return removeIdsFromRequestsStore(
            a1,
            {a2.payload.userId1, a2.payload.userId2}
        )
    end

    v2[friendsNetworking.DeclineAllFriendRequests.Succeeded.name] = function() -- Line: 63; upvalues: u31 (upval)
        return u31
    end

    return createReducer(v1, v2)
end