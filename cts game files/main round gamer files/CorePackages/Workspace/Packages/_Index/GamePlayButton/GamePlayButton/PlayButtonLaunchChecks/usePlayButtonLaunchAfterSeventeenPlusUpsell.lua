-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.PlayButtonLaunchChecks.usePlayButtonLaunchAfterSeventeenPlusUpsell
-- Decompile time: 8.82 ms

local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
require(GamePlayButton.PlayButtonTypes)

local GetFFlagLuaAppFetchPlayabilityKillSwitch = require(GamePlayButton.Flags.GetFFlagLuaAppFetchPlayabilityKillSwitch)
local FetchGamePlayButtonData = require(GamePlayButton.FetchGamePlayButtonData)
local Parent = GamePlayButton.Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local AppEventIngestService = require(Parent.RoactServiceTags).AppEventIngestService
local PlayabilityStatusEnum = require(Parent.DiscoveryTypes).PlayabilityStatusEnum

require(Parent.PlayabilityRodux)

local FetchGamePlayabilityAndProductInfo = require(Parent.GameDetailRodux).FetchGamePlayabilityAndProductInfo
local OpenAgeVerificationModal = require(Parent.VoiceChat).AgeVerificationOverlay.OpenAgeVerificationModal
local useContextualParentalControlsUpsell = require(GamePlayButton.PlayButtonLaunchChecks.useContextualParentalControlsUpsell)
local delayedAmpWizardCompletionCallbackOverride = require(GamePlayButton.PlayButtonLaunchChecks.delayedAmpWizardCompletionCallbackOverride)
local unlockPlayIntent = require(Parent.DiscoveryAnalytics).Events.unlockPlayIntent
local OpenAmpWizardContainer = require(Parent.AmpUpsell).OpenAmpWizardContainer
local FFlagLuaAppPlayButtonAmpAgeCheckFlow = require(Parent.SharedFlags).FFlagLuaAppPlayButtonAmpAgeCheckFlow
local FStringLuaAppPlayButtonAgeCheckAmpFeatureName = require(Parent.SharedFlags).FStringLuaAppPlayButtonAgeCheckAmpFeatureName
local FStringLuaAppPlayButtonAgeCheckAmpNameSpace = require(Parent.SharedFlags).FStringLuaAppPlayButtonAgeCheckAmpNameSpace
local FFlagLuaAppParentApprovedExperiences = require(Parent.SharedFlags).FFlagLuaAppParentApprovedExperiences
local FFlagLuaAppPlayButtonWizardCloseDelay = require(Parent.SharedFlags).FFlagLuaAppPlayButtonWizardCloseDelay
local FIntLuaAppPlayButtonWizardCloseDelayMs = require(Parent.SharedFlags).FIntLuaAppPlayButtonWizardCloseDelayMs
local u95 = if not FFlagLuaAppPlayButtonAmpAgeCheckFlow then nil else "gameJoinAgeCheckRequired"

return function(a1, a2, a3, a4)
    -- Line: 35
    -- upvalues: useRoactService (val), RoactNetworking (val), AppEventIngestService (val), useDispatch (val)
    -- upvalues: React (val), unlockPlayIntent (val), FFlagLuaAppParentApprovedExperiences (val)
    -- upvalues: useContextualParentalControlsUpsell (val), FFlagLuaAppPlayButtonAmpAgeCheckFlow (val)
    -- upvalues: FetchGamePlayButtonData (val), PlayabilityStatusEnum (val)
    -- upvalues: GetFFlagLuaAppFetchPlayabilityKillSwitch (val), FetchGamePlayabilityAndProductInfo (val)
    -- upvalues: OpenAmpWizardContainer (val), FStringLuaAppPlayButtonAgeCheckAmpFeatureName (val), u95 (val)
    -- upvalues: FStringLuaAppPlayButtonAgeCheckAmpNameSpace (val), FFlagLuaAppPlayButtonWizardCloseDelay (val)
    -- upvalues: delayedAmpWizardCompletionCallbackOverride (val), FIntLuaAppPlayButtonWizardCloseDelayMs (val)
    -- upvalues: OpenAgeVerificationModal (val)
    -- types: a4: string?
    local u37, v1
    local u6 = useRoactService(RoactNetworking)
    local u9 = useRoactService(AppEventIngestService)
    local u11 = useDispatch()
    local v2 = {u9, a2, a1, a4}
    local u20 = React.useCallback(
        function(a1_2) -- Line: 46; upvalues: unlockPlayIntent (upval), u9 (val), a2 (val), a1 (val), a4 (val)
            local v1 = unlockPlayIntent
            local v2 = {universeId = a2, upsellName = a1_2}
            v2.playabilityStatus = a1 and a1.playabilityStatus or nil
            v2.pageName = a4

            v1(u9, v2)
        end,
        v2
    )
    local u22 = nil

    if not FFlagLuaAppParentApprovedExperiences then
        u37 = useContextualParentalControlsUpsell(a2, a3, a4)
    else
        local v3, v4 = useContextualParentalControlsUpsell(a2, a3, a4)
        u37 = v3
        u22 = v4
    end

    local u51 = nil

    if FFlagLuaAppPlayButtonAmpAgeCheckFlow then
        v1 = {u11, u6, a2}
        u51 = React.useCallback(
            function() -- Line: 71; upvalues: u11 (val), FetchGamePlayButtonData (upval), u6 (val), a2 (val)
                u11(FetchGamePlayButtonData.Fetch(u6, a2, true))
            end,
            v1
        )
    end

    local useCallback_3 = React.useCallback
    v1 = {}
    local v5 = u37
    v1[1] = u6
    v1[2] = a2
    v1[3] = a1
    v1[4] = a3
    v1[5] = u20
    v1[6] = v5
    v1[7] = if not FFlagLuaAppParentApprovedExperiences then nil else u22
    v1[8] = if not FFlagLuaAppPlayButtonAmpAgeCheckFlow then nil else u51
    v1[9] = if not FFlagLuaAppPlayButtonAmpAgeCheckFlow then nil else u11
    v1[10] = a4

    return (useCallback_3(
        function(a1_2, a2_2)
            -- Line: 76
            -- upvalues: a1 (val), PlayabilityStatusEnum (upval), FFlagLuaAppPlayButtonAmpAgeCheckFlow (upval)
            -- upvalues: FFlagLuaAppParentApprovedExperiences (upval), GetFFlagLuaAppFetchPlayabilityKillSwitch (upval)
            -- upvalues: u11 (val), FetchGamePlayabilityAndProductInfo (upval), u6 (val), a2 (val)
            -- upvalues: OpenAmpWizardContainer (upval), FStringLuaAppPlayButtonAgeCheckAmpFeatureName (upval)
            -- upvalues: u51 (ref), a4 (val), u95 (upval), FStringLuaAppPlayButtonAgeCheckAmpNameSpace (upval)
            -- upvalues: FFlagLuaAppPlayButtonWizardCloseDelay (upval)
            -- upvalues: delayedAmpWizardCompletionCallbackOverride (upval)
            -- upvalues: FIntLuaAppPlayButtonWizardCloseDelayMs (upval), OpenAgeVerificationModal (upval), u20 (val)
            -- upvalues: u37 (ref), u22 (ref), a3 (val)
            -- types: a2_2: string?
            if not a1 then
                a3(a1_2, a2_2)
                return
            end

            local v1 = true

            if a1.playabilityStatus
                ~= PlayabilityStatusEnum.ContextualPlayabilityUnverifiedSeventeenPlusUser then
                v1 = true

                if a1.playabilityStatus
                    ~= PlayabilityStatusEnum.ContextualPlayabilityAgeRecommendationParentalControls then
                    if not FFlagLuaAppPlayButtonAmpAgeCheckFlow then
                        v1 = FFlagLuaAppParentApprovedExperiences
                            and a1.playabilityStatus
                                == PlayabilityStatusEnum.ContextualPlayabilityRequireParentApproval
                    else
                        v1 = true

                        if a1.playabilityStatus
                            ~= PlayabilityStatusEnum.ContextualPlayabilityAgeCheckRequired then
                            v1 = FFlagLuaAppParentApprovedExperiences
                                and a1.playabilityStatus
                                    == PlayabilityStatusEnum.ContextualPlayabilityRequireParentApproval
                        end
                    end
                end
            end

            if v1 and not GetFFlagLuaAppFetchPlayabilityKillSwitch() then
                local v2 = a2
                ;((u11((FetchGamePlayabilityAndProductInfo.Fetch(u6, v2)))):andThen(function(a1)
                    -- Line: 90
                    -- upvalues: PlayabilityStatusEnum (upval), FFlagLuaAppPlayButtonAmpAgeCheckFlow (upval)
                    -- upvalues: u11 (upval), OpenAmpWizardContainer (upval)
                    -- upvalues: FStringLuaAppPlayButtonAgeCheckAmpFeatureName (upval), u51 (upval), a4 (upval)
                    -- upvalues: u95 (upval), FStringLuaAppPlayButtonAgeCheckAmpNameSpace (upval)
                    -- upvalues: FFlagLuaAppPlayButtonWizardCloseDelay (upval)
                    -- upvalues: delayedAmpWizardCompletionCallbackOverride (upval)
                    -- upvalues: FIntLuaAppPlayButtonWizardCloseDelayMs (upval), OpenAgeVerificationModal (upval)
                    -- upvalues: a2 (upval), u20 (upval), u37 (upval), FFlagLuaAppParentApprovedExperiences (upval)
                    -- upvalues: u22 (upval), a1_2 (val), a2_2 (val), a3 (upval)
                    local v1 = true

                    if a1 ~= PlayabilityStatusEnum.ContextualPlayabilityUnverifiedSeventeenPlusUser then
                        v1 = FFlagLuaAppPlayButtonAmpAgeCheckFlow
                            and a1 == PlayabilityStatusEnum.ContextualPlayabilityAgeCheckRequired
                    end

                    if v1 then
                        if not FFlagLuaAppPlayButtonAmpAgeCheckFlow then
                            u11(OpenAgeVerificationModal(a2))
                        else
                            local v2 = u11
                            local v3 = if not a4 then u95 else ("%*-%*"):format(u95, a4)
                            local v4 = if not FFlagLuaAppPlayButtonWizardCloseDelay then
                                nil
                            else
                                delayedAmpWizardCompletionCallbackOverride(u51, FIntLuaAppPlayButtonWizardCloseDelayMs)

                            v2(OpenAmpWizardContainer(FStringLuaAppPlayButtonAgeCheckAmpFeatureName, u51, nil, v3, nil, FStringLuaAppPlayButtonAgeCheckAmpNameSpace, nil, nil, v4))
                        end

                        u20(if not FFlagLuaAppPlayButtonAmpAgeCheckFlow then "AgeVerificationUnverifiedSeventeenPlusUser" else "AgeCheckRequired")

                        return
                    end

                    if a1 == PlayabilityStatusEnum.ContextualPlayabilityAgeRecommendationParentalControls then
                        u37()
                        return
                    end

                    if FFlagLuaAppParentApprovedExperiences
                        and a1 == PlayabilityStatusEnum.ContextualPlayabilityRequireParentApproval then
                        u22(a1_2, a2_2)
                        return
                    end

                    a3(a1_2, a2_2)
                    u20("GameLaunch")
                end)):catch(function() -- Line: 148; upvalues: a3 (upval), a1_2 (val), a2_2 (val), u20 (upval)
                    a3(a1_2, a2_2)
                    u20("GameLaunch")
                end)

                return
            end

            a3(a1_2, a2_2)
        end,
        v1
    ))
end