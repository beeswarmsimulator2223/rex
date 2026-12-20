-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Hooks.usePinnedOutfitId
-- Decompile time: 3.80 ms

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

require(Parent.DataHydration)

local PinnedOutfitGetPinnedOutfitStore = require(Parent.DataHydration.PinnedOutfitGetPinnedOutfitStore)
local useSignalState = SignalsReact.useSignalState
local u22 = Signals.createComputed(function() -- Line: 19
    return nil
end)

return function(a1)
    -- Line: 23
    -- upvalues: useSignalState (val), PinnedOutfitGetPinnedOutfitStore (val), u22 (val)
    -- types: a1: string?
    local v1 = useSignalState(PinnedOutfitGetPinnedOutfitStore)
    local v2 = if not a1 then nil else v1.getAndFetchPinnedOutfit(a1)
    local v3 = useSignalState(if not v2 then u22 else v2.data)
    local v4 = useSignalState(if not v2 then u22 else v2.status)

    return if not v3 then nil else v3.outfitId, v4
end