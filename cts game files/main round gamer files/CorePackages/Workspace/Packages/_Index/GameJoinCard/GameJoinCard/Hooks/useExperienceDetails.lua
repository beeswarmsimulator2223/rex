-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Hooks.useExperienceDetails
-- Decompile time: 1.97 ms

local Parent = script:FindFirstAncestor("GameJoinCard").Parent
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local DataHydration = require(Parent.DataHydration)
local GameGetGameInfoStore = require(Parent.DataHydration.GameGetGameInfoStore)
local GameGetPlayabilityStore = require(Parent.DataHydration.GameGetPlayabilityStore)
local useSignalState = SignalsReact.useSignalState
local createComputed = Signals.createComputed
local DataStatus = DataHydration.DataStatus
local u28 = createComputed(function() -- Line: 34
    return nil
end)

return function(a1, a2)
    -- Line: 38
    -- upvalues: GameGetGameInfoStore (val), GameGetPlayabilityStore (val), useSignalState (val), u28 (val)
    -- upvalues: DataStatus (val)
    -- types: a1: string?, a2: boolean?
    local v1 = if a1 == "" then nil else a1
    local v2 = if not v1 then nil else GameGetGameInfoStore(false).getAndFetchGameInfo(v1)
    local v3 = if not v1 then
        nil
    else
        if a2 ~= true then nil else GameGetPlayabilityStore(false).getAndFetchPlayability(v1)
    local v4 = useSignalState(if not v2 then u28 else v2.data)
    local v5 = useSignalState(if not v2 then u28 else v2.status)
    local v6 = useSignalState(if not v3 then u28 else v3.data)
    local v7 = if not v4 then nil else if v4.isUnavailable == true then nil else v4

    return {
        name = if not v7 then nil else v7.name,
        isLoading = v5 == DataStatus.NotReady,
        rootPlaceId = if not v7 then nil else v7.rootPlaceId,
        playabilityStatus = if not v6 then nil else v6.playabilityStatus,
    }
end