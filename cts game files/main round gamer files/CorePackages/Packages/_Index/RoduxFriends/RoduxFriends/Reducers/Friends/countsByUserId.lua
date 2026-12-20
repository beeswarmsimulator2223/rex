-- Script path: game:GetService("CorePackages").Packages._Index.RoduxFriends.RoduxFriends.Reducers.Friends.countsByUserId
-- Decompile time: 3.56 ms

local RoduxFriends = script:FindFirstAncestor("RoduxFriends")
local Parent = RoduxFriends.Parent
local llama = require(Parent.llama)
local Actions = RoduxFriends.Actions
local FriendshipCreated = require(Actions.FriendshipCreated)
local FriendshipDestroyed = require(Actions.FriendshipDestroyed)
local addUser = require(script.Parent.utils.addUser)
local removeUser = require(script.Parent.utils.removeUser)
local setFriendshipsInStore = require(script.Parent.utils.setFriendshipsInStore)
local removeTargetUserFriendshipInStore = require(script.Parent.utils.removeTargetUserFriendshipInStore)
local countUserFriendsInStore = require(script.Parent.utils.countUserFriendsInStore)
local u46 = {byUserId = {}, countsByUserId = {}}

return function(a1)
    -- Line: 20
    -- upvalues: u46 (val), FriendshipCreated (val), llama (val), addUser (val), FriendshipDestroyed (val)
    -- upvalues: removeUser (val), setFriendshipsInStore (val), countUserFriendsInStore (val)
    -- upvalues: removeTargetUserFriendshipInStore (val)
    local friendsNetworking = a1.friendsNetworking
    return function(a1, a2)
        -- Line: 23
        -- upvalues: u46 (upval), FriendshipCreated (upval), llama (upval), addUser (upval), FriendshipDestroyed (upval)
        -- upvalues: removeUser (upval), friendsNetworking (val), setFriendshipsInStore (upval)
        -- upvalues: countUserFriendsInStore (upval), removeTargetUserFriendshipInStore (upval)
        local v1
        local v2 = a1 or u46

        if a2 and a2.type == FriendshipCreated.name then
            assert(type(a2.payload.userId1) == "string", "Expected userId1 to be a string")
            assert(type(a2.payload.userId2) == "string", "Expected userId2 to be a string")

            local join = llama.Dictionary.join
            local countsByUserId = v2.countsByUserId
            v1 = {}
            v1[a2.payload.userId1] = #addUser(v2.byUserId[a2.payload.userId1], a2.payload.userId2)
            v1[a2.payload.userId2] = #addUser(v2.byUserId[a2.payload.userId2], a2.payload.userId1)

            return join(countsByUserId, v1)
        end

        if a2 and a2.type == FriendshipDestroyed.name then
            assert(type(a2.payload.userId1) == "string", "Expected userId1 to be a string")
            assert(type(a2.payload.userId2) == "string", "Expected userId2 to be a string")

            local join_2 = llama.Dictionary.join
            local countsByUserId_2 = v2.countsByUserId
            v1 = {}
            v1[a2.payload.userId1] = #removeUser(v2.byUserId[a2.payload.userId1], a2.payload.userId2)
            v1[a2.payload.userId2] = #removeUser(v2.byUserId[a2.payload.userId2], a2.payload.userId1)

            return join_2(countsByUserId_2, v1)
        end

        if a2 and a2.type == friendsNetworking.GetFriendsFromUserId.Succeeded.name then
            return countUserFriendsInStore((setFriendshipsInStore(v2.byUserId, a2)))
        end

        if a2 and a2.type == friendsNetworking.UnfriendTargetUserId.Succeeded.name then
            return countUserFriendsInStore((removeTargetUserFriendshipInStore(a1.byUserId, a2)))
        end

        return v2.countsByUserId
    end
end