-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Reducers.Friends.requests.isUnseen
-- Decompile time: 2.54 ms

local Parent_2 = script.Parent.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)
local Actions = Parent_2.Actions
local FriendRequestCreated = require(Actions.FriendRequestCreated)

require(Parent_2.roduxFriendsTypes)

local llama = require(Parent.llama)
local u19 = {}

return function(a1) -- Line: 15; upvalues: Rodux (val), u19 (val), llama (val), FriendRequestCreated (val)
    local friendsNetworking = a1.friendsNetworking
    local createReducer = Rodux.createReducer
    local v1 = u19
    local v2 = {}

    v2[friendsNetworking.GetFriendRequests.Succeeded.name] = function(a1, a2)
        -- Line: 19
        -- upvalues: llama (upval)
        -- types: a1: table
        local v1
        local v2 = {}

        for k, v in pairs(a2.responseBody.data) do
            v1 = tostring(v.id)
            v2[v1] = v.isUnseen
        end

        return (llama.Dictionary.join(a1, v2))
    end

    v2[FriendRequestCreated.name] = function(a1, a2) -- Line: 34; upvalues: llama (upval); types: a1: table
        return llama.Dictionary.join(
            a1,
            {[(tostring(a2.requesteeId))] = true}
        )
    end

    v2[friendsNetworking.ClearNewFriendRequests.Succeeded.name] = function(a1, a2)
        -- Line: 41
        -- upvalues: u19 (upval)
        -- types: a1: table
        return u19
    end

    return createReducer(v1, v2)
end