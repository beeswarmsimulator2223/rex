-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.PlayButtonLaunchChecks.usePrivatePlaytestLaunchWithUpsell
-- Decompile time: 6.13 ms

local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local FetchGamePlayButtonData = require(GamePlayButton.FetchGamePlayButtonData)
local PlaytestUnlockUpsell = require(GamePlayButton.PlaytestUnlockUpsell)
local PlayButtonStates = require(GamePlayButton.PlayButtonStates)

require(GamePlayButton.PlayButtonTypes)

local delayedAmpWizardCompletionCallbackOverride = require(GamePlayButton.PlayButtonLaunchChecks.delayedAmpWizardCompletionCallbackOverride)
local Parent = GamePlayButton.Parent
local useUpdatePlaytestSettingsUpsell = require(Parent.BuildExperiencePlaytestLaunch.useUpdatePlaytestSettingsUpsell)
local useTrustedFriendsPlaytestUpsell = require(Parent.BuildExperiencePlaytestLaunch.useTrustedFriendsPlaytestUpsell)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useStore = RoactUtils.Hooks.RoactRodux.useStore
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local AppEventIngestService = require(Parent.RoactServiceTags).AppEventIngestService
local ApiFetchPlayabilityStatus = require(Parent.PlayabilityRodux).PlayabilityStatus.ApiFetchPlayabilityStatus
local OpenAmpWizardContainer = require(Parent.AmpUpsell).OpenAmpWizardContainer
local unlockPlayIntent = require(Parent.DiscoveryAnalytics).Events.unlockPlayIntent
local invalidPlayIntent = require(Parent.DiscoveryAnalytics).Events.invalidPlayIntent
local FStringLuaAppPlayButtonAgeCheckAmpFeatureName = require(Parent.SharedFlags).FStringLuaAppPlayButtonAgeCheckAmpFeatureName
local FStringLuaAppPlayButtonAgeCheckAmpNameSpace = require(Parent.SharedFlags).FStringLuaAppPlayButtonAgeCheckAmpNameSpace
local FFlagLuaAppPlayButtonWizardCloseDelay = require(Parent.SharedFlags).FFlagLuaAppPlayButtonWizardCloseDelay
local FIntLuaAppPlayButtonWizardCloseDelayMs = require(Parent.SharedFlags).FIntLuaAppPlayButtonWizardCloseDelayMs
local FFlagLuaAppPlaytestTrustedFriendsRefetchPlayability = (require(Parent.SharedFlags)).FFlagLuaAppPlaytestTrustedFriendsRefetchPlayability
local Type = PlaytestUnlockUpsell.Type

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 37
    -- upvalues: useRoactService (val), RoactNetworking (val), AppEventIngestService (val), useDispatch (val)
    -- upvalues: useStore (val), useUpdatePlaytestSettingsUpsell (val), React (val), FetchGamePlayButtonData (val)
    -- upvalues: useTrustedFriendsPlaytestUpsell (val), FFlagLuaAppPlaytestTrustedFriendsRefetchPlayability (val)
    -- upvalues: unlockPlayIntent (val), invalidPlayIntent (val), PlayButtonStates (val), OpenAmpWizardContainer (val)
    -- upvalues: FStringLuaAppPlayButtonAgeCheckAmpFeatureName (val), FStringLuaAppPlayButtonAgeCheckAmpNameSpace (val)
    -- upvalues: FFlagLuaAppPlayButtonWizardCloseDelay (val), delayedAmpWizardCompletionCallbackOverride (val)
    -- upvalues: FIntLuaAppPlayButtonWizardCloseDelayMs (val), PlaytestUnlockUpsell (val), Type (val)
    -- upvalues: ApiFetchPlayabilityStatus (val)
    -- types: a2: string, a4: string, a5: string?, a6: string?
    local u8 = useRoactService(RoactNetworking)
    local u11 = useRoactService(AppEventIngestService)
    local u13 = useDispatch()
    local u15 = useStore()
    local u17 = useUpdatePlaytestSettingsUpsell()
    local v1 = {u13, u8, a2}
    local u25 = React.useCallback(
        function() -- Line: 51; upvalues: u13 (val), FetchGamePlayButtonData (upval), u8 (val), a2 (val)
            u13(FetchGamePlayButtonData.Fetch(u8, a2, true))
        end,
        v1
    )
    local u34 = useTrustedFriendsPlaytestUpsell(a6, if not FFlagLuaAppPlaytestTrustedFriendsRefetchPlayability then nil else u25)
    local v2 = {u11, a2, a5}
    local u45 = React.useCallback(
        function(a1, a2_2)
            -- Line: 61
            -- upvalues: unlockPlayIntent (upval), u11 (val), a2 (val), a5 (val)
            -- types: a1: string, a2_2: string?
            unlockPlayIntent(
                u11,
                {universeId = a2, upsellName = a1, playabilityStatus = a2_2, pageName = a5}
            )
        end,
        v2
    )
    local v3 = {a4, a2}
    local u53 = React.useCallback(
        function(a1)
            -- Line: 76
            -- upvalues: invalidPlayIntent (upval), a4 (val), a2 (val), PlayButtonStates (upval)
            -- types: a1: string?
            invalidPlayIntent(
                a4,
                {
                    universeId = a2,
                    playButtonState = PlayButtonStates.Playtest,
                    playabilityStatus = a1 or "None",
                }
            )
        end,
        v3
    )
    local v4 = {u13, u25, a5, u45}
    local u64 = React.useCallback(
        function(a1)
            -- Line: 88
            -- upvalues: u13 (val), OpenAmpWizardContainer (upval)
            -- upvalues: FStringLuaAppPlayButtonAgeCheckAmpFeatureName (upval), u25 (val), a5 (val)
            -- upvalues: FStringLuaAppPlayButtonAgeCheckAmpNameSpace (upval)
            -- upvalues: FFlagLuaAppPlayButtonWizardCloseDelay (upval)
            -- upvalues: delayedAmpWizardCompletionCallbackOverride (upval)
            -- upvalues: FIntLuaAppPlayButtonWizardCloseDelayMs (upval), u45 (val)
            -- types: a1: string?
            local v1 = if not a5 then "gameJoinAgeCheckRequired" else ("gameJoinAgeCheckRequired-%*"):format(a5)
            local v2 = if not FFlagLuaAppPlayButtonWizardCloseDelay then
                nil
            else
                delayedAmpWizardCompletionCallbackOverride(u25, FIntLuaAppPlayButtonWizardCloseDelayMs)

            u13(OpenAmpWizardContainer(FStringLuaAppPlayButtonAgeCheckAmpFeatureName, u25, nil, v1, nil, FStringLuaAppPlayButtonAgeCheckAmpNameSpace, nil, nil, v2))
            u45("AgeCheckRequired", a1)
        end,
        v4
    )

    return (React.useCallback(
        function(a1_2, a2_2)
            -- Line: 119
            -- upvalues: a3 (val), u53 (val), PlaytestUnlockUpsell (upval), Type (upval), u64 (val), u17 (val)
            -- upvalues: u45 (val), u34 (val), u13 (val), ApiFetchPlayabilityStatus (upval), u8 (val), a2 (val)
            -- upvalues: u15 (val), a1 (val)
            -- types: a2_2: string?
            local function launchPrivatePlaytest() -- Line: 120; upvalues: a3 (upval), a1_2 (val), a2_2 (val)
                a3(a1_2, a2_2)
            end

            local function handlePrivatePlaytestInfo(a1)
                -- Line: 124
                -- upvalues: u53 (upval), a3 (upval), a1_2 (val), a2_2 (val), PlaytestUnlockUpsell (upval), Type (upval)
                -- upvalues: u64 (upval), u17 (upval), u45 (upval), u34 (upval)
                if a1 == nil then
                    u53(nil)
                    return
                end

                if a1.isPlayable then
                    a3(a1_2, a2_2)
                    return
                end

                local playabilityStatus = a1.playabilityStatus
                local v1 = PlaytestUnlockUpsell.getType(playabilityStatus)

                if v1 == Type.AgeVerification then
                    u64(playabilityStatus)
                    return
                end

                if v1 == Type.UpdatePlaytestSettings then
                    u17()
                    u45("UpdatePlaytestSettings", playabilityStatus)

                    return
                end

                if v1 ~= Type.TrustedFriends then
                    u53(playabilityStatus)
                    return
                end

                u34()
                u45("TrustedFriendRequired", playabilityStatus)
            end

            ;((u13(
                (ApiFetchPlayabilityStatus.Fetch(
                    u8,
                    {a2}
                ))
            )):andThen(function() -- Line: 151; upvalues: u15 (upval), a2 (upval), handlePrivatePlaytestInfo (val)
                local v1 = u15:getState().PlayabilityStatus[a2]
                handlePrivatePlaytestInfo(v1 and v1.privatePlaytestInfo or nil)
            end)):catch(function() -- Line: 157; upvalues: handlePrivatePlaytestInfo (val), a1 (upval)
                handlePrivatePlaytestInfo(a1 and a1.privatePlaytestInfo or nil)
            end)
        end,
        {u13, u8, a2, u15, a3, a1, u64, u17, u34, u45, u53}
    ))
end