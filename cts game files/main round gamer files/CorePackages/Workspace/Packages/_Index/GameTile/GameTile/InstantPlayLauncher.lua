-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.InstantPlayLauncher
-- Decompile time: 3.06 ms

local Parent = script:FindFirstAncestor("GameTile").Parent
local React = require(Parent.React)
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local AppSessionService = require(Parent.RoactServiceTags).AppSessionService
local GamePlayButton = require(Parent.GamePlayButton)
local PlayButtonStates = GamePlayButton.PlayButtonStates
local usePlayButtonState = GamePlayButton.usePlayButtonState
local useOnPlayButtonCallback = GamePlayButton.useOnPlayButtonCallback
local RobloxAppSessionization = require(Parent.RobloxAppSessionization)
local SetGamePlaySession = RobloxAppSessionization.SetGamePlaySession
local SessionType = RobloxAppSessionization.SessionType

return function(a1)
    -- Line: 30
    -- upvalues: useRoactService (val), RoactNetworking (val), AppSessionService (val), usePlayButtonState (val)
    -- upvalues: React (val), useOnPlayButtonCallback (val), PlayButtonStates (val), SetGamePlaySession (val)
    -- upvalues: SessionType (val)
    -- types: a1: table
    local v1 = useRoactService(RoactNetworking)
    local u6 = useRoactService(AppSessionService)
    local u12 = usePlayButtonState(v1, a1.universeId, nil, true)
    local u16 = React.useRef(false)
    local useMemo = React.useMemo
    local v2 = {a1.launchData}
    local u31 = useOnPlayButtonCallback(
        a1.universeId,
        a1.referralSource,
        a1.eventContext,
        nil,
        a1.launchSource,
        useMemo(
            function() -- Line: 36; upvalues: a1 (val)
                return {launchData = a1.launchData}
            end,
            v2
        ),
        a1.placeId
    )
    local useEffect = React.useEffect
    local v3 = {
        u31,
        u12.playButtonState,
        u6,
        a1.openGameDetails,
        a1.onLaunchAttemptCompleted,
        a1.reportExperienceLaunched,
    }

    useEffect(
        function()
            -- Line: 53
            -- upvalues: u16 (val), u12 (val), PlayButtonStates (upval), SetGamePlaySession (upval), u6 (val)
            -- upvalues: SessionType (upval), u31 (val), a1 (val)
            if not u16.current and u12.playButtonState ~= PlayButtonStates.Loading then
                u16.current = true

                if u12.playButtonState ~= PlayButtonStates.Playable then
                    a1.openGameDetails()
                else
                    SetGamePlaySession(u6, SessionType.StructuralIdentifier.GamePlayFromInstantPlay, true)
                    u31(u12.playButtonState, a1.reportExperienceLaunched)
                end

                a1.onLaunchAttemptCompleted()
            end
        end,
        v3
    )

    return nil
end