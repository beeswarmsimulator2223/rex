-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Reducers.Friends.countsByUserId
-- Decompile time: 1.43 ms

local FriendsRodux = script:FindFirstAncestor("FriendsRodux")
local Parent = FriendsRodux.Parent
local Rodux = require(Parent.Rodux)
local Cryo = require(Parent.Cryo)

require(FriendsRodux.roduxFriendsTypes)

local u15 = {}

return function(a1) -- Line: 8; upvalues: Rodux (val), u15 (val), Cryo (val)
    local friendsNetworking = a1.friendsNetworking
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[friendsNetworking.GetFriendsCountFromUserId.Succeeded.name] = function(a1, a2)
        -- Line: 12
        -- upvalues: Cryo (upval)
        local v1 = tostring(a2.namedIds.users)
        local union = Cryo.Dictionary.union
        local v2 = {}
        v2[v1] = a2.responseBody.count

        return union(a1, v2)
    end

    return createReducer(u15, v1)
end