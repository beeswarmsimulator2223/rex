-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.HoldToPlay.HoldToPlay.HoldToPlayLoader
-- Decompile time: 1.71 ms

local Parent = script:FindFirstAncestor("HoldToPlay").Parent
local React = require(Parent.React)
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactServiceTags = require(Parent.RoactServiceTags)
local RoactNetworking = RoactServiceTags.RoactNetworking
local AppSessionService = RoactServiceTags.AppSessionService
local GamePlayButton = require(Parent.GamePlayButton)
local useOnPlayButtonCallback = GamePlayButton.useOnPlayButtonCallback
local usePlayButtonState = GamePlayButton.usePlayButtonState
local PlayButtonStates = GamePlayButton.PlayButtonStates
local RobloxAppSessionization = require(Parent.RobloxAppSessionization)
local SetGamePlaySession = RobloxAppSessionization.SetGamePlaySession
local SessionType = RobloxAppSessionization.SessionType
local HoldToPlayLauncher = (require(Parent.ExperienceAnalytics)).Constants.Context.HoldToPlayLauncher

return function(a1)
    -- Line: 33
    -- upvalues: useRoactService (val), RoactNetworking (val), AppSessionService (val), usePlayButtonState (val)
    -- upvalues: useOnPlayButtonCallback (val), HoldToPlayLauncher (val), React (val), SetGamePlaySession (val)
    -- upvalues: SessionType (val), PlayButtonStates (val)
    -- types: a1: table
    local v1 = useRoactService(RoactNetworking)
    local u6 = useRoactService(AppSessionService)
    local u10 = usePlayButtonState(v1, a1.universeId)
    local u17 = useOnPlayButtonCallback(a1.universeId, nil, HoldToPlayLauncher, nil, nil)
    local useEffect = React.useEffect
    local v2 = {
        a1.shouldAttemptLaunch,
        a1.onLaunched,
        u10.playButtonState,
        u6,
        a1.reportExperienceLaunched,
        u17,
    }

    useEffect(
        function()
            -- Line: 40
            -- upvalues: u10 (val), a1 (val), SetGamePlaySession (upval), u6 (val), SessionType (upval), u17 (val)
            -- upvalues: PlayButtonStates (upval)
            local playButtonState = u10.playButtonState

            if a1.shouldAttemptLaunch then
                SetGamePlaySession(u6, SessionType.StructuralIdentifier.GamePlayFromHoldToPlay, true)
                u17(playButtonState, a1.reportExperienceLaunched)

                if a1.onLaunched and playButtonState == PlayButtonStates.Playable then
                    a1.onLaunched()
                end
            end
        end,
        v2
    )

    return nil
end