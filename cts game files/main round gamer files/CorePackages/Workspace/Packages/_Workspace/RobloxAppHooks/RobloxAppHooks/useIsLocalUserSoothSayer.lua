-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxAppHooks.RobloxAppHooks.useIsLocalUserSoothSayer
-- Decompile time: 2.27 ms

local Parent = script:FindFirstAncestor("RobloxAppHooks").Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useSignalState = require(Parent.SignalsReact).useSignalState
local FFlagUseSignalsForIsLocalUserSoothsayer = require(Parent.SharedFlags).FFlagUseSignalsForIsLocalUserSoothsayer
local GetIsLocalUserSoothsayerStore = if not FFlagUseSignalsForIsLocalUserSoothsayer then
    nil
else
    require(Parent.IsLocalUserSoothsayerStore).GetIsLocalUserSoothsayerStore

return function()
    -- Line: 11
    -- upvalues: FFlagUseSignalsForIsLocalUserSoothsayer (val), useSignalState (val)
    -- upvalues: GetIsLocalUserSoothsayerStore (val), useSelector (val)
    if FFlagUseSignalsForIsLocalUserSoothsayer then
        return useSignalState(GetIsLocalUserSoothsayerStore(false).getIsLocalUserSoothsayer)
    end

    return useSelector(function(a1) -- Line: 15
        return a1.IsLocalUserSoothsayer
    end)
end