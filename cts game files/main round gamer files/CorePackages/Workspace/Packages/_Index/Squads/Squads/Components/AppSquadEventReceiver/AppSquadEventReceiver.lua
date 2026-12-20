-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.AppSquadEventReceiver.AppSquadEventReceiver
-- Decompile time: 5.47 ms

local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local ExperienceService = require(Parent.ExperienceService).ExperienceService
local AppSquadTopBannerEventReceiver = require(script.Parent.AppSquadTopBannerEventReceiver)
local dependencies = require(Squads.dependencies)
local React = dependencies.React
local RoduxSquads = dependencies.RoduxSquads
local SquadEventReceiver = require(Parent.SquadsCore.SquadEventReceiver)
local GetSquadExperienceInviteStore = require(Parent.SquadsCore.Stores).GetSquadExperienceInviteStore
local useSignalState = require(Parent.SignalsReact).useSignalState
local useDispatch = dependencies.Hooks.useDispatch
local useSelector = dependencies.Hooks.useSelector
local useCanAccessParty = require(Squads.Hooks.useCanAccessParty)
local CurrentSquadUpdated = RoduxSquads.Actions.CurrentSquadUpdated
local FFlagUseSignalsForSquadExperienceInvite = dependencies.SharedFlags.FFlagUseSignalsForSquadExperienceInvite

return function(a1)
    -- Line: 22
    -- upvalues: useDispatch (val), React (val), FFlagUseSignalsForSquadExperienceInvite (val), useSignalState (val)
    -- upvalues: GetSquadExperienceInviteStore (val), useSelector (val), ExperienceService (val), RoduxSquads (val)
    -- upvalues: useCanAccessParty (val), CurrentSquadUpdated (val), AppSquadTopBannerEventReceiver (val)
    -- upvalues: SquadEventReceiver (val)
    local u2 = useDispatch()
    local v1 = React.useCallback(
        function(a1) -- Line: 25
            if a1.Squad and a1.Squad.Squad then
                return a1.Squad.Squad.currentExperienceInvite
            end

            return nil
        end,
        {}
    )
    local u17 = if not FFlagUseSignalsForSquadExperienceInvite then
        useSelector(v1)
    else
        useSignalState(GetSquadExperienceInviteStore(false).getCurrentExperienceInvite)
    local u25 = useSelector(
        (React.useCallback(
            function(a1) -- Line: 32
                if a1.Squad
                    and a1.Squad.Squad
                    and a1.Squad.Squad.currentSquadPersist then
                    return a1.Squad.Squad.currentSquadPersist.isPaused
                end

                return false
            end,
            {}
        ))
    )
    local v2 = {u2}

    React.useEffect(
        function() -- Line: 42; upvalues: ExperienceService (upval), RoduxSquads (upval), u2 (val)
            ExperienceService:RegisterForExperienceJoin(function()
                -- Line: 43
                -- upvalues: RoduxSquads (upval), u2 (upval)
                RoduxSquads.PersistManagers.currentSquadPersistManager.pause(u2)
            end)

            ExperienceService:RegisterForExperienceLeave(function()
                -- Line: 48
                -- upvalues: RoduxSquads (upval), u2 (upval)
                RoduxSquads.PersistManagers.currentSquadPersistManager.persistAndUpdateState(u2)
            end)
        end,
        v2
    )

    v2 = {u17, u25}
    React.useEffect(
        function()
            -- Line: 54
            -- upvalues: u17 (val), u25 (val), FFlagUseSignalsForSquadExperienceInvite (upval)
            -- upvalues: GetSquadExperienceInviteStore (upval), u2 (val), RoduxSquads (upval)
            if u17 and u25 then
                if FFlagUseSignalsForSquadExperienceInvite then
                    GetSquadExperienceInviteStore(false).currentExperienceInviteDismissed(u17.notification.notificationId)
                    return
                end

                u2(RoduxSquads.Actions.CurrentExperienceInviteDismissed(u17.notification.notificationId))
            end
        end,
        v2
    )

    local u42 = useCanAccessParty()
    local v3 = {u42}

    React.useEffect(
        function() -- Line: 76; upvalues: u42 (val), u2 (val), CurrentSquadUpdated (upval)
            if not u42 then
                u2(CurrentSquadUpdated(nil))
            end
        end,
        v3
    )

    local createElement = React.createElement
    local Fragment = React.Fragment
    local v4 = {appSquadTopBannerEventReceiver = React.createElement(AppSquadTopBannerEventReceiver)}
    v4.squadEventReceiver = if not u42 then
        nil
    else
        if u25 then nil else React.createElement(SquadEventReceiver)

    return createElement(Fragment, nil, v4)
end