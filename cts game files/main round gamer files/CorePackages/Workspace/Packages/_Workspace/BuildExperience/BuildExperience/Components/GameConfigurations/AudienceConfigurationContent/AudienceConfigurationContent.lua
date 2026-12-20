-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.GameConfigurations.AudienceConfigurationContent.AudienceConfigurationContent
-- Decompile time: 42.50 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local useOpenWebView = require(Parent.WebViewUtils).useOpenWebView
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local ExperienceQuestionnaire = require(Parent.DataHydration.ExperienceQuestionnaire)
local UniverseActivation = require(Parent.DataHydration.UniverseActivation)
local UniverseConfiguration = require(Parent.DataHydration.UniverseConfiguration)
local ContentMaturityUtils = require(BuildExperience.utils.ContentMaturityUtils)
local GameConfigurationActions = require(BuildExperience.utils.GameConfigurationActions)
local formatError = require(BuildExperience.utils.formatError)
local refreshPublishEligibility = require(BuildExperience.utils.refreshPublishEligibility)
local refreshAdCampaignEligibility = require(BuildExperience.utils.refreshAdCampaignEligibility)
local FFlagEnableBuildAdPromotion = require(BuildExperience.Flags.FFlagEnableBuildAdPromotion)
local FFlagBuildExperienceActionOutcomeTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceActionOutcomeTelemetry)
local ConfigurationActionTelemetry = require(BuildExperience.Telemetry.ConfigurationActionTelemetry)
local debug = CreatorAgentChat.debug
local Action = ConfigurationActionTelemetry.Action
local FailureReason = ConfigurationActionTelemetry.FailureReason
local Stage = ConfigurationActionTelemetry.Stage
local Icon = Foundation.Icon
local List = Foundation.List
local Popover = Foundation.Popover
local RadioGroup = Foundation.RadioGroup
local Text = Foundation.Text
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local Radius = Foundation.Enums.Radius
local useScaledValue = Foundation.Hooks.useScaledValue
local useTokens = Foundation.Hooks.useTokens
local PrivacyType = UniverseConfiguration.PrivacyType
local u102 = {
    [PrivacyType.Private] = "Private",
    [PrivacyType.FriendsOnly] = "Friends",
    [PrivacyType.Public] = "Public",
}
local u114 = game:DefineFastInt("BuildExperienceAudienceTooltipMaxWidth", 220)

local function getSelectedAudience(a1)
    -- Line: 75
    -- upvalues: u102 (val), UniverseConfiguration (val)
    -- types: a1: table?
    if a1 ~= nil then
        return u102[UniverseConfiguration.getPrivacyTypeForAudiences(a1)]
    end

    return nil
end

local u116 = {
    Private = PrivacyType.Private,
    Friends = PrivacyType.FriendsOnly,
    Public = PrivacyType.Public,
}

local function getAudienceChangeParameters(a1, a2)
    -- Line: 87
    -- upvalues: UniverseConfiguration (val), u116 (val)
    -- types: a1: table?, a2: string
    local audiences = if a1 == nil then nil else a1.audiences
    return {
        fromAudience = if audiences == nil then
            "unknown"
        else
            UniverseConfiguration.getPrivacyTypeForAudiences(audiences),
        toAudience = u116[a2],
    }
end

local function isVisibilityAudience(a1) -- Line: 100; upvalues: UniverseActivation (val)
    local v1 = true

    if a1 ~= UniverseActivation.Audience.Public then
        v1 = a1 == UniverseActivation.Audience.Friends
    end

    return v1
end

local function getAudiencesForValue(a1, a2)
    -- Line: 104
    -- upvalues: UniverseActivation (val)
    -- types: a1: string, a2: table
    local v1
    local v2 = {}
    local v3 = nil
    local v4 = nil
    local v5 = a1

    for i, j in a2, v3, v4 do
        v1 = true

        if j ~= UniverseActivation.Audience.Public then
            v1 = j == UniverseActivation.Audience.Friends
        end

        if not v1 then
            table.insert(v2, j)
        end
    end

    if v5 == "Public" then
        table.insert(v2, UniverseActivation.Audience.Public)
        return v2
    end

    if v5 == "Friends" then
        table.insert(v2, UniverseActivation.Audience.Friends)
    end

    return v2
end

local function AudienceRow(a1)
    -- Line: 135
    -- upvalues: React (val), Icon (val), IconName (val), IconSize (val), View (val), List (val), RadioGroup (val)
    -- upvalues: InputSize (val)
    -- types: a1: table
    local useCallback = React.useCallback
    local v1 = {a1.onActivated, a1.value}
    local v2 = useCallback(
        function() -- Line: 136; upvalues: a1 (val)
            a1.onActivated(a1.value)
        end,
        v1
    )
    local v3 = ("%*-row-%*"):format(a1.testId, (string.lower(a1.value)))
    v1 = if not a1.isLocked then
        nil
    else
        React.createElement(
            Icon,
            {
                LayoutOrder = 1,
                tag = "auto-xy content-default",
                name = IconName.LockClosed,
                ref = a1.lockIconRef,
                size = IconSize.Small,
            }
        )
    local createElement_2 = React.createElement
    local v4 = {
        tag = "size-full-0 auto-y radius-medium",
        LayoutOrder = a1.LayoutOrder,
        onActivated = if not a1.isDisabled then v2 else nil,
        testId = ("%*-button"):format(v3),
    }
    local v5 = {}
    local createElement_3 = React.createElement
    local Item = List.Item
    local v6 = {LayoutOrder = a1.LayoutOrder, title = a1.title}
    local createElement_4 = React.createElement
    local v7 = {Lock = v1}
    local createElement_5 = React.createElement
    local Item_2 = RadioGroup.Item
    local v8 = {LayoutOrder = 2, label = ""}
    local isDisabled = a1.isDisabled or a1.isLocked
    v8.isDisabled = isDisabled
    v8.size = InputSize.Medium
    v8.testId = ("%*-radio"):format(v3)
    v8.value = a1.value
    v7.Radio = createElement_5(Item_2, v8)
    v6.trailing = createElement_4(
        View,
        {tag = "row align-y-center gap-medium auto-xy"},
        v7
    )
    v6.testId = v3
    v5.ListItem = createElement_3(Item, v6)

    return createElement_2(View, v4, v5)
end

local function getSelectedAudienceFromState(a1, a2, a3)
    -- Line: 210
    -- upvalues: u102 (val), UniverseConfiguration (val)
    -- types: a1: string?, a2: boolean
    if a1 ~= nil then
        return a1
    end

    if not a2 then
        return nil
    end

    local audiences = a3.audiences

    if audiences ~= nil then
        return u102[UniverseConfiguration.getPrivacyTypeForAudiences(audiences)]
    end

    return nil
end

local function getUniverseActivationStore(a1) -- Line: 222; upvalues: UniverseActivation (val)
    return UniverseActivation.getUniverseActivationStore(a1)
end

local function getQuestionnaireStore(a1) -- Line: 226; upvalues: ExperienceQuestionnaire (val)
    return ExperienceQuestionnaire.getExperienceQuestionnaireStore(a1)
end

local function getUniverseConfigurationStore(a1) -- Line: 230; upvalues: UniverseConfiguration (val)
    return UniverseConfiguration.getUniverseConfigurationStore(a1)
end

local function useAudienceStores()
    -- Line: 234
    -- upvalues: SignalsReact (val), getUniverseActivationStore (val), getQuestionnaireStore (val)
    -- upvalues: getUniverseConfigurationStore (val)
    return {
        universeActivationStore = SignalsReact.useSignalState(getUniverseActivationStore),
        questionnaireStore = SignalsReact.useSignalState(getQuestionnaireStore),
        universeConfigurationStore = SignalsReact.useSignalState(getUniverseConfigurationStore),
    }
end

local function useAudienceData(a1, a2, a3, a4)
    -- Line: 246
    -- upvalues: React (val), debug (val), formatError (val), SignalsReact (val), ContentMaturityUtils (val), u102 (val)
    -- upvalues: UniverseConfiguration (val)
    -- types: a1: number, a4: string?
    local v1, v2
    local v3 = {a1, a3}
    local v4 = React.useMemo(
        function() -- Line: 252; upvalues: a3 (val), a1 (val)
            return a3.getAndFetchConfiguration(a1)
        end,
        v3
    )
    local v5, u15 = React.useState(true)
    local v6 = {a3, a1}

    React.useEffect(
        function() -- Line: 258; upvalues: u15 (val), a3 (val), a1 (val), debug (upval), formatError (upval)
            local u0 = true
            u15(true)

            ;((a3.refreshConfiguration(a1)):catch(function(a1_2)
                -- Line: 263
                -- upvalues: debug (upval), formatError (upval), a1 (upval)
                debug.log(
                    "warn",
                    "AudienceConfigurationContent configuration refresh failed",
                    {errorMessage = formatError(a1_2), universeId = a1}
                )
            end)):finally(function() -- Line: 269; upvalues: u0 (ref), u15 (upval)
                if u0 then
                    u15(false)
                end
            end)

            return function() -- Line: 275; upvalues: u0 (ref)
                u0 = false
            end
        end,
        v6
    )

    local v7 = SignalsReact.useSignalState(v4.data)
    v6 = false

    if (SignalsReact.useSignalState(v4.status)) == "Ready" then
        v6 = v7 ~= nil
    end

    local v8 = {a2, a1}
    local v9 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 285; upvalues: a2 (val), a1 (val)
                return a2.getAndFetchEligibility(a1)
            end,
            v8
        )).status
    )
    v8 = true

    if v9 ~= "Ready" then
        v8 = v9 == "Failed"
    end

    local v10 = ContentMaturityUtils.isContentUnrated(a1)
    local v11 = ContentMaturityUtils.isSealBroken(a1)
    local v12 = {
        configurationData = v7,
        isAudiencesReady = v6,
        isConfigurationRefreshPending = v5,
        isEligibilityResolved = v8,
        isNonPrivateLocked = (if v10 then if not v11 then "PublishRequired" else "RatingRequired" else nil) ~= nil,
        lockReason = v1,
    }

    if a4 ~= nil then
        v2 = a4
    elseif not v6 then
        v2 = nil
    else
        local audiences = v7.audiences
        v2 = if audiences == nil then
            nil
        else
            u102[UniverseConfiguration.getPrivacyTypeForAudiences(audiences)]
    end

    v12.selectedAudience = v2

    return v12
end

local function useQuestionnaireHandler(a1, a2)
    -- Line: 311
    -- upvalues: useLocalization (val), LocalizationStrings (val), useOpenWebView (val), React (val)
    -- upvalues: refreshPublishEligibility (val), FFlagBuildExperienceActionOutcomeTelemetry (val)
    -- upvalues: ConfigurationActionTelemetry (val), Action (val), GameConfigurationActions (val)
    -- types: a1: number
    local creatorHub = useLocalization({creatorHub = LocalizationStrings.GAME_CONFIGURATION_CREATOR_HUB}).creatorHub
    local u9 = useOpenWebView()
    local v1 = {a2, a1}
    local u16 = React.useCallback(
        function() -- Line: 321; upvalues: refreshPublishEligibility (upval), a1 (val)
            refreshPublishEligibility(a1)
        end,
        v1
    )

    return React.useCallback(
        function(a1_2)
            -- Line: 327
            -- upvalues: FFlagBuildExperienceActionOutcomeTelemetry (upval), ConfigurationActionTelemetry (upval)
            -- upvalues: Action (upval), a1 (val), u9 (val), GameConfigurationActions (upval), creatorHub (val)
            -- upvalues: u16 (val)
            -- types: a1_2: table?
            if FFlagBuildExperienceActionOutcomeTelemetry then
                ConfigurationActionTelemetry.sendClick(
                    Action.UpdateRating,
                    {universeId = a1},
                    if a1_2 == nil then nil else a1_2.context
                )
            end

            u9(GameConfigurationActions.getExperienceQuestionnaireUrl(a1), creatorHub, u16)
        end,
        {creatorHub, u9, u16, a1}
    )
end

local function cancelEligibilityRecheck(a1) -- Line: 343; types: a1: table
    local current = a1.current
    a1.current = nil

    if current ~= nil then
        current:cancel()
    end
end

local function useAudienceController(a1)
    -- Line: 351
    -- upvalues: useAudienceStores (val), React (val), useAudienceData (val), useQuestionnaireHandler (val)
    -- upvalues: getAudiencesForValue (val), GameConfigurationActions (val)
    -- upvalues: FFlagBuildExperienceActionOutcomeTelemetry (val), ConfigurationActionTelemetry (val), Action (val)
    -- upvalues: UniverseConfiguration (val), u116 (val), FFlagEnableBuildAdPromotion (val)
    -- upvalues: refreshAdCampaignEligibility (val), debug (val), formatError (val), FailureReason (val), Stage (val)
    -- upvalues: ContentMaturityUtils (val)
    -- types: a1: number
    local u2 = useAudienceStores()
    local v1, u7 = React.useState(nil)
    local v2, u12 = React.useState(false)
    local u17 = React.useRef(nil)
    local u18 = u17
    local v3 = {u17, a1}

    React.useEffect(
        function() -- Line: 358; upvalues: u17 (val)
            return function() -- Line: 359; upvalues: u17 (upval)
                local v1 = u17
                local current = v1.current
                v1.current = nil

                if current ~= nil then
                    current:cancel()
                end
            end
        end,
        v3
    )

    local v4, u30 = React.useState(nil)
    v3 = React.useCallback(
        function() -- Line: 365; upvalues: u30 (val)
            u30(nil)
        end,
        {}
    )
    local v5 = useAudienceData(a1, u2.universeActivationStore, u2.universeConfigurationStore, v1)
    local v6 = useQuestionnaireHandler(a1, u2.questionnaireStore)
    local configurationData = v5.configurationData
    local isAudiencesReady = v5.isAudiencesReady
    local isConfigurationRefreshPending = v5.isConfigurationRefreshPending
    local isEligibilityResolved = v5.isEligibilityResolved
    local isNonPrivateLocked = v5.isNonPrivateLocked
    local u53 = not isAudiencesReady

    if not u53 then
        u53 = v2

        if not u53 then
            u53 = isConfigurationRefreshPending
        end
    end

    local useCallback_2 = React.useCallback
    local v7 = {
        configurationData,
        u18,
        u53,
        isEligibilityResolved,
        isNonPrivateLocked,
        u2.universeActivationStore,
        u2.universeConfigurationStore,
        a1,
    }

    return {
        handleAudienceActivated = useCallback_2(
            function(a1_2)
                -- Line: 380
                -- upvalues: u30 (val), u53 (val), getAudiencesForValue (upval), configurationData (val), u7 (val)
                -- upvalues: u12 (val), u2 (val), a1 (val), GameConfigurationActions (upval)
                -- upvalues: FFlagBuildExperienceActionOutcomeTelemetry (upval), ConfigurationActionTelemetry (upval)
                -- upvalues: Action (upval), UniverseConfiguration (upval), u116 (upval)
                -- upvalues: FFlagEnableBuildAdPromotion (upval), refreshAdCampaignEligibility (upval), debug (upval)
                -- upvalues: formatError (upval), FailureReason (upval), Stage (upval), isNonPrivateLocked (val)
                -- upvalues: u18 (ref), ContentMaturityUtils (upval)
                -- types: a1_2: string
                local function showLockedTooltip() -- Line: 381; upvalues: u30 (upval), a1_2 (val)
                    u30(function(a1) -- Line: 382; upvalues: a1_2 (upval)
                        if a1 == a1_2 then
                            return nil
                        end

                        return a1_2
                    end)
                end

                local function applyAudienceChange()
                    -- Line: 387
                    -- upvalues: u53 (upval), getAudiencesForValue (upval), a1_2 (val), configurationData (upval)
                    -- upvalues: u30 (upval), u7 (upval), u12 (upval), u2 (upval), a1 (upval)
                    -- upvalues: GameConfigurationActions (upval), FFlagBuildExperienceActionOutcomeTelemetry (upval)
                    -- upvalues: ConfigurationActionTelemetry (upval), Action (upval), UniverseConfiguration (upval)
                    -- upvalues: u116 (upval), FFlagEnableBuildAdPromotion (upval), refreshAdCampaignEligibility (upval)
                    -- upvalues: debug (upval), formatError (upval), FailureReason (upval), Stage (upval)
                    if u53 then
                        return
                    end

                    local v1 = getAudiencesForValue(a1_2, configurationData.audiences)
                    u30(nil)
                    u7(a1_2)
                    u12(true)

                    ;((u2.universeActivationStore.setAudiences(a1, v1)):andThen(function(a1_3)
                        -- Line: 403
                        -- upvalues: GameConfigurationActions (upval), a1 (upval)
                        -- upvalues: FFlagBuildExperienceActionOutcomeTelemetry (upval)
                        -- upvalues: ConfigurationActionTelemetry (upval), Action (upval), configurationData (upval)
                        -- upvalues: a1_2 (upval), UniverseConfiguration (upval), u116 (upval), u2 (upval)
                        -- upvalues: FFlagEnableBuildAdPromotion (upval), refreshAdCampaignEligibility (upval)
                        -- upvalues: debug (upval), formatError (upval), u7 (upval), u12 (upval)
                        GameConfigurationActions.updateCachedAudience(a1, a1_3.audiences)

                        if FFlagBuildExperienceActionOutcomeTelemetry then
                            local sendSuccess = ConfigurationActionTelemetry.sendSuccess
                            local AudienceChange = Action.AudienceChange
                            local v1 = configurationData
                            local v2 = a1_2
                            local audiences = if v1 == nil then nil else v1.audiences
                            local v3 = {
                                fromAudience = if audiences == nil then
                                    "unknown"
                                else
                                    UniverseConfiguration.getPrivacyTypeForAudiences(audiences),
                                toAudience = u116[v2],
                            }

                            sendSuccess(
                                AudienceChange,
                                {universeId = a1},
                                nil,
                                v3
                            )
                        end

                        local v4 = a1
                        ;(((u2.universeActivationStore.activate(v4)):andThen(function()
                            -- Line: 415
                            -- upvalues: FFlagEnableBuildAdPromotion (upval), refreshAdCampaignEligibility (upval)
                            -- upvalues: a1 (upval)
                            if FFlagEnableBuildAdPromotion then
                                refreshAdCampaignEligibility(a1)
                            end
                        end)):catch(function(a1_2)
                            -- Line: 422
                            -- upvalues: debug (upval), formatError (upval), a1 (upval), u7 (upval)
                            debug.log(
                                "warn",
                                "AudienceConfigurationContent activate after audience update failed",
                                {errorMessage = formatError(a1_2), universeId = a1}
                            )

                            u7(nil)
                        end)):finally(function() -- Line: 433; upvalues: u12 (upval)
                            u12(false)
                        end)
                    end)):catch(function(a1_3)
                        -- Line: 437
                        -- upvalues: debug (upval), formatError (upval), a1 (upval)
                        -- upvalues: FFlagBuildExperienceActionOutcomeTelemetry (upval)
                        -- upvalues: ConfigurationActionTelemetry (upval), Action (upval), FailureReason (upval)
                        -- upvalues: Stage (upval), configurationData (upval), a1_2 (upval)
                        -- upvalues: UniverseConfiguration (upval), u116 (upval), u7 (upval), u12 (upval)
                        local log = debug.log
                        local v1 = {errorMessage = formatError(a1_3), universeId = a1}

                        log("warn", "AudienceConfigurationContent set audiences failed", v1)

                        if FFlagBuildExperienceActionOutcomeTelemetry then
                            local sendFailure = ConfigurationActionTelemetry.sendFailure
                            local AudienceChange = Action.AudienceChange
                            v1 = {
                                reason = FailureReason.RequestFailed,
                                stage = Stage.SetAudience,
                                error = a1_3,
                            }
                            local v2 = configurationData
                            local v3 = a1_2
                            local audiences = if v2 == nil then nil else v2.audiences
                            local v4 = {
                                fromAudience = if audiences == nil then
                                    "unknown"
                                else
                                    UniverseConfiguration.getPrivacyTypeForAudiences(audiences),
                                toAudience = u116[v3],
                            }

                            sendFailure(
                                AudienceChange,
                                {universeId = a1},
                                v1,
                                nil,
                                v4
                            )
                        end

                        u7(nil)
                        u12(false)
                    end)
                end

                local u5 = isNonPrivateLocked

                if u5 then
                    u5 = a1_2 ~= "Private"
                end

                if u5 then
                    u30(function(a1) -- Line: 382; upvalues: a1_2 (val)
                        if a1 == a1_2 then
                            return nil
                        end

                        return a1_2
                    end)
                end

                if u53 then
                    return
                end

                if not u5 then
                    u12(true)
                end

                local u16 = u18
                local current = u16.current
                u16.current = nil

                if current ~= nil then
                    current:cancel()
                end

                if a1_2 == "Private" then
                    applyAudienceChange()
                    return
                end

                if not u5 then
                    u7(a1_2)
                end

                local u40 = u2.universeActivationStore.refreshEligibility(a1)
                u16.current = u40

                ;(u40:catch(function(a1_2)
                    -- Line: 482
                    -- upvalues: u16 (val), u40 (val), debug (upval), formatError (upval), a1 (upval)
                    if u16.current == u40 then
                        debug.log(
                            "warn",
                            "AudienceConfigurationContent eligibility recheck failed",
                            {errorMessage = formatError(a1_2), universeId = a1}
                        )
                    end
                end)):finally(function()
                    -- Line: 490
                    -- upvalues: u16 (val), u40 (val), ContentMaturityUtils (upval), a1 (upval), u5 (val)
                    -- upvalues: FFlagBuildExperienceActionOutcomeTelemetry (upval)
                    -- upvalues: ConfigurationActionTelemetry (upval), Action (upval), FailureReason (upval)
                    -- upvalues: Stage (upval), configurationData (upval), a1_2 (val), UniverseConfiguration (upval)
                    -- upvalues: u116 (upval), u7 (upval), u12 (upval), u30 (upval), applyAudienceChange (val)
                    if u16.current ~= u40 then
                        return
                    end

                    u16.current = nil

                    if not ContentMaturityUtils.isContentUnrated(a1) then
                        applyAudienceChange()
                        return
                    end

                    if not u5 then
                        if FFlagBuildExperienceActionOutcomeTelemetry then
                            local sendFailure = ConfigurationActionTelemetry.sendFailure
                            local AudienceChange = Action.AudienceChange
                            local v1 = {
                                reason = FailureReason.ContentUnrated,
                                stage = Stage.RefreshEligibility,
                            }
                            local v2 = configurationData
                            local v3 = a1_2
                            local audiences = if v2 == nil then nil else v2.audiences
                            local v4 = {
                                fromAudience = if audiences == nil then
                                    "unknown"
                                else
                                    UniverseConfiguration.getPrivacyTypeForAudiences(audiences),
                                toAudience = u116[v3],
                            }

                            sendFailure(
                                AudienceChange,
                                {universeId = a1},
                                v1,
                                nil,
                                v4
                            )
                        end

                        u7(nil)
                        u12(false)

                        u30(function(a1) -- Line: 382; upvalues: a1_2 (upval)
                            if a1 == a1_2 then
                                return nil
                            end

                            return a1_2
                        end)
                    end
                end)
            end,
            v7
        ),
        handleQuestionnaire = v6,
        isMutationPending = v2,
        isNonPrivateLocked = v5.isNonPrivateLocked,
        lockReason = v5.lockReason,
        onTooltipPressedOutside = v3,
        selectedAudience = v5.selectedAudience,
        tooltipTarget = v4,
    }
end

local function AudienceHeader()
    -- Line: 546
    -- upvalues: useLocalization (val), LocalizationStrings (val), React (val), View (val), Text (val)
    local v1 = useLocalization({
        body = LocalizationStrings.GAME_CONFIGURATION_AUDIENCE_BODY,
        title = LocalizationStrings.GAME_CONFIGURATION_AUDIENCE_PAGE_TITLE,
    })
    return React.createElement(
        View,
        {LayoutOrder = 1, tag = "col gap-xsmall size-full-0 auto-y"},
        {
            Title = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "size-full-0 auto-y text-title-large text-align-x-left content-default",
                    Text = v1.title,
                }
            ),
            Body = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default",
                    Text = v1.body,
                }
            ),
        }
    )
end

local function AudienceList(a1)
    -- Line: 581
    -- upvalues: useLocalization (val), LocalizationStrings (val), React (val), RadioGroup (val), List (val)
    -- upvalues: InputSize (val), AudienceRow (val)
    -- types: a1: table
    local v1 = useLocalization({
        friends = LocalizationStrings.GAME_CONFIGURATION_AUDIENCE_FRIENDS,
        private = LocalizationStrings.GAME_CONFIGURATION_AUDIENCE_PRIVATE,
        public = LocalizationStrings.GAME_CONFIGURATION_AUDIENCE_PUBLIC,
    })
    return React.createElement(
        RadioGroup.Root,
        {
            LayoutOrder = 2,
            Selectable = false,
            tag = "size-full-0 auto-y",
            onValueChanged = React.useCallback(
                function(a1_2) -- Line: 590; upvalues: a1 (val); types: a1_2: string
                    a1.onAudienceActivated(a1_2)
                end,
                {a1.onAudienceActivated}
            ),
            value = if a1.selectedAudience == nil then "" else a1.selectedAudience,
        },
        {
            List = React.createElement(
                List.Root,
                {
                    isContained = true,
                    hasDivider = {hasDivider = true, isInset = false},
                    size = InputSize.Medium,
                    testId = ("%*-list"):format(a1.testId),
                },
                {
                    Private = React.createElement(
                        AudienceRow,
                        {
                            LayoutOrder = 1,
                            isLocked = false,
                            value = "Private",
                            isDisabled = a1.isDisabled,
                            onActivated = a1.onAudienceActivated,
                            testId = a1.testId,
                            title = v1.private,
                        }
                    ),
                    Friends = React.createElement(
                        AudienceRow,
                        {
                            LayoutOrder = 2,
                            value = "Friends",
                            isDisabled = a1.isDisabled,
                            isLocked = a1.isNonPrivateLocked,
                            lockIconRef = a1.friendsLockIconRef,
                            onActivated = a1.onAudienceActivated,
                            testId = a1.testId,
                            title = v1.friends,
                        }
                    ),
                    Public = React.createElement(
                        AudienceRow,
                        {
                            LayoutOrder = 3,
                            value = "Public",
                            isDisabled = a1.isDisabled,
                            isLocked = a1.isNonPrivateLocked,
                            lockIconRef = a1.publicLockIconRef,
                            onActivated = a1.onAudienceActivated,
                            testId = a1.testId,
                            title = v1.public,
                        }
                    ),
                }
            ),
        }
    )
end

local function EligibilityTooltip(a1)
    -- Line: 652
    -- upvalues: useLocalization (val), LocalizationStrings (val), useTokens (val), useScaledValue (val), u114 (val)
    -- upvalues: React (val), Popover (val), PopoverAlign (val), Radius (val), PopoverSide (val), View (val), Text (val)
    -- types: a1: table
    local v1
    local v2 = useLocalization({
        notEligible = LocalizationStrings.GAME_CONFIGURATION_AUDIENCE_NOT_ELIGIBLE,
        notEligibleDescription = LocalizationStrings.GAME_CONFIGURATION_AUDIENCE_NOT_ELIGIBLE_DESCRIPTION,
        publishRequired = LocalizationStrings.GAME_CONFIGURATION_AUDIENCE_PUBLISH_REQUIRED,
        publishRequiredDescription = LocalizationStrings.GAME_CONFIGURATION_AUDIENCE_PUBLISH_REQUIRED_DESCRIPTION,
    })

    return React.createElement(
        Popover.Root,
        {isOpen = a1.isOpen, testId = ("%*-eligibility-tooltip"):format(a1.testId)},
        {
            Anchor = React.createElement(
                Popover.Anchor,
                {anchorRef = a1.anchorRef}
            ),
            Content = React.createElement(
                Popover.Content,
                {
                    hasArrow = true,
                    selectionGroup = false,
                    align = PopoverAlign.Center,
                    backgroundStyle = (useTokens()).Color.System.Contrast,
                    onPressedOutside = a1.onPressedOutside,
                    radius = Radius.Small,
                    side = PopoverSide.Left,
                },
                {
                    Layout = React.createElement(
                        View,
                        {
                            tag = "col gap-xsmall auto-xy padding-x-small padding-y-small",
                            sizeConstraint = {MaxSize = Vector2.new(useScaledValue(u114), (1 / 0))},
                            testId = if not v1 then
                                ("%*-eligibility-tooltip--not-eligible"):format(a1.testId)
                            else
                                ("%*-eligibility-tooltip--publish"):format(a1.testId),
                        },
                        {
                            Title = React.createElement(
                                Text,
                                {
                                    LayoutOrder = 1,
                                    tag = "auto-xy text-title-small text-wrap text-align-x-left content-inverse-emphasis",
                                    Text = if not (a1.lockReason == "PublishRequired") then
                                        v2.notEligible
                                    else
                                        v2.publishRequired,
                                    testId = ("%*-eligibility-tooltip--header"):format(a1.testId),
                                }
                            ),
                            Text = React.createElement(
                                Text,
                                {
                                    LayoutOrder = 2,
                                    tag = "auto-xy text-body-small text-wrap text-align-x-left content-inverse-default",
                                    Text = if not v1 then
                                        v2.notEligibleDescription
                                    else
                                        v2.publishRequiredDescription,
                                    testId = ("%*-eligibility-tooltip--text"):format(a1.testId),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end

local function EligibilityBanner(a1)
    -- Line: 717
    -- upvalues: useLocalization (val), LocalizationStrings (val), React (val), View (val), Icon (val), IconName (val)
    -- upvalues: IconSize (val), Text (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            LayoutOrder = 3,
            tag = "row align-y-center gap-small size-full-0 auto-y padding-medium radius-medium bg-shift-200",
            onActivated = a1.onActivated,
            stateLayer = {},
            testId = ("%*-eligibility-banner"):format(a1.testId),
        },
        {
            Lock = React.createElement(
                Icon,
                {
                    LayoutOrder = 1,
                    tag = "auto-xy content-emphasis",
                    name = IconName.LockClosed,
                    size = IconSize.Small,
                }
            ),
            Text = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "fill auto-y text-body-small text-align-x-left text-truncate-end content-emphasis",
                    Text = (useLocalization({banner = LocalizationStrings.GAME_CONFIGURATION_AUDIENCE_BANNER})).banner,
                }
            ),
            ExternalLink = React.createElement(
                Icon,
                {
                    LayoutOrder = 3,
                    tag = "auto-xy content-emphasis",
                    name = IconName.ArrowUpRightFromSquare,
                    size = IconSize.Small,
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 750
    -- upvalues: useAudienceController (val), React (val), FFlagBuildExperienceActionOutcomeTelemetry (val)
    -- upvalues: ConfigurationActionTelemetry (val), View (val), AudienceHeader (val), AudienceList (val)
    -- upvalues: EligibilityTooltip (val), EligibilityBanner (val)
    -- types: a1: table
    local v1
    local v2 = a1.testId or "audience-configuration-content"
    local v3 = useAudienceController(a1.universeId)
    local v4 = React.useRef(nil)
    local v5 = React.useRef(nil)
    local v6 = if v3.tooltipTarget ~= "Public" then v4 else v5
    local isNonPrivateLocked = v3.isNonPrivateLocked and v3.lockReason == "RatingRequired"
    local handleQuestionnaire = v3.handleQuestionnaire

    if not FFlagBuildExperienceActionOutcomeTelemetry then
        v1 = handleQuestionnaire
    else
        local v7 = {handleQuestionnaire}
        v1 = React.useCallback(
            function() -- Line: 762; upvalues: handleQuestionnaire (val), ConfigurationActionTelemetry (upval)
                handleQuestionnaire({context = ConfigurationActionTelemetry.Context.AudienceBanner})
            end,
            v7
        )
    end

    return React.createElement(
        View,
        {
            tag = "col gap-medium size-full-0 auto-y padding-y-large",
            LayoutOrder = a1.layoutOrder,
            testId = v2,
        },
        {
            Header = React.createElement(AudienceHeader),
            List = React.createElement(
                AudienceList,
                {
                    friendsLockIconRef = v4,
                    isDisabled = v3.isMutationPending,
                    isNonPrivateLocked = v3.isNonPrivateLocked,
                    onAudienceActivated = v3.handleAudienceActivated,
                    publicLockIconRef = v5,
                    selectedAudience = v3.selectedAudience,
                    testId = v2,
                }
            ),
            Tooltip = React.createElement(
                EligibilityTooltip,
                {
                    anchorRef = v6,
                    isOpen = v3.tooltipTarget ~= nil,
                    lockReason = v3.lockReason,
                    onPressedOutside = v3.onTooltipPressedOutside,
                    testId = v2,
                }
            ),
            ContextBanner = if not isNonPrivateLocked then
                nil
            else
                React.createElement(
                    EligibilityBanner,
                    {onActivated = v1, testId = v2}
                ),
        }
    )
end