-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Reducers.Friends.requests.byUserId
-- Decompile time: 3.58 ms

local Parent_2 = script.Parent.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)
local Actions = Parent_2.Actions
local FriendRequestCreated = require(Actions.FriendRequestCreated)
local FriendRequestDeclined = require(Actions.FriendRequestDeclined)
local FriendshipCreated = require(Actions.FriendshipCreated)
local removeIdsFromRequestsStore = require(Parent_2.Reducers.Friends.utils.removeIdsFromRequestsStore)

require(Parent_2.roduxFriendsTypes)

local llama = require(Parent.llama)
local u31 = {}

return function(a1)
    -- Line: 19
    -- upvalues: Rodux (val), u31 (val), removeIdsFromRequestsStore (val), llama (val), FriendRequestCreated (val)
    -- upvalues: FriendRequestDeclined (val), FriendshipCreated (val)
    local friendsNetworking = a1.friendsNetworking
    local networkingBlocking = a1.networkingBlocking
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[friendsNetworking.AcceptFriendRequestFromUserId.Succeeded.name] = function(a1, a2)
        -- Line: 24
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
        -- Line: 34
        -- upvalues: llama (upval)
        -- types: a1: table
        local v1 = {}

        for k, v in pairs(a2.responseBody.data) do
            v1[(tostring(v.id))] = true
        end

        return (llama.Dictionary.join(a1, v1))
    end

    v1[FriendRequestCreated.name] = function(a1, a2) -- Line: 49; upvalues: llama (upval); types: a1: table
        return llama.Dictionary.join(
            a1,
            {[(tostring(a2.requesteeId))] = true}
        )
    end

    v1[FriendRequestDeclined.name] = function(a1, a2)
        -- Line: 56
        -- upvalues: removeIdsFromRequestsStore (upval)
        -- types: a1: table
        return removeIdsFromRequestsStore(a1, a2.ids)
    end

    v1[FriendshipCreated.name] = function(a1, a2) -- Line: 61; upvalues: removeIdsFromRequestsStore (upval)
        assert(type(a2.payload.userId1) == "string", "Expected userId1 to be a string")
        assert(type(a2.payload.userId2) == "string", "Expected userId2 to be a string")

        return removeIdsFromRequestsStore(
            a1,
            {a2.payload.userId1, a2.payload.userId2}
        )
    end

    v1[friendsNetworking.DeclineAllFriendRequests.Succeeded.name] = function() -- Line: 67
        return {}
    end

    v1[networkingBlocking.BlockUserById.Succeeded.name] = function(a1, a2)
        -- Line: 71
        -- upvalues: removeIdsFromRequestsStore (upval)
        return removeIdsFromRequestsStore(
            a1,
            {(tostring(a2.namedIds.users))}
        )
    end

    return createReducer(u31, v1)
end