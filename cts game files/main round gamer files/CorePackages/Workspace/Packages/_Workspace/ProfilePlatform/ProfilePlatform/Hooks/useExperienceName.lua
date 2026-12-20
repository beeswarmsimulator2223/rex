-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useExperienceName
-- Decompile time: 1.33 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local GameGetGameInfoStore = require(Parent.DataHydration.GameGetGameInfoStore)
local useSignalState = SignalsReact.useSignalState
local u20 = Signals.createComputed(function() -- Line: 21
    return nil
end)

return function(a1)
    -- Line: 25
    -- upvalues: GameGetGameInfoStore (val), u20 (val), useSignalState (val)
    -- types: a1: number?
    local v1 = if a1 == nil then nil else if a1 == 0 then nil else tostring(a1)
    local v2 = useSignalState(if v1 == nil then u20 else GameGetGameInfoStore(false).getAndFetchGameInfo(v1).data)

    if v2 ~= nil then
        return v2.name
    end

    return nil
end