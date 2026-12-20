-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.PublishConfigurationContent.usePublishConfigurationContentViewModel
-- Decompile time: 6.80 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local SignalsReact = require(Parent.SignalsReact)
local useOpenWebView = require(Parent.WebViewUtils).useOpenWebView
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)

require(script.Parent.PublishConfigurationContentView)

local ExperienceGuidelines = require(Parent.DataHydration.ExperienceGuidelines)
local UniverseActivation = require(Parent.DataHydration.UniverseActivation)
local ContentMaturityUtils = require(BuildExperience.utils.ContentMaturityUtils)
local GameConfigurationActions = require(BuildExperience.utils.GameConfigurationActions)
local GameConfigurationLabels = require(BuildExperience.utils.GameConfigurationLabels)
local refreshPublishEligibility = require(BuildExperience.utils.refreshPublishEligibility)
local useGamePermissions = require(BuildExperience.useGamePermissions)
local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local FFlagBuildExperienceConfigurationRowTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceConfigurationRowTelemetry)
local FFlagBuildExperienceSuggestedContentRating = require(BuildExperience.Flags.FFlagBuildExperienceSuggestedContentRating)
local sendConfigurationRowClick = require(BuildExperience.Telemetry.sendConfigurationRowClick)
local FFlagMyStatsMediaSelector = SharedFlags.FFlagMyStatsMediaSelector

return function(a1)
    -- Line: 41
    -- upvalues: useLocalization (val), LocalizationStrings (val), useOpenWebView (val)
    -- upvalues: FFlagBuildCheckGamePermissions (val), useGamePermissions (val), ExperienceGuidelines (val), React (val)
    -- upvalues: SignalsReact (val), UniverseActivation (val), ContentMaturityUtils (val), GameConfigurationLabels (val)
    -- upvalues: GameConfigurationActions (val), refreshPublishEligibility (val)
    -- upvalues: FFlagBuildExperienceConfigurationRowTelemetry (val), sendConfigurationRowClick (val)
    -- upvalues: FFlagMyStatsMediaSelector (val), FFlagBuildExperienceSuggestedContentRating (val)
    -- types: a1: table
    local v1 = useLocalization({
        creatorHub = LocalizationStrings.GAME_CONFIGURATION_CREATOR_HUB,
        loading = LocalizationStrings.GAME_CONFIGURATION_LOADING,
        questionnaireRequiredBanner = LocalizationStrings.GAME_CONFIGURATION_QUESTIONNAIRE_REQUIRED_BANNER,
    })
    local creatorHub = v1.creatorHub
    local loading = v1.loading
    local questionnaireRequiredBanner = v1.questionnaireRequiredBanner
    local u14 = useOpenWebView()
    local v2 = if not FFlagBuildCheckGamePermissions then
        nil
    else
        useGamePermissions({universeId = a1.universeId, isNewGame = a1.isNewGame})
    local u24 = ExperienceGuidelines.getExperienceGuidelinesStore()
    local useMemo = React.useMemo
    local v3 = {u24, a1.universeId}
    local v4 = SignalsReact.useSignalState(
        (useMemo(
            function() -- Line: 55; upvalues: u24 (val), a1 (val)
                return u24.getAndFetchDetailedGuidelines(a1.universeId)
            end,
            v3
        )).data
    )
    v3 = nil
    local u42 = UniverseActivation.getUniverseActivationStore()
    local useMemo_2 = React.useMemo
    local v5 = {u42, a1.universeId}
    local v6 = SignalsReact.useSignalState(
        (useMemo_2(
            function() -- Line: 64; upvalues: u42 (val), a1 (val)
                return u42.getAndFetchEligibility(a1.universeId)
            end,
            v5
        )).data
    )
    v5 = ContentMaturityUtils.isContentUnrated(a1.universeId)
    local v7 = ContentMaturityUtils.isSealBroken(a1.universeId)
    local provisionalRating = if not v6 then nil else v6.provisionalRating

    if v7 and v5 then
        v3 = questionnaireRequiredBanner
    end

    local v8 = GameConfigurationLabels.getContentMaturityText(v4, provisionalRating, v5 and not v7)
        or loading
    local useCallback = React.useCallback
    local v9 = {creatorHub, u14, a1.universeId}
    local v10 = useCallback(
        function() -- Line: 84; upvalues: u14 (val), GameConfigurationActions (upval), a1 (val), creatorHub (val)
            u14(GameConfigurationActions.getCreatorHubConfigureUrl(a1.universeId), creatorHub)
        end,
        v9
    )
    local useCallback_2 = React.useCallback
    local v11 = {creatorHub, u14, a1.universeId}
    local v12 = useCallback_2(
        function()
            -- Line: 88
            -- upvalues: u14 (val), GameConfigurationActions (upval), a1 (val), creatorHub (val)
            -- upvalues: refreshPublishEligibility (upval)
            u14(
                GameConfigurationActions.getExperienceQuestionnaireUrl(a1.universeId),
                creatorHub,
                function() -- Line: 89; upvalues: refreshPublishEligibility (upval), a1 (upval)
                    refreshPublishEligibility(a1.universeId)
                end
            )
        end,
        v11
    )

    if not FFlagBuildExperienceConfigurationRowTelemetry then
        v9 = nil
    else
        local useCallback_3 = React.useCallback
        local v13 = {a1.universeId, a1.placeId, a1.sessionId}
        v9 = useCallback_3(
            function(a1_2) -- Line: 95; upvalues: sendConfigurationRowClick (upval), a1 (val); types: a1_2: string
                sendConfigurationRowClick(
                    "publish",
                    {
                        universeId = a1.universeId,
                        placeId = a1.placeId,
                        sessionId = a1.sessionId,
                    },
                    a1_2
                )
            end,
            v13
        )
    end

    v11 = {buildMaturityBannerText = v3, contentMaturityText = v8}
    v11.onOpenIconAndThumbnails = if not FFlagMyStatsMediaSelector then
        v10
    else
        a1.onOpenMediaSelectionPage
    v11.onOpenTitleDescriptionPage = a1.onOpenTitleDescriptionPage
    v11.onOpenContentMaturity = v12
    v11.onOpenVersionTitleDescriptionPage = a1.onOpenVersionTitleDescriptionPage
    v11.onOpenVersionHistory = a1.onOpenVersionHistory
    v11.onRowActivated = if not FFlagBuildExperienceConfigurationRowTelemetry then nil else v9
    v11.isEditDisabled = FFlagBuildCheckGamePermissions and not v2.canEdit
    v11.isIconAndThumbnailsDisabled = FFlagBuildCheckGamePermissions
        and not FFlagMyStatsMediaSelector and not v2.canViewOnCreatorHub
    v11.suggestedRatingUniverseId = if not FFlagBuildExperienceSuggestedContentRating then
        nil
    else
        if not (0 < a1.universeId) then nil else a1.universeId
    v11.layoutOrder = a1.layoutOrder
    v11.testId = a1.testId

    return v11
end