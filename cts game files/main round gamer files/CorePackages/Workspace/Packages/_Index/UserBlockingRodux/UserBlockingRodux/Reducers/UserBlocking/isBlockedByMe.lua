-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserBlockingRodux.UserBlockingRodux.Reducers.UserBlocking.isBlockedByMe
-- Decompile time: 1.98 ms

local Parent = script:FindFirstAncestor("UserBlockingRodux").Parent
local Rodux = require(Parent.Rodux)
local Cryo = require(Parent.Cryo)

return function(a1) -- Line: 9; upvalues: Rodux (val), Cryo (val)
    local userBlockingNetworking = a1.userBlockingNetworking
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[userBlockingNetworking.BlockUserById.Succeeded.name] = function(a1, a2) -- Line: 13; upvalues: Cryo (upval)
        return Cryo.Dictionary.join(
            a1,
            {[(tostring(a2.namedIds.users))] = true}
        )
    end

    v1[userBlockingNetworking.UnblockUserById.Succeeded.name] = function(a1, a2) -- Line: 19; upvalues: Cryo (upval)
        return Cryo.Dictionary.join(
            a1,
            {[(tostring(a2.namedIds.users))] = false}
        )
    end

    v1[userBlockingNetworking.IsBlockedById.Succeeded.name] = function(a1, a2) -- Line: 25; upvalues: Cryo (upval)
        return Cryo.Dictionary.join(
            a1,
            {[(tostring(a2.namedIds.users))] = a2.responseBody or false}
        )
    end

    return createReducer(
        {},
        v1
    )
end