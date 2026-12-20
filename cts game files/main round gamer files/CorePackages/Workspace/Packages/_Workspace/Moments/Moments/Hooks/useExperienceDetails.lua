-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Hooks.useExperienceDetails
-- Decompile time: 2.13 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local GameGetGameInfoStore = require(Parent.DataHydration.GameGetGameInfoStore)
local FFlagMomentsServeEDPVideos = require(Parent.SharedFlags).FFlagMomentsServeEDPVideos
local useSignalState = SignalsReact.useSignalState
local u22 = {isCreatorVerified = false}
local u25 = Signals.createComputed(function() -- Line: 36
    return nil
end)

return function(a1)
    -- Line: 40
    -- upvalues: GameGetGameInfoStore (val), u25 (val), useSignalState (val), u22 (val)
    -- upvalues: FFlagMomentsServeEDPVideos (val)
    -- types: a1: number?
    local v1 = if not a1 then nil else if a1 == 0 then nil else tostring(a1)
    local v2 = useSignalState(if not v1 then u25 else GameGetGameInfoStore(false).getAndFetchGameInfo(v1).data)

    if v2 == nil then
        return u22
    end

    local creator = v2.creator
    local v3 = {name = v2.name}
    v3.creatorName = if not creator then nil else creator.name
    v3.isCreatorVerified = if not creator then false else creator.hasVerifiedBadge == true
    v3.rootPlaceId = if not FFlagMomentsServeEDPVideos then nil else tonumber(v2.rootPlaceId)

    return v3
end