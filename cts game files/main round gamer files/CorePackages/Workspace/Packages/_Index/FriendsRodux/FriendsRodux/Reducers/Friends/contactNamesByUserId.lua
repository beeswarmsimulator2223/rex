-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Reducers.Friends.contactNamesByUserId
-- Decompile time: 1.90 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)
local llama = require(Parent.llama)

require(Parent_2.roduxFriendsTypes)

local Actions = Parent_2.Actions
local FriendRequestCreated = require(Actions.FriendRequestCreated)
local u18 = {}

return function(a1) -- Line: 15; upvalues: Rodux (val), u18 (val), llama (val), FriendRequestCreated (val)
    local friendsNetworking = a1.friendsNetworking
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[friendsNetworking.GetFriendRequests.Succeeded.name] = function(a1, a2)
        -- Line: 19
        -- upvalues: llama (upval)
        -- types: a1: table
        local v1
        local v2 = {}

        for k, v in pairs(a2.responseBody.data) do
            v1 = tostring(v.id)
            v2[v1] = v.friendRequest.contactName
        end

        return llama.Dictionary.join(a1, v2)
    end

    v1[FriendRequestCreated.name] = function(a1, a2) -- Line: 33; upvalues: llama (upval); types: a1: table
        return llama.Dictionary.join(
            a1,
            {[(tostring(a2.requesteeId))] = a2.contactName}
        )
    end

    return createReducer(u18, v1)
end