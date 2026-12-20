-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Reducers.Friends.byUserId
-- Decompile time: 4.65 ms

local FriendsRodux = script:FindFirstAncestor("FriendsRodux")
local Parent = FriendsRodux.Parent
local Rodux = require(Parent.Rodux)
local llama = require(Parent.llama)
local Actions = FriendsRodux.Actions
local FriendshipCreated = require(Actions.FriendshipCreated)
local FriendshipDestroyed = require(Actions.FriendshipDestroyed)

require(FriendsRodux.roduxFriendsTypes)

local addUser = require(script.Parent.utils.addUser)
local removeUser = require(script.Parent.utils.removeUser)
local setFriendshipsInStore = require(script.Parent.utils.setFriendshipsInStore)
local removeTargetUserFriendshipInStore = require(script.Parent.utils.removeTargetUserFriendshipInStore)
local u46 = {}

return function(a1)
    -- Line: 19
    -- upvalues: Rodux (val), u46 (val), FriendshipCreated (val), llama (val), addUser (val), FriendshipDestroyed (val)
    -- upvalues: removeUser (val), setFriendshipsInStore (val), removeTargetUserFriendshipInStore (val)
    local friendsNetworking = a1.friendsNetworking
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[FriendshipCreated.name] = function(a1, a2) -- Line: 23; upvalues: llama (upval), addUser (upval)
        assert(type(a2.payload.userId1) == "string", "Expected userId1 to be a string")
        assert(type(a2.payload.userId2) == "string", "Expected userId2 to be a string")

        local join = llama.Dictionary.join
        local v1 = {}
        v1[a2.payload.userId1] = (addUser(a1[a2.payload.userId1], a2.payload.userId2))
        v1[a2.payload.userId2] = (addUser(a1[a2.payload.userId2], a2.payload.userId1))

        return join(a1, v1)
    end

    v1[FriendshipDestroyed.name] = function(a1, a2) -- Line: 33; upvalues: llama (upval), removeUser (upval)
        assert(type(a2.payload.userId1) == "string", "Expected userId1 to be a string")
        assert(type(a2.payload.userId2) == "string", "Expected userId2 to be a string")

        local join = llama.Dictionary.join
        local v1 = {}
        v1[a2.payload.userId1] = (removeUser(a1[a2.payload.userId1], a2.payload.userId2))
        v1[a2.payload.userId2] = (removeUser(a1[a2.payload.userId2], a2.payload.userId1))

        return join(a1, v1)
    end

    v1[friendsNetworking.GetFriendsFromUserId.Succeeded.name] = function(a1, a2)
        -- Line: 43
        -- upvalues: setFriendshipsInStore (upval)
        return setFriendshipsInStore(a1, a2)
    end

    v1[friendsNetworking.UnfriendTargetUserId.Succeeded.name] = function(a1, a2)
        -- Line: 50
        -- upvalues: removeTargetUserFriendshipInStore (upval)
        return removeTargetUserFriendshipInStore(a1, a2)
    end

    v1[friendsNetworking.AcceptFriendRequestFromUserId.Succeeded.name] = function(a1, a2)
        -- Line: 56
        -- upvalues: llama (upval), addUser (upval)
        local v1 = tostring(a2.ids[1])
        local v2 = tostring(a2.additionalData.currentUserId)
        local join = llama.Dictionary.join
        local v3 = {}
        v3[v1] = (addUser(a1[v1], v2))
        v3[v2] = (addUser(a1[v2], v1))

        return join(a1, v3)
    end

    return createReducer(u46, v1)
end