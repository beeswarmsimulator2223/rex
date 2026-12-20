-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.PlayButtonLaunchChecks.useContextualParentalControlsUpsell
-- Decompile time: 23.65 ms

local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
require(GamePlayButton.PlayButtonTypes)

local FetchGamePlayButtonData = require(GamePlayButton.FetchGamePlayButtonData)
local PlayButtonUpsellBody = require(GamePlayButton.PlayButtonUpsellBody)
local Parent = GamePlayButton.Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local AppEventIngestService = require(Parent.RoactServiceTags).AppEventIngestService
local flaggedMutedError = require(Parent.Loggers).flaggedMutedError
local GameHydrationReact = require(Parent.GameHydrationReact)
local FetchUserSettingsAndOptions = require(Parent.GameDetailRodux).FetchUserSettingsAndOptions
local Dash = require(Parent.Dash)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local NavigateBack = require(Parent.NavigationRodux).Thunks.NavigateBack
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local OpenCloseOnlyInteractiveAlert = require(Parent.DiscoveryRouting).OpenCloseOnlyInteractiveAlert
local OpenPlayButtonUpsellDialog = require(Parent.DiscoveryRouting).OpenPlayButtonUpsellDialog
local CloseCentralOverlay = require(Parent.CentralOverlay).Thunks.CloseCentralOverlay
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local OpenAmpWizardContainer = require(Parent.AmpUpsell).OpenAmpWizardContainer
local AmpUpsell = require(Parent.AmpUpsell)
local authButtonClick = require(Parent.AuthAnalytics).Events.authButtonClick
local LoggingProtocol = require(Parent.LoggingProtocol)
local PlayabilityStatusEnum = require(Parent.DiscoveryTypes).PlayabilityStatusEnum
local unlockPlayIntent = require(Parent.DiscoveryAnalytics).Events.unlockPlayIntent
local delayedAmpWizardCompletionCallbackOverride = require(GamePlayButton.PlayButtonLaunchChecks.delayedAmpWizardCompletionCallbackOverride)
local u136 = game:DefineFastInt("UnknownUpsellErrorEventHundredthsPercent", 0)
local v1 = game:DefineFastString("LuaAppUpsellMaturityRatingToSettingMapping", "mild=NinePlus,moderate=ThirteenPlus,restricted=SeventeenPlus,unrated=ThirteenPlus")
local FFlagLuaAppParentUpsellPolicy = require(Parent.SharedFlags).FFlagLuaAppParentUpsellPolicy
local FFlagLuaAppPlayButtonAmpAgeCheckFlow = require(Parent.SharedFlags).FFlagLuaAppPlayButtonAmpAgeCheckFlow
local FStringLuaAppPlayButtonAgeCheckAmpFeatureName = require(Parent.SharedFlags).FStringLuaAppPlayButtonAgeCheckAmpFeatureName
local FStringLuaAppPlayButtonAgeCheckAmpNameSpace = require(Parent.SharedFlags).FStringLuaAppPlayButtonAgeCheckAmpNameSpace
local FFlagLuaAppVpcUpsellNamespace = require(Parent.SharedFlags).FFlagLuaAppVpcUpsellNamespace
local FStringLuaAppVpcSettingsChangeAmpNameSpace = require(Parent.SharedFlags).FStringLuaAppVpcSettingsChangeAmpNameSpace
local FStringLuaAppVpcAccountManagementAmpNameSpace = require(Parent.SharedFlags).FStringLuaAppVpcAccountManagementAmpNameSpace
local FFlagLuaAppParentApprovedExperiences = require(Parent.SharedFlags).FFlagLuaAppParentApprovedExperiences
local GetFFlagEnableAmpWizardVPCNavigationFix = require(Parent.AmpUpsell).GetFFlagEnableAmpWizardVPCNavigationFix
local FFlagEnablePlayButtonWizardVPCPrologue = require(GamePlayButton.Flags.FFlagEnablePlayButtonWizardVPCPrologue)
local FFlagLuaAppPlayButtonOdpEventUniverseId = require(GamePlayButton.Flags.FFlagLuaAppPlayButtonOdpEventUniverseId)
local FFlagLuaAppGameJoinVpcUseUfo = require(GamePlayButton.Flags.FFlagLuaAppGameJoinVpcUseUfo)
local FFlagLuaAppPlayButtonWizardCloseDelay = require(Parent.SharedFlags).FFlagLuaAppPlayButtonWizardCloseDelay
local FIntLuaAppPlayButtonWizardCloseDelayMs = require(Parent.SharedFlags).FIntLuaAppPlayButtonWizardCloseDelayMs

local function parseContentMaturityMappingString(a1) -- Line: 73; types: a1: string
    local v1

    if a1 == "" then
        return {}
    end

    local v2 = {}
    local v3 = string.split(a1, ",")
    local v4 = nil
    local v5 = nil

    for i, j in v3, v4, v5 do
        v1 = string.split(j, "=")

        if #v1 ~= 2 or v1[1] == "" or v1[2] == "" then
            error((("Invalid content maturity mapping string %*"):format(a1)))
        else
            v2[v1[1]] = v1[2]
        end
    end

    return v2
end

local u205 = (function(a1)
    -- Line: 94
    -- upvalues: parseContentMaturityMappingString (val), flaggedMutedError (val)
    -- types: a1: string
    local success, err = pcall(function() -- Line: 95; upvalues: parseContentMaturityMappingString (upval), a1 (val)
        return (parseContentMaturityMappingString(a1))
    end)

    if success then
        return err
    end

    flaggedMutedError("ExperienceParentalControlsUpsellContentMaturityMappingParsingError", (("Error parsing content maturity mapping string %*, error is: %*"):format(a1, err)))

    return {}
end)(v1)

return function(a1, a2, a3)
    -- Line: 115
    -- upvalues: useRoactService (val), RoactNetworking (val), AppEventIngestService (val), useDispatch (val)
    -- upvalues: FFlagLuaAppGameJoinVpcUseUfo (val), AmpUpsell (val), useSelector (val), GameHydrationReact (val)
    -- upvalues: useLocalization (val), FFlagLuaAppParentApprovedExperiences (val), React (val)
    -- upvalues: OpenAmpWizardContainer (val), FFlagLuaAppPlayButtonAmpAgeCheckFlow (val)
    -- upvalues: FFlagLuaAppVpcUpsellNamespace (val), FFlagLuaAppPlayButtonWizardCloseDelay (val)
    -- upvalues: FFlagEnablePlayButtonWizardVPCPrologue (val), AppPage (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateDown (val), OpenPlayButtonUpsellDialog (val)
    -- upvalues: OpenCloseOnlyInteractiveAlert (val), NavigateBack (val), CloseCentralOverlay (val)
    -- upvalues: FetchGamePlayButtonData (val), authButtonClick (val), PlayButtonUpsellBody (val)
    -- upvalues: FFlagLuaAppPlayButtonOdpEventUniverseId (val), FStringLuaAppVpcAccountManagementAmpNameSpace (val)
    -- upvalues: FStringLuaAppVpcSettingsChangeAmpNameSpace (val), GetFFlagEnableAmpWizardVPCNavigationFix (val)
    -- upvalues: unlockPlayIntent (val), PlayabilityStatusEnum (val), FFlagLuaAppParentUpsellPolicy (val)
    -- upvalues: useAppPolicy (val), FetchUserSettingsAndOptions (val), flaggedMutedError (val), u205 (val)
    -- upvalues: LoggingProtocol (val), u136 (val), Dash (val), FStringLuaAppPlayButtonAgeCheckAmpFeatureName (val)
    -- upvalues: FStringLuaAppPlayButtonAgeCheckAmpNameSpace (val), delayedAmpWizardCompletionCallbackOverride (val)
    -- upvalues: FIntLuaAppPlayButtonWizardCloseDelayMs (val)
    -- types: a1: string, a3: string?
    local v1
    local u5 = useRoactService(RoactNetworking)
    local u8 = useRoactService(AppEventIngestService)
    local u10 = useDispatch()
    local u15 = if not FFlagLuaAppGameJoinVpcUseUfo then nil else AmpUpsell.useVpcLauncher()
    local v2 = useSelector(function(a1_2) -- Line: 125; upvalues: a1 (val)
        local v1 = a1_2.AgeRecommendations[a1]

        if v1
            and v1.summary
            and v1.summary.ageRecommendation
            and v1.summary.ageRecommendation.contentMaturity then
            return v1.summary.ageRecommendation.contentMaturity
        end

        return nil
    end)
    local v3 = GameHydrationReact.useGameInfo(a1)
    local contentMaturity = v3 and v3.contentMaturity
    local u28 = v2 or contentMaturity
    local u37 = useLocalization({
        unplayableTitleText = "Feature.ExperienceDetails.RestrictedUnplayableModal.Label.Title",
        unplayableBodyText = "Feature.ExperienceDetails.RestrictedUnplayableModal.Label.Body",
        unplayableButtonText = "Feature.ExperienceDetails.RestrictedUnplayableModal.Action.Ok",
        askYourParentTitleText = "Feature.ExperienceDetails.AskYourParentModal.Label.Title",
        askYourParentBodyText = "Feature.ExperienceDetails.AskYourParentModal.Label.Body",
        askYourParentActionButtonText = "Feature.ExperienceDetails.AskYourParentModal.Action.AskNow",
        askYourParentCancelButtonText = "Feature.ExperienceDetails.AskYourParentModal.Action.Cancel",
        consoleSelfUpdateSettingTitleText = "Feature.ExperienceDetails.UpdateMaturitySettingModal.Console.Label.Title",
        consoleSelfUpdateSettingBodyText = "Feature.ExperienceDetails.UpdateMaturitySettingModal.Console.Label.Body",
        consoleSelfUpdateSettingButtonText = "Feature.ExperienceDetails.UpdateMaturitySettingModal.Console.Action.Ok",
        askYourParentToAllowGameBodyText = if not FFlagLuaAppParentApprovedExperiences then
            nil
        else
            "Feature.ExperienceDetails.AskYourParentToAllowGameModal.Label.Body",
    })
    local v4 = {u10}
    local u46 = React.useCallback(
        function(a1, a2, a3, a4, a5, a6, a7, a8)
            -- Line: 162
            -- upvalues: u10 (val), OpenAmpWizardContainer (upval), FFlagLuaAppPlayButtonAmpAgeCheckFlow (upval)
            -- upvalues: FFlagLuaAppVpcUpsellNamespace (upval), FFlagLuaAppPlayButtonWizardCloseDelay (upval)
            -- upvalues: FFlagEnablePlayButtonWizardVPCPrologue (upval)
            u10(OpenAmpWizardContainer(a1, a2, a3, a4, if not FFlagLuaAppPlayButtonAmpAgeCheckFlow then nil else a5, if FFlagLuaAppPlayButtonAmpAgeCheckFlow then a6 else if not FFlagLuaAppVpcUpsellNamespace then nil else a6, nil, nil, if not FFlagLuaAppPlayButtonWizardCloseDelay then nil else a7, if not FFlagEnablePlayButtonWizardVPCPrologue then nil else if not a8 then nil else true, if not FFlagEnablePlayButtonWizardVPCPrologue then nil else a8))
        end,
        v4
    )
    local v5 = {u10}
    local u52 = React.useCallback(
        function(a1, a2, a3, a4)
            -- Line: 192
            -- upvalues: AppPage (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u10 (val)
            -- upvalues: NavigateDown (upval)
            local v1 = {
                name = AppPage.AccountSettingsUpsell,
                extraProps = {
                    featureName = a1,
                    localizationStrings = a2,
                    onCloseModal = a3,
                    onCancelled = a4,
                },
            }

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1), true)
                return
            end

            u10(NavigateDown(v1, true))
        end,
        v5
    )
    local v6 = {u10}
    local u58 = React.useCallback(
        function(a1, a2, a3, a4, a5, a6, a7) -- Line: 212; upvalues: u10 (val), OpenPlayButtonUpsellDialog (upval)
            u10(OpenPlayButtonUpsellDialog(a1, a2, a3, a4, a5, a6, a7))
        end,
        v6
    )
    local v7 = {u10}
    local u64 = React.useCallback(
        function(a1, a2, a3, a4, a5) -- Line: 236; upvalues: u10 (val), OpenCloseOnlyInteractiveAlert (upval)
            u10(OpenCloseOnlyInteractiveAlert(a1, a2, a3, a4, a5))
        end,
        v7
    )
    local v8 = {u10}
    local u70 = React.useCallback(
        function()
            -- Line: 240
            -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u10 (val), NavigateBack (upval)
            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.back(true)
                return
            end

            u10(NavigateBack(true))
        end,
        v8
    )
    local v9 = {u10}
    local u76 = React.useCallback(
        function() -- Line: 248; upvalues: u10 (val), CloseCentralOverlay (upval)
            u10(CloseCentralOverlay())
        end,
        v9
    )
    local v10 = {u10, u5, a1}
    local u89 = React.useCallback(
        function() -- Line: 252; upvalues: u10 (val), FetchGamePlayButtonData (upval), u5 (val), a1 (val)
            u10(FetchGamePlayButtonData.Fetch(u5, a1, true))
        end,
        v10
    )
    local v11 = {u70, u89}
    local u96 = React.useCallback(
        function() -- Line: 256; upvalues: u70 (val), u89 (val)
            u70()
            u89()
        end,
        v11
    )
    local v12 = {u76, u89}
    local u103 = React.useCallback(
        function() -- Line: 263; upvalues: u76 (val), authButtonClick (upval), u89 (val)
            u76()
            authButtonClick("gameJoinContentMaturityLock", "cancelAskParent")
            u89()
        end,
        v12
    )
    local u126 = nil

    if FFlagEnablePlayButtonWizardVPCPrologue then
        local useCallback_10 = React.useCallback
        local v13 = {
            u37.askYourParentTitleText,
            u37.askYourParentActionButtonText,
            u37.askYourParentCancelButtonText,
            u103,
            if not FFlagLuaAppPlayButtonOdpEventUniverseId then nil else a1,
        }
        u126 = useCallback_10(
            function(a1_2)
                -- Line: 275
                -- upvalues: u37 (val), FFlagLuaAppGameJoinVpcUseUfo (upval), FFlagLuaAppVpcUpsellNamespace (upval)
                -- upvalues: React (upval), PlayButtonUpsellBody (upval), u103 (val), authButtonClick (upval)
                -- upvalues: FFlagLuaAppPlayButtonOdpEventUniverseId (upval), a1 (val)
                -- types: a1_2: string
                local v1 = {}
                local v2 = {
                    cancelFirst = true,
                    dialogSize = "Medium",
                    hasBackdrop = true,
                    onCloseCancels = true,
                    titleText = u37.askYourParentTitleText,
                }
                v2.bodyText = if FFlagLuaAppGameJoinVpcUseUfo then
                    a1_2
                else
                    if not FFlagLuaAppVpcUpsellNamespace then nil else a1_2
                v2.bodyContent = React.createElement(
                    PlayButtonUpsellBody,
                    {bodyText = a1_2, onCloseModal = u103}
                )
                v2.confirmText = u37.askYourParentActionButtonText
                v2.cancelText = u37.askYourParentCancelButtonText
                v1.config = v2

                function v1.onConfirm() -- Line: 294; upvalues: authButtonClick (upval)
                    authButtonClick("gameJoinContentMaturityLock", "askParent")
                end

                function v1.onCancel() -- Line: 297; upvalues: authButtonClick (upval)
                    authButtonClick("gameJoinContentMaturityLock", "cancelAskParent")
                end

                v1.odpEventUniverseId = if not FFlagLuaAppPlayButtonOdpEventUniverseId then nil else a1

                return v1
            end,
            v13
        )
    end

    local u224 = React.useCallback(
        function(a1_2, a2)
            -- Line: 315
            -- upvalues: u76 (val), FFlagEnablePlayButtonWizardVPCPrologue (upval), authButtonClick (upval)
            -- upvalues: FFlagLuaAppParentApprovedExperiences (upval), FFlagLuaAppVpcUpsellNamespace (upval)
            -- upvalues: FStringLuaAppVpcAccountManagementAmpNameSpace (upval)
            -- upvalues: FStringLuaAppVpcSettingsChangeAmpNameSpace (upval), a1 (val)
            -- upvalues: GetFFlagEnableAmpWizardVPCNavigationFix (upval), u89 (val), u70 (val), u15 (val), u46 (val)
            -- types: a1_2: string?
            u76()

            if not FFlagEnablePlayButtonWizardVPCPrologue then
                authButtonClick("gameJoinContentMaturityLock", "askParent")
            end

            local v1 = FFlagLuaAppParentApprovedExperiences
            local v2 = if not v1 then "CanChangeSetting" else "CanApproveExperience"
            local v3 = if FFlagLuaAppVpcUpsellNamespace then
                if not v1 then
                    FStringLuaAppVpcSettingsChangeAmpNameSpace
                else
                    FStringLuaAppVpcAccountManagementAmpNameSpace
            else
                nil
            local v4 = if not v1 then
                {contentAgeRestriction = a1_2}
            else
                {experienceManagementAction = "Approve", universeId = a1}
            local v5 = if not GetFFlagEnableAmpWizardVPCNavigationFix() then u70 else u89
            local v6 = if not FFlagEnablePlayButtonWizardVPCPrologue then nil else a2

            if u15 then
                u15({
                    request = {
                        requestType = if not v1 then "UpdateUserSetting" else "ManageExperience",
                        requestDetails = v4,
                    },
                    legacy = {
                        entryPointEventCtx = "gameJoinContentMaturityLock",
                        featureName = v2,
                        nameSpace = v3,
                        recourseData = v4,
                        completionCallback = v5,
                        usePrologue = if not v6 then nil else true,
                        prologueOptions = v6,
                    },
                    onComplete = u89,
                })
                return
            end

            u46(v2, v5, v4, "gameJoinContentMaturityLock", nil, v3, nil, v6)
        end,
        {
            u46,
            if not GetFFlagEnableAmpWizardVPCNavigationFix() then nil else u89,
            if GetFFlagEnableAmpWizardVPCNavigationFix() then nil else u70,
            u76,
            u15,
            if not FFlagLuaAppGameJoinVpcUseUfo then nil else u89,
            if FFlagLuaAppParentApprovedExperiences then
                a1
            else
                if not FFlagEnablePlayButtonWizardVPCPrologue then
                    nil
                else
                    if not FFlagLuaAppPlayButtonOdpEventUniverseId then nil else a1,
        }
    )
    local v14 = {u8, a1, a3}
    local u256 = React.useCallback(
        function(a1_2, a2)
            -- Line: 385
            -- upvalues: unlockPlayIntent (upval), u8 (val), a1 (val), FFlagLuaAppParentApprovedExperiences (upval)
            -- upvalues: PlayabilityStatusEnum (upval), a3 (val)
            -- types: a1_2: string, a2: string?
            unlockPlayIntent(
                u8,
                {
                    universeId = a1,
                    upsellName = a1_2,
                    playabilityStatus = FFlagLuaAppParentApprovedExperiences and a2
                        or PlayabilityStatusEnum.ContextualPlayabilityAgeRecommendationParentalControls,
                    pageName = a3,
                }
            )
        end,
        v14
    )
    local u262 = nil

    if FFlagLuaAppParentUpsellPolicy then
        u262 = useAppPolicy(function(a1) -- Line: 398
            return a1.getShouldShowVpcPlayButtonUpsells()
        end)
    end

    local u265 = useAppPolicy(function(a1) -- Line: 403
        return a1.getWebViewSupport()
    end)
    local v15 = nil

    if FFlagLuaAppParentApprovedExperiences then
        local useCallback_13 = React.useCallback
        v1 = {}
        local v16 = u262
        local askYourParentTitleText_2 = u37.askYourParentTitleText
        local askYourParentToAllowGameBodyText = u37.askYourParentToAllowGameBodyText
        local askYourParentActionButtonText_2 = u37.askYourParentActionButtonText
        local askYourParentCancelButtonText_2 = u37.askYourParentCancelButtonText
        v1[1] = u58
        v1[2] = u224
        v1[3] = u103
        v1[4] = u256
        v1[5] = a2
        v1[6] = v16
        v1[7] = askYourParentTitleText_2
        v1[8] = askYourParentToAllowGameBodyText
        v1[9] = askYourParentActionButtonText_2
        v1[10] = askYourParentCancelButtonText_2
        v1[11] = if not FFlagEnablePlayButtonWizardVPCPrologue then nil else u126
        v15 = useCallback_13(
            function(a1)
                -- Line: 409
                -- upvalues: FFlagLuaAppParentUpsellPolicy (upval), u262 (ref), a2 (val), u256 (val)
                -- upvalues: PlayabilityStatusEnum (upval), FFlagEnablePlayButtonWizardVPCPrologue (upval), u224 (val)
                -- upvalues: u126 (ref), u37 (val), u58 (val), u103 (val)
                if FFlagLuaAppParentUpsellPolicy and not u262 then
                    a2(a1)
                    u256("GameLaunch", PlayabilityStatusEnum.ContextualPlayabilityRequireParentApproval)

                    return
                end

                if not FFlagEnablePlayButtonWizardVPCPrologue then
                    u58(u37.askYourParentTitleText, u37.askYourParentToAllowGameBodyText, u37.askYourParentActionButtonText, u37.askYourParentCancelButtonText, u224, u103, u103)
                else
                    u224(nil, u126(u37.askYourParentToAllowGameBodyText))
                end

                u256("ParentApprovedExperience", PlayabilityStatusEnum.ContextualPlayabilityRequireParentApproval)
            end,
            v1
        )
    end

    local useCallback_14 = React.useCallback
    v1 = {
        u5,
        a1,
        a2,
        u28,
        u10,
        u52,
        u46,
        u64,
        u58,
        u224,
        u96,
        u103,
        u76,
        if not FFlagLuaAppPlayButtonAmpAgeCheckFlow then nil else u89,
        u256,
        u37.unplayableTitleText,
        u37.unplayableBodyText,
        u37.unplayableButtonText,
        u37.askYourParentTitleText,
        u37.askYourParentBodyText,
        u37.askYourParentActionButtonText,
        u37.askYourParentCancelButtonText,
        u37.consoleSelfUpdateSettingTitleText,
        u37.consoleSelfUpdateSettingBodyText,
        u37.consoleSelfUpdateSettingButtonText,
        u262,
        u265,
        a3,
        if not FFlagEnablePlayButtonWizardVPCPrologue then nil else u126,
    }

    return (useCallback_14(
        function(a1_2)
            -- Line: 454
            -- upvalues: FFlagLuaAppParentUpsellPolicy (upval), u262 (ref), a2 (val), u256 (val)
            -- upvalues: FetchUserSettingsAndOptions (upval), u5 (val), u28 (val), flaggedMutedError (upval)
            -- upvalues: u205 (upval), LoggingProtocol (upval), u136 (upval), a1 (val), Dash (upval), u265 (val)
            -- upvalues: u64 (val), u37 (val), u76 (val), u52 (val), u96 (val)
            -- upvalues: FFlagEnablePlayButtonWizardVPCPrologue (upval), u224 (val), u126 (ref), u58 (val), u103 (val)
            -- upvalues: u46 (val), FFlagLuaAppPlayButtonAmpAgeCheckFlow (upval)
            -- upvalues: FStringLuaAppPlayButtonAgeCheckAmpFeatureName (upval), u89 (val), a3 (val)
            -- upvalues: FStringLuaAppPlayButtonAgeCheckAmpNameSpace (upval)
            -- upvalues: FFlagLuaAppPlayButtonWizardCloseDelay (upval)
            -- upvalues: delayedAmpWizardCompletionCallbackOverride (upval)
            -- upvalues: FIntLuaAppPlayButtonWizardCloseDelayMs (upval)
            if FFlagLuaAppParentUpsellPolicy and not u262 then
                a2(a1_2)
                u256("GameLaunch")

                return
            end

            ;(FetchUserSettingsAndOptions(u5)):andThen(
                function(a1_3)
                    -- Line: 463
                    -- upvalues: u28 (upval), flaggedMutedError (upval), a2 (upval), a1_2 (val), u256 (upval)
                    -- upvalues: u205 (upval), LoggingProtocol (upval), u136 (upval), a1 (upval), Dash (upval)
                    -- upvalues: u265 (upval), u64 (upval), u37 (upval), u76 (upval), u52 (upval), u96 (upval)
                    -- upvalues: FFlagEnablePlayButtonWizardVPCPrologue (upval), u224 (upval), u126 (upval), u58 (upval)
                    -- upvalues: u103 (upval), u46 (upval), FFlagLuaAppPlayButtonAmpAgeCheckFlow (upval)
                    -- upvalues: FStringLuaAppPlayButtonAgeCheckAmpFeatureName (upval), u89 (upval), a3 (upval)
                    -- upvalues: FStringLuaAppPlayButtonAgeCheckAmpNameSpace (upval)
                    -- upvalues: FFlagLuaAppPlayButtonWizardCloseDelay (upval)
                    -- upvalues: delayedAmpWizardCompletionCallbackOverride (upval)
                    -- upvalues: FIntLuaAppPlayButtonWizardCloseDelayMs (upval)
                    local contentAgeRestriction = a1_3.contentAgeRestriction

                    if contentAgeRestriction and u28 then
                        assert(u28, "Content maturity rating must be present to show correct upsell")

                        if not u205[u28] then
                            LoggingProtocol.default:logRobloxTelemetryEvent(
                                {
                                    eventName = "ExperienceParentalControlsUpsellUnexpectedContentMaturityRating",
                                    description = "Unexpected content maturity rating for Contextual Parental Controls upsell on play button click",
                                    backends = {LoggingProtocol.TelemetryBackends.Points},
                                    throttlingPercentage = u136,
                                    lastUpdated = {25, 8, 26},
                                },
                                {Enum.TelemetryStandardizedField.AddOsInfo},
                                {
                                    eventName = "ExperienceParentalControlsUpsellUnexpectedContentMaturityRating",
                                    contentMaturityRating = u28,
                                    universeId = a1,
                                }
                            )

                            a2(a1_2)
                            u256("GameLaunch")

                            return
                        end

                        local u38 = u205[u28]
                        local u43 = Dash.find(
                            contentAgeRestriction.options,
                            function(a1) -- Line: 506; upvalues: u38 (val)
                                local v1

                                if not a1 or not a1.option then
                                    v1 = false
                                else
                                    v1 = true

                                    if a1.option.optionValue ~= u38 then
                                        v1 = false
                                    end
                                end

                                return v1
                            end
                        )

                        if not u43 then
                            u64(u37.unplayableTitleText, u37.unplayableBodyText, u76, u37.unplayableButtonText, true)
                            u256("RestrictedUnplayableOptionNotFound")

                            return
                        end

                        local requirement = u43.requirement

                        if requirement ~= "SelfUpdateSetting" then
                            if requirement ~= "ParentalConsent" then
                                if requirement ~= "ContentAgeRestrictionVerification" then
                                    flaggedMutedError("ExperienceParentalControlsUnknownUpsellRequirement", (("Unknown requirement %* for ContentAgeRestriction option %* on play button click"):format(requirement, u43)))
                                    a2(a1_2)
                                else
                                    local v1 = u46
                                    local v2 = if not FFlagLuaAppPlayButtonAmpAgeCheckFlow then
                                        nil
                                    else
                                        if not a3 then
                                            "gameJoinContentMaturityLock"
                                        else
                                            ("gameJoinContentMaturityLock-%*"):format(a3)
                                    local v3 = if not FFlagLuaAppPlayButtonWizardCloseDelay then
                                        nil
                                    else
                                        delayedAmpWizardCompletionCallbackOverride(u89, FIntLuaAppPlayButtonWizardCloseDelayMs)

                                    v1(if not FFlagLuaAppPlayButtonAmpAgeCheckFlow then "ShouldNotPromptSeventeenPlusSettingVerifications" else FStringLuaAppPlayButtonAgeCheckAmpFeatureName, u89, nil, v2, nil, if not FFlagLuaAppPlayButtonAmpAgeCheckFlow then nil else FStringLuaAppPlayButtonAgeCheckAmpNameSpace, v3)
                                end
                            elseif not FFlagEnablePlayButtonWizardVPCPrologue then
                                u58(
                                    u37.askYourParentTitleText,
                                    u37.askYourParentBodyText,
                                    u37.askYourParentActionButtonText,
                                    u37.askYourParentCancelButtonText,
                                    function() -- Line: 543; upvalues: u224 (upval), u43 (val)
                                        u224(u43.option.optionValue)
                                    end,
                                    u103,
                                    u103
                                )
                            else
                                u224(u43.option.optionValue, u126(u37.askYourParentBodyText))
                            end
                        elseif u265 then
                            u52(
                                "gameJoinContentMaturityLock",
                                {
                                    title = "Feature.ExperienceDetails.UpdateMaturitySettingModal.Label.Title",
                                    message = "Feature.ExperienceDetails.UpdateMaturitySettingModal.Label.Body",
                                    buttonCancel = "Feature.ExperienceDetails.UpdateMaturitySettingModal.Action.Cancel",
                                    buttonSettings = "Feature.ExperienceDetails.UpdateMaturitySettingModal.Action.GoToSettings",
                                },
                                u96,
                                u96
                            )
                        else
                            u64(u37.consoleSelfUpdateSettingTitleText, u37.consoleSelfUpdateSettingBodyText, u76, u37.consoleSelfUpdateSettingButtonText, true)
                        end

                        u256(requirement or "GameLaunch")

                        return
                    end

                    flaggedMutedError("ExperienceParentalControlsUpsellUnknownContentMaturityRating", (("Unknown content maturity rating %* or age restriction setting %* for Contextual Parental Controls upsell on play button click"):format(u28, contentAgeRestriction)))
                    a2(a1_2)
                    u256("GameLaunch")
                end,
                function() -- Line: 596; upvalues: a2 (upval), a1_2 (val), u256 (upval)
                    a2(a1_2)
                    u256("GameLaunch")
                end
            )
        end,
        v1
    )), if not FFlagLuaAppParentApprovedExperiences then nil else v15
end