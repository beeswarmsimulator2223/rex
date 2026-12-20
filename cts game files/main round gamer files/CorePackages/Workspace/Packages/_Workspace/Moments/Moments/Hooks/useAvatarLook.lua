-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Hooks.useAvatarLook
-- Decompile time: 2.83 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local MomentsGetOutfitLookStore = require(Parent.DataHydration.MomentsGetOutfitLookStore)
local useSignalState = SignalsReact.useSignalState
local createComputed = Signals.createComputed
local u18 = {}
u18.data = createComputed(function() -- Line: 24
    return nil
end)
u18.status = createComputed(function() -- Line: 27
    return "NotReady"
end)

return function(a1)
    -- Line: 32
    -- upvalues: MomentsGetOutfitLookStore (val), u18 (val), useSignalState (val)
    -- types: a1: number?
    local v1
    local v2 = false

    if a1 ~= nil then
        v2 = a1 > 0
    end

    local v3 = useSignalState((if not v2 then u18 else MomentsGetOutfitLookStore(false).getAndFetchLookByOutfit(a1)).data)
    local v4 = useSignalState(v1.status)
    local look = if v3 == nil then nil else v3.look
    local v5 = if not v2 then
        "Unavailable"
    else
        if v4 == "Failed" then
            "Unavailable"
        else
            if v4 ~= "Ready" then
                if look == nil then "Loading" else "Ready"
            else
                if look ~= nil then if look == nil then "Loading" else "Ready" else "Unavailable"

    return {status = v5, look = if v5 ~= "Ready" then nil else look}
end