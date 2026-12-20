-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IsLocalUserSoothsayerStore.IsLocalUserSoothsayerStore.GetIsLocalUserSoothsayerStore
-- Decompile time: 0.90 ms

local Parent = script:FindFirstAncestor("IsLocalUserSoothsayerStore").Parent
local Signals = require(Parent.Signals)
local SignalsUtils = require(Parent.SignalsUtils)

return Signals.createComputed(function() -- Line: 13; upvalues: SignalsUtils (val)
    local v1, u4 = SignalsUtils.createSessionScopedSignal(false)
    return {
        getIsLocalUserSoothsayer = v1,
        setIsLocalUserSoothsayer = function(a1) -- Line: 16; upvalues: u4 (val); types: a1: boolean
            u4(a1)
        end,
        reset = function() -- Line: 20; upvalues: u4 (val)
            u4(false)
        end,
    }
end)