-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Hooks.useIsExperienceInvitePending
-- Decompile time: 5.36 ms

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local dependencies = require(Squads.dependencies)
local NetworkingSquads = dependencies.NetworkingSquads
local NetworkStatus = dependencies.RoduxNetworking.Enum.NetworkStatus
local useSelector = dependencies.Hooks.useSelector
local useSignalState = require(Parent.SignalsReact).useSignalState
local Hooks = require(Parent.SquadsCore.Hooks)
local useCurrentSquadId = Hooks.useCurrentSquadId
local useIsExperienceInviteRetryBlocked = Hooks.useIsExperienceInviteRetryBlocked
local GetSquadExperienceInviteStore = (require(Parent.SquadsCore.Stores)).GetSquadExperienceInviteStore
local FFlagUseSignalsForSquadExperienceInviteStatus = dependencies.SharedFlags.FFlagUseSignalsForSquadExperienceInviteStatus
local FFlagUseSignalsForSquadExperienceInvite = dependencies.SharedFlags.FFlagUseSignalsForSquadExperienceInvite

local function getCurrentSquadId(a1) -- Line: 20
    local Squad = a1.Squad and a1.Squad.Squad
    return Squad and Squad.currentSquad and Squad.currentSquad.squadId
end

local function selectHasCurrentSquadId(a1) -- Line: 25
    local Squad = a1.Squad and a1.Squad.Squad
    return (Squad and Squad.currentSquad and Squad.currentSquad.squadId) ~= nil
end

local function selectIsCreateExperienceInviteFetching(a1)
    -- Line: 29
    -- upvalues: NetworkingSquads (val), NetworkStatus (val)
    local Squad = a1.Squad and a1.Squad.Squad
    local currentSquad = Squad and Squad.currentSquad and Squad.currentSquad.squadId
    local v1 = false

    if currentSquad ~= nil then
        v1 = (NetworkingSquads.CreateExperienceInvite.getStatus(a1, currentSquad))
            == NetworkStatus.Fetching
    end

    return v1
end

local function selectHasInFlightOrExistingInvite(a1)
    -- Line: 35
    -- upvalues: NetworkingSquads (val), NetworkStatus (val)
    local Squad = a1.Squad and a1.Squad.Squad
    local currentSquad = Squad and Squad.currentSquad and Squad.currentSquad.squadId

    if not currentSquad then
        return false
    end

    local v1 = true

    if (NetworkingSquads.CreateExperienceInvite.getStatus(a1, currentSquad))
        ~= NetworkStatus.Fetching then
        v1 = a1.Squad.Squad.currentExperienceInvite ~= nil
    end

    return v1
end

return function()
    -- Line: 47
    -- upvalues: useCurrentSquadId (val), useIsExperienceInviteRetryBlocked (val)
    -- upvalues: FFlagUseSignalsForSquadExperienceInviteStatus (val), useSelector (val), selectHasCurrentSquadId (val)
    -- upvalues: FFlagUseSignalsForSquadExperienceInvite (val), selectIsCreateExperienceInviteFetching (val)
    -- upvalues: useSignalState (val), GetSquadExperienceInviteStore (val), selectHasInFlightOrExistingInvite (val)
    -- upvalues: NetworkingSquads (val), NetworkStatus (val)
    local v1, v2
    local v3 = useIsExperienceInviteRetryBlocked((useCurrentSquadId()))

    if not FFlagUseSignalsForSquadExperienceInviteStatus then
        return useSelector(function(a1) -- Line: 68; upvalues: NetworkingSquads (upval), NetworkStatus (upval)
            local Squad = a1.Squad and a1.Squad.Squad
            local currentSquad = Squad and Squad.currentSquad and Squad.currentSquad.squadId

            if not currentSquad then
                return false
            end

            if Squad and Squad.currentExperienceInviteStatus then
                return true
            end

            local v1 = NetworkingSquads.CreateExperienceInvite.getStatus(a1, currentSquad)
            local currentExperienceInvite = Squad and Squad.currentExperienceInvite

            if v1 ~= NetworkStatus.Fetching and not currentExperienceInvite then
                return false
            end

            return true
        end)
            or v3
    end

    local v4 = useSelector(selectHasCurrentSquadId)

    if not FFlagUseSignalsForSquadExperienceInvite then
        v1 = useSelector(selectHasInFlightOrExistingInvite)
    else
        v2 = useSelector(selectIsCreateExperienceInviteFetching)
        local v5 = useSignalState((GetSquadExperienceInviteStore(false)).getHasCurrentExperienceInvite)
        v1 = v2 or v5
    end

    v2 = useSignalState((GetSquadExperienceInviteStore(false)).getIsExperienceInvitePending)

    return if not v4 then v3 else v2 or v1 or v3
end