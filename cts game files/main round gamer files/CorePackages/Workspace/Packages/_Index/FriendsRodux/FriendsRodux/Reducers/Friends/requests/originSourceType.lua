-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Reducers.Friends.requests.originSourceType
-- Decompile time: 1.61 ms

local Parent = script:FindFirstAncestor("FriendsRodux").Parent
local Rodux = require(Parent.Rodux)
local Parent_5 = script.Parent.Parent.Parent.Parent
local getDeepValue = require(Parent_5.getDeepValue)
local llama = require(Parent.llama)
local u20 = {}

return function(a1) -- Line: 11; upvalues: Rodux (val), u20 (val), llama (val), getDeepValue (val)
    local friendsNetworking = a1.friendsNetworking
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[friendsNetworking.GetFriendRequests.Succeeded.name] = function(a1, a2)
        -- Line: 15
        -- upvalues: llama (upval), getDeepValue (upval)
        return (llama.Dictionary.map(
            a2.responseBody.data,
            function(a1) -- Line: 17; upvalues: getDeepValue (upval)
                return (getDeepValue(a1, "friendRequest.originSourceType")), (tostring(a1.id))
            end
        ))
    end

    return createReducer(u20, v1)
end