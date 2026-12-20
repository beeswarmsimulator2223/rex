-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.GameConfigurations.PublishFooter.PublishFooter
-- Decompile time: 67.53 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local GameDetail = require(Parent.GameDetail)
local Navigation = require(Parent.Navigation)
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local SharedFlags = require(Parent.SharedFlags)
local SignalsReact = require(Parent.SignalsReact)
local useOpenWebView = require(Parent.WebViewUtils).useOpenWebView
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local ExperienceGuidelines = require(Parent.DataHydration.ExperienceGuidelines)
local PlaceVersionHistory = require(Parent.DataHydration.PlaceVersionHistory)
local UniverseConfiguration = require(Parent.DataHydration.UniverseConfiguration)
local UniverseActivation = require(Parent.DataHydration.UniverseActivation)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FIntBuildPostPublishSnackbarAutoDismissSeconds = require(BuildExperience.Flags.FIntBuildPostPublishSnackbarAutoDismissSeconds)
local FriendsOnlyShareDialog = require(BuildExperience.Components.ShareAudience.FriendsOnlyShareDialog)
local ContentMaturityUtils = require(BuildExperience.utils.ContentMaturityUtils)
local GameConfigurationActions = require(BuildExperience.utils.GameConfigurationActions)
local GameConfigurationLabels = require(BuildExperience.utils.GameConfigurationLabels)
local getGameDetailsNavigation = require(BuildExperience.utils.getGameDetailsNavigation)
local refreshPublishEligibility = require(BuildExperience.utils.refreshPublishEligibility)
local useClosableFocusRoot = require(BuildExperience.utils.useClosableFocusRoot)
local GetVersionInformationStore = require(BuildExperience.Stores.GetVersionInformationStore)
local useGamePermissions = require(BuildExperience.useGamePermissions)
local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local Button = Foundation.Button
local Popover = Foundation.Popover
local Snackbar_DEPRECATED = Foundation.Snackbar_DEPRECATED
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local InputSize = Foundation.Enums.InputSize
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local PrivacyType = UniverseConfiguration.PrivacyType
local FFlagEnableShareSheet = SharedFlags.FFlagEnableShareSheet
local FFlagBuildPublishNavigationSheet = require(BuildExperience.Flags.FFlagBuildPublishNavigationSheet)
local FFlagBuildAdUpsell = require(BuildExperience.Flags.FFlagBuildAdUpsell)
local FFlagBuildExperiencePlaytestCardPublishCta = require(BuildExperience.Flags.FFlagBuildExperiencePlaytestCardPublishCta)
local FFlagBuildExperienceActionOutcomeTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceActionOutcomeTelemetry)
local FFlagBuildExperienceClickEventIds = require(BuildExperience.Flags.FFlagBuildExperienceClickEventIds)
local FFlagBuildExperienceSuggestedContentRating = require(BuildExperience.Flags.FFlagBuildExperienceSuggestedContentRating)
local BuildContentRating = if not FFlagBuildExperienceSuggestedContentRating then
    nil
else
    require(Parent.DataHydration.BuildContentRating)
local useSuggestedContentRatingToast = if not FFlagBuildExperienceSuggestedContentRating then
    nil
else
    require(BuildExperience.Components.SuggestedContentRatingCard.useSuggestedContentRatingToast)
local GetAdUpsellEventStore = if not FFlagBuildAdUpsell then
    nil
else
    require(BuildExperience.Stores.GetAdUpsellEventStore)
local useStore = require(Parent.RoactUtils).Hooks.RoactRodux.useStore
local getRootNavigation = Navigation.getRootNavigation
local useNavigation = Navigation.useNavigation
local OpenGameDetails = GameDetail.OpenGameDetails
local debug = CreatorAgentChat.debug
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local ConfigurationActionTelemetry = require(BuildExperience.Telemetry.ConfigurationActionTelemetry)
local sharePublishedExperience_2 = require(BuildExperience.utils.sharePublishedExperience)
local sharePublishedExperience = sharePublishedExperience_2.sharePublishedExperience
local useSharePublishedExperience = sharePublishedExperience_2.useSharePublishedExperience
local Action = ConfigurationActionTelemetry.Action
local Context = ConfigurationActionTelemetry.Context
local FailureReason = ConfigurationActionTelemetry.FailureReason
local Stage = ConfigurationActionTelemetry.Stage
local u208 = {}

local function isPublishedVersion(a1) -- Line: 90
    if typeof(a1) ~= "table" then
        return false
    end

    local v1 = false

    if a1.status == "success" then
        v1 = false

        if typeof(a1.version) == "string" then
            v1 = a1.version ~= ""
        end
    end

    return v1
end

local function buildPublicAudiences(a1) -- Line: 97; upvalues: UniverseActivation (val); types: a1: table?
    local v1 = {}

    for i, j in a1 or {} do
        if j ~= UniverseActivation.Audience.Public
            and j ~= UniverseActivation.Audience.Friends then
            table.insert(v1, j)
        end
    end

    table.insert(v1, UniverseActivation.Audience.Public)

    return v1
end

local function getPublishFailure(a1, a2)
    -- Line: 111
    -- upvalues: GameConfigurationActions (val), FailureReason (val), Stage (val)
    local v1
    local v2 = if type(a1) ~= "table" then nil else a1

    if v2 ~= nil and v2.stage == GameConfigurationActions.PublishFailureStage.SetAudience then
        local v3
        v1 = {}
        local publishResult = v2.publishResult

        if typeof(publishResult) == "table" then
            v3 = false

            if publishResult.status == "success" then
                v3 = false

                if typeof(publishResult.version) == "string" then
                    v3 = publishResult.version ~= ""
                end
            end
        else
            v3 = false
        end

        local AudienceNotPublic = if not v3 then
            FailureReason.RequestFailed
        else
            FailureReason.AudienceNotPublic
        v1.reason = AudienceNotPublic
        v1.stage = Stage.SetAudience
        v1.error = if v2.cause == nil then a1 else v2.cause

        return v1
    end

    v1 = {}
    local AccountTooNew = if v2 == nil then
        FailureReason.RequestFailed
    else
        if v2.responseCode ~= 16 then
            FailureReason.RequestFailed
        else
            FailureReason.AccountTooNew
    v1.reason = AccountTooNew
    v1.stage = a2
    v1.error = a1

    return v1
end

local function PreviewButton(a1)
    -- Line: 143
    -- upvalues: useLocalization (val), LocalizationStrings (val), useStore (val), useNavigation (val), React (val)
    -- upvalues: FFlagBuildExperienceActionOutcomeTelemetry (val), Context (val), sendBuildExperienceEvent (val)
    -- upvalues: getRootNavigation (val), OpenGameDetails (val), getGameDetailsNavigation (val), Button (val)
    -- upvalues: InputSize (val), ButtonVariant (val), FillBehavior (val)
    -- types: a1: table
    local preview = (useLocalization({preview = LocalizationStrings.GAME_CONFIGURATION_PREVIEW})).preview
    local u8 = useStore()
    local u10 = useNavigation()
    local onPreview = a1.onPreview

    return React.createElement(
        Button,
        {
            LayoutOrder = 2,
            text = preview,
            size = InputSize.Medium,
            variant = ButtonVariant.Standard,
            fillBehavior = FillBehavior.Fill,
            onActivated = React.useCallback(
                function()
                    -- Line: 158
                    -- upvalues: FFlagBuildExperienceActionOutcomeTelemetry (upval), Context (upval)
                    -- upvalues: sendBuildExperienceEvent (upval), a1 (val), getRootNavigation (upval), u10 (val)
                    -- upvalues: OpenGameDetails (upval), getGameDetailsNavigation (upval), u8 (val), onPreview (val)
                    local v1

                    if FFlagBuildExperienceActionOutcomeTelemetry then
                        v1 = {context = Context.PublishFooter}
                        sendBuildExperienceEvent("PREVIEW_CLICK", a1.telemetryIds, v1)
                    end

                    v1 = getRootNavigation(u10)
                    OpenGameDetails(
                        tostring(a1.target.universeId),
                        getGameDetailsNavigation(v1),
                        {source = "BuildExperiencePublish"}
                    )(u8)

                    if onPreview then
                        onPreview()
                    end
                end,
                {u10, a1.target.universeId, u8, onPreview, a1.telemetryIds}
            ),
            width = UDim.new(1, 0),
            testId = ("%*-preview"):format(a1.actionsTestId),
        }
    )
end

return function(a1)
    -- Line: 192
    -- upvalues: useLocalization (val), LocalizationStrings (val), FFlagBuildExperienceSuggestedContentRating (val)
    -- upvalues: useSharePublishedExperience (val), SignalsReact (val), PlaceVersionHistory (val)
    -- upvalues: UniverseConfiguration (val), React (val), GameConfigurationLabels (val), UniverseActivation (val)
    -- upvalues: ContentMaturityUtils (val), useOpenWebView (val), FFlagBuildCheckGamePermissions (val)
    -- upvalues: useGamePermissions (val), useSuggestedContentRatingToast (val), BuildContentRating (val)
    -- upvalues: PrivacyType (val), FFlagBuildExperienceActionOutcomeTelemetry (val)
    -- upvalues: FIntBuildPostPublishSnackbarAutoDismissSeconds (val), FFlagEnableShareSheet (val)
    -- upvalues: sharePublishedExperience (val), ConfigurationActionTelemetry (val), Action (val), Context (val)
    -- upvalues: GameConfigurationActions (val), refreshPublishEligibility (val), GetVersionInformationStore (val)
    -- upvalues: sendBuildExperienceEvent (val), FFlagBuildExperienceClickEventIds (val), Stage (val)
    -- upvalues: GetAdUpsellEventStore (val), FFlagBuildAdUpsell (val), buildPublicAudiences (val)
    -- upvalues: ExperienceGuidelines (val), u208 (val), debug (val), FailureReason (val)
    -- upvalues: FFlagBuildExperiencePlaytestCardPublishCta (val), getPublishFailure (val), Foundation (val)
    -- upvalues: useClosableFocusRoot (val), FocusNavigationUtils (val), Responsive (val), Snackbar_DEPRECATED (val)
    -- upvalues: View (val), FFlagBuildPublishNavigationSheet (val), Popover (val), PopoverAlign (val)
    -- upvalues: PopoverSide (val), Button (val), InputSize (val), ButtonVariant (val), FillBehavior (val)
    -- upvalues: PreviewButton (val), FriendsOnlyShareDialog (val)
    -- types: a1: table
    local u208_2, v1
    local v2 = useLocalization({
        accountTooNewError = LocalizationStrings.GAME_CONFIGURATION_PUBLISH_ACCOUNT_TOO_NEW_ERROR,
        creatorHub = LocalizationStrings.GAME_CONFIGURATION_CREATOR_HUB,
        linkCopied = LocalizationStrings.GAME_CONFIGURATION_LINK_COPIED,
        publish = LocalizationStrings.GAME_CONFIGURATION_PUBLISH,
        publishAudienceError = LocalizationStrings.GAME_CONFIGURATION_PUBLISH_AUDIENCE_ERROR,
        publishError = LocalizationStrings.GAME_CONFIGURATION_PUBLISH_ERROR,
        publishSuccess = LocalizationStrings.GAME_CONFIGURATION_PUBLISH_SUCCESS,
        share = LocalizationStrings.GAME_CONFIGURATION_SHARE,
        updateRating = LocalizationStrings.GAME_CONFIGURATION_UPDATE_RATING,
        suggestedRatingComing = if not FFlagBuildExperienceSuggestedContentRating then
            nil
        else
            LocalizationStrings.PUBLISH_SUGGESTED_RATING_COMING,
    })
    local accountTooNewError = v2.accountTooNewError
    local creatorHub = v2.creatorHub
    local linkCopied = v2.linkCopied
    local publish = v2.publish
    local publishAudienceError = v2.publishAudienceError
    local publishError = v2.publishError
    local publishSuccess = v2.publishSuccess
    local suggestedRatingComing = v2.suggestedRatingComing
    local share = v2.share
    local updateRating = v2.updateRating
    local u43 = useSharePublishedExperience(a1.target.universeId)
    local u48 = SignalsReact.useSignalState(PlaceVersionHistory.getPlaceVersionHistoryStore)
    local u53 = SignalsReact.useSignalState(UniverseConfiguration.getUniverseConfigurationStore)
    local v3 = SignalsReact.useSignalState(u53.getAndFetchConfiguration(a1.target.universeId).data)
    local useMemo = React.useMemo
    local v4 = {u53, a1.target.universeId}
    local u73 = SignalsReact.useSignalState(
        (useMemo(
            function() -- Line: 222; upvalues: u53 (val), a1 (val)
                return u53.getAndFetchSummary(a1.target.universeId).data
            end,
            v4
        ))
    )
    local u77 = GameConfigurationLabels.getAudience(v3)
    local u84 = SignalsReact.useSignalState(UniverseActivation.getUniverseActivationStore)
    local u85 = u84
    local useMemo_2 = React.useMemo
    local v5 = {u84, a1.target.universeId}
    local v6 = SignalsReact.useSignalState(
        (useMemo_2(
            function() -- Line: 231; upvalues: u84 (val), a1 (val)
                return u84.getAndFetchEligibility(a1.target.universeId)
            end,
            v5
        )).data
    )
    local useMemo_3 = React.useMemo
    local v7 = {v6, a1.target.universeId}
    local v8 = useMemo_3(
        function() -- Line: 235; upvalues: ContentMaturityUtils (upval), a1 (val)
            return ContentMaturityUtils.isSealBroken(a1.target.universeId)
                and ContentMaturityUtils.isContentUnrated(a1.target.universeId)
        end,
        v7
    )
    local u108 = useOpenWebView()
    local u112, u113 = React.useState(false)
    local u117, u118 = React.useState("")
    local v9 = if not FFlagBuildCheckGamePermissions then
        nil
    else
        useGamePermissions({
            universeId = a1.target.universeId,
            isNewGame = a1.target.isNewGameTarget,
        })
    local v10 = false

    if FFlagBuildExperienceSuggestedContentRating then
        useSuggestedContentRatingToast(a1.target.universeId, u118)

        v10 = SignalsReact.useSignalState(BuildContentRating.getBuildContentRatingStore(false).getIsForbidden)[a1.target.universeId]
            == true
    end

    local canEdit = FFlagBuildExperienceSuggestedContentRating

    if canEdit then
        if not FFlagBuildCheckGamePermissions then
            canEdit = not v10
        else
            canEdit = v9.canEdit

            if canEdit then
                canEdit = not v10
            end
        end
    end

    local v11, u162 = React.useState(nil)

    if u117 == publishSuccess then
        v1 = false

        if a1.target.placeId ~= nil then
            v1 = false

            if u77 ~= nil then
                v1 = u77 ~= PrivacyType.Private
            end
        end
    else
        v1 = FFlagBuildExperienceSuggestedContentRating

        if v1 then
            v1 = false

            if suggestedRatingComing ~= nil then
                v1 = false

                if u117 == suggestedRatingComing then
                    v1 = false

                    if a1.target.placeId ~= nil then
                        v1 = false

                        if u77 ~= nil then
                            v1 = u77 ~= PrivacyType.Private
                        end
                    end
                end
            end
        end
    end

    if not FFlagBuildExperienceActionOutcomeTelemetry then
        u208_2 = nil
    else
        local useMemo_4 = React.useMemo
        local v12 = {
            a1.target.universeId,
            a1.target.placeId,
            a1.target.sessionId,
        }
        u208_2 = useMemo_4(
            function() -- Line: 273; upvalues: a1 (val)
                return {
                    universeId = a1.target.universeId,
                    placeId = a1.target.placeId,
                    conversationId = a1.target.sessionId,
                }
            end,
            v12
        )
    end

    local u222 = React.useCallback(
        function() -- Line: 282; upvalues: u118 (val), u162 (val)
            u118("")
            u162(nil)
        end,
        {}
    )
    local v13 = {u117}

    React.useEffect(
        function()
            -- Line: 286
            -- upvalues: u117 (val), FIntBuildPostPublishSnackbarAutoDismissSeconds (upval), u118 (val)
            if u117 == "" then
                return nil
            end

            local u6 = task.delay(FIntBuildPostPublishSnackbarAutoDismissSeconds, u118, "")

            return function() -- Line: 292; upvalues: u6 (val)
                task.cancel(u6)
            end
        end,
        v13
    )

    local useCallback_2 = React.useCallback
    v13 = {linkCopied, a1.target.placeId, u43}
    local u255 = useCallback_2(
        function()
            -- Line: 297
            -- upvalues: a1 (val), u162 (val), FFlagEnableShareSheet (upval), u43 (val)
            -- upvalues: sharePublishedExperience (upval), linkCopied (val), u118 (val)
            if a1.target.placeId == nil then
                return
            end

            u162(nil)

            if FFlagEnableShareSheet then
                u43(a1.target.placeId)
                return
            end

            local v1 = sharePublishedExperience(a1.target.placeId)

            if v1 ~= nil and v1.copiedToClipboard and linkCopied ~= nil then
                u118(linkCopied)
            end
        end,
        v13
    )
    local v14 = {u77, u255, u208_2}
    local v15 = React.useCallback(
        function()
            -- Line: 314
            -- upvalues: FFlagBuildExperienceActionOutcomeTelemetry (upval), ConfigurationActionTelemetry (upval)
            -- upvalues: Action (upval), u208_2 (val), Context (upval), u77 (val), u118 (val), PrivacyType (upval)
            -- upvalues: u162 (val), u255 (val)
            if FFlagBuildExperienceActionOutcomeTelemetry then
                ConfigurationActionTelemetry.sendClick(
                    Action.Share,
                    u208_2,
                    Context.PublishSnackbar,
                    {audience = tostring(u77)}
                )
            end

            u118("")

            if u77 == PrivacyType.FriendsOnly then
                u162("friends")
                return
            end

            if u77 == PrivacyType.Public then
                u255()
            end
        end,
        v14
    )
    v13 = React.useCallback(
        function() -- Line: 335; upvalues: u162 (val)
            u162(nil)
        end,
        {}
    )
    local useCallback_5 = React.useCallback
    local v16 = {creatorHub, u108, a1.target.universeId, u208_2}
    v14 = useCallback_5(
        function()
            -- Line: 340
            -- upvalues: FFlagBuildExperienceActionOutcomeTelemetry (upval), ConfigurationActionTelemetry (upval)
            -- upvalues: Action (upval), u208_2 (val), Context (upval), u108 (val), GameConfigurationActions (upval)
            -- upvalues: a1 (val), creatorHub (val), refreshPublishEligibility (upval)
            if FFlagBuildExperienceActionOutcomeTelemetry then
                ConfigurationActionTelemetry.sendClick(Action.UpdateRating, u208_2, Context.PublishFooter)
            end

            u108(
                GameConfigurationActions.getExperienceQuestionnaireUrl(a1.target.universeId),
                creatorHub,
                function() -- Line: 347; upvalues: refreshPublishEligibility (upval), a1 (upval)
                    refreshPublishEligibility(a1.target.universeId)
                end
            )
        end,
        v16
    )
    local useCallback_6 = React.useCallback
    local v17 = {
        if not FFlagBuildAdUpsell then nil else u77,
        u222,
        u112,
        u48,
        a1.target.placeId,
        a1.target.sessionId,
        a1.target.universeId,
        u85,
        u53,
        u73,
        accountTooNewError,
        publishAudienceError,
        publishError,
        publishSuccess,
        u208_2,
        suggestedRatingComing,
        canEdit,
    }
    local v18 = useCallback_6(
        function()
            -- Line: 361
            -- upvalues: u112 (val), a1 (val), GetVersionInformationStore (upval), sendBuildExperienceEvent (upval)
            -- upvalues: FFlagBuildExperienceClickEventIds (upval), Context (upval), u113 (val), u222 (val)
            -- upvalues: Stage (upval), GetAdUpsellEventStore (upval), u73 (val), FFlagBuildAdUpsell (upval)
            -- upvalues: GameConfigurationActions (upval), buildPublicAudiences (upval), u85 (ref)
            -- upvalues: ContentMaturityUtils (upval), ExperienceGuidelines (upval), u208 (upval), debug (upval)
            -- upvalues: u53 (val), u48 (val), FFlagBuildExperienceActionOutcomeTelemetry (upval)
            -- upvalues: ConfigurationActionTelemetry (upval), Action (upval), u208_2 (val), FailureReason (upval)
            -- upvalues: FFlagBuildExperienceSuggestedContentRating (upval), canEdit (val)
            -- upvalues: FFlagBuildExperiencePlaytestCardPublishCta (upval), BuildContentRating (upval), u118 (val)
            -- upvalues: suggestedRatingComing (val), publishSuccess (val), publishAudienceError (val)
            -- upvalues: publishError (val), accountTooNewError (val), getPublishFailure (upval)
            local v1

            if u112 then
                return
            end

            local placeId = a1.target.placeId

            if placeId == nil then
                return
            end

            local title = nil
            local description = nil

            sendBuildExperienceEvent(
                "PUBLISH_CLICK",
                {
                    universeId = a1.target.universeId,
                    placeId = placeId,
                    conversationId = a1.target.sessionId,
                },
                if not FFlagBuildExperienceClickEventIds then nil else {context = Context.PublishFooter}
            )

            u113(true)
            u222()

            local SaveAndPublish = Stage.SaveAndPublish
            local u33 = false

            local function recordSuccessfulPublish(a1_2)
                -- Line: 394
                -- upvalues: GetAdUpsellEventStore (upval), a1 (upval), u33 (ref)
                local v1

                if typeof(a1_2) == "table" then
                    v1 = false

                    if a1_2.status == "success" then
                        v1 = false

                        if typeof(a1_2.version) == "string" then
                            v1 = a1_2.version ~= ""
                        end
                    end
                else
                    v1 = false
                end

                if not v1 then
                    return
                end

                GetAdUpsellEventStore(false).reportMenuPublish(a1.target.universeId, a1.target.sessionId, a1_2.version, u33)
            end

            local function publish(a1_2)
                -- Line: 405
                -- upvalues: SaveAndPublish (ref), Stage (upval), u73 (upval), FFlagBuildAdUpsell (upval), u33 (ref)
                -- upvalues: GameConfigurationActions (upval), a1 (upval), placeId (val), title (ref), description (ref)
                -- upvalues: buildPublicAudiences (upval)
                SaveAndPublish = Stage.SaveAndPublish
                local v1 = a1_2 or u73

                if FFlagBuildAdUpsell then
                    u33 = true
                end

                local publishExperience = GameConfigurationActions.publishExperience
                local v2 = {
                    universeId = a1.target.universeId,
                    placeId = placeId,
                    title = title,
                    description = description,
                }
                local v3 = false

                if v1 ~= nil then
                    v3 = v1.isActive == true
                end

                v2.isActive = v3
                v2.audiences = buildPublicAudiences(if not v1 then nil else v1.audiences)

                return publishExperience(v2)
            end

            local v2 = GetVersionInformationStore().getDraft()

            if v2 == nil or v2.placeId ~= placeId then
                v1 = ((u48.fetchPageHistory(placeId)):andThen(
                    function(a1)
                        -- Line: 372
                        -- upvalues: GetVersionInformationStore (upval), placeId (val), title (ref), description (ref)
                        local v1 = GetVersionInformationStore().getDraft()
                        local v2 = if a1 == nil then nil else a1.placeVersions[1]

                        if v1 ~= nil and v1.placeId == placeId then
                            title = if v1.title ~= "" then v1.title else nil
                            description = if v1.description ~= "" then v1.description else nil

                            return
                        end

                        if v2 ~= nil then
                            title = v2.title
                            description = v2.description
                        end
                    end,
                    function()
                        -- Line: 463
                        -- upvalues: GetVersionInformationStore (upval), placeId (val), title (ref), description (ref)
                        local v1 = GetVersionInformationStore().getDraft()

                        if v1 ~= nil and v1.placeId == placeId then
                            title = if v1.title ~= "" then v1.title else nil
                            description = if v1.description ~= "" then v1.description else nil
                        end
                    end
                )):andThen(function()
                    -- Line: 420
                    -- upvalues: u85 (upval), publish (val), SaveAndPublish (ref), Stage (upval), a1 (upval)
                    -- upvalues: ContentMaturityUtils (upval), ExperienceGuidelines (upval), u208 (upval), debug (upval)
                    -- upvalues: u53 (upval)
                    if u85 == nil then
                        return publish()
                    end

                    SaveAndPublish = Stage.RefreshEligibility

                    return (u85.refreshEligibility(a1.target.universeId)):andThen(function()
                        -- Line: 425
                        -- upvalues: ContentMaturityUtils (upval), a1 (upval), ExperienceGuidelines (upval)
                        -- upvalues: u208 (upval), debug (upval), SaveAndPublish (upval), Stage (upval), u53 (upval)
                        -- upvalues: publish (upval)
                        if ContentMaturityUtils.isSealBroken(a1.target.universeId)
                            and ContentMaturityUtils.isContentUnrated(a1.target.universeId) then
                            return ((ExperienceGuidelines.getExperienceGuidelinesStore()).refreshDetailedGuidelines(a1.target.universeId)):andThen(
                                function() -- Line: 432; upvalues: u208 (upval)
                                    return u208
                                end,
                                function(a1_2) -- Line: 434; upvalues: debug (upval), a1 (upval), u208 (upval)
                                    debug.log(
                                        "warn",
                                        "build_experience content maturity refresh failed",
                                        {
                                            errorMessage = tostring(a1_2),
                                            universeId = a1.target.universeId,
                                        }
                                    )
                                    return u208
                                end
                            )
                        end

                        SaveAndPublish = Stage.RefreshSummary

                        return (u53.refreshSummary(a1.target.universeId)):andThen(function(a1)
                            -- Line: 449
                            -- upvalues: publish (upval)
                            return publish(a1)
                        end)
                    end)
                end)
            else
                local v3 = GetVersionInformationStore().getDraft()

                if v3 ~= nil and v3.placeId == placeId then
                    title = if v3.title ~= "" then v3.title else nil
                    description = if v3.description ~= "" then v3.description else nil
                end

                if u85 ~= nil then
                    SaveAndPublish = Stage.RefreshEligibility
                    v1 = (u85.refreshEligibility(a1.target.universeId)):andThen(function()
                        -- Line: 425
                        -- upvalues: ContentMaturityUtils (upval), a1 (upval), ExperienceGuidelines (upval)
                        -- upvalues: u208 (upval), debug (upval), SaveAndPublish (ref), Stage (upval), u53 (upval)
                        -- upvalues: publish (val)
                        if ContentMaturityUtils.isSealBroken(a1.target.universeId)
                            and ContentMaturityUtils.isContentUnrated(a1.target.universeId) then
                            return ((ExperienceGuidelines.getExperienceGuidelinesStore()).refreshDetailedGuidelines(a1.target.universeId)):andThen(
                                function() -- Line: 432; upvalues: u208 (upval)
                                    return u208
                                end,
                                function(a1_2) -- Line: 434; upvalues: debug (upval), a1 (upval), u208 (upval)
                                    debug.log(
                                        "warn",
                                        "build_experience content maturity refresh failed",
                                        {
                                            errorMessage = tostring(a1_2),
                                            universeId = a1.target.universeId,
                                        }
                                    )
                                    return u208
                                end
                            )
                        end

                        SaveAndPublish = Stage.RefreshSummary

                        return (u53.refreshSummary(a1.target.universeId)):andThen(function(a1)
                            -- Line: 449
                            -- upvalues: publish (upval)
                            return publish(a1)
                        end)
                    end)
                else
                    v1 = publish()
                end
            end

            ;((v1:andThen(function(a1_2)
                -- Line: 469
                -- upvalues: u208 (upval), FFlagBuildExperienceActionOutcomeTelemetry (upval)
                -- upvalues: ConfigurationActionTelemetry (upval), Action (upval), u208_2 (upval), FailureReason (upval)
                -- upvalues: SaveAndPublish (ref), FFlagBuildExperienceSuggestedContentRating (upval), canEdit (upval)
                -- upvalues: FFlagBuildAdUpsell (upval), GetAdUpsellEventStore (upval), a1 (upval), u33 (ref)
                -- upvalues: GetVersionInformationStore (upval), placeId (val), u48 (upval)
                -- upvalues: FFlagBuildExperiencePlaytestCardPublishCta (upval), BuildContentRating (upval)
                -- upvalues: u118 (upval), suggestedRatingComing (upval), publishSuccess (upval)
                local v1

                if a1_2 == u208 then
                    if FFlagBuildExperienceActionOutcomeTelemetry then
                        ConfigurationActionTelemetry.sendFailure(
                            Action.Publish,
                            u208_2,
                            {reason = FailureReason.RatingRequired, stage = SaveAndPublish}
                        )
                    end

                    return
                end

                if typeof(a1_2) == "table" then
                    v1 = false

                    if a1_2.status == "success" then
                        v1 = false

                        if typeof(a1_2.version) == "string" then
                            v1 = a1_2.version ~= ""
                        end
                    end
                else
                    v1 = false
                end

                if not v1 then
                    error({
                        errorMessage = "save_and_publish expected status=success and a non-empty version; "
                            .. ("got status=%*, version=%*"):format(tostring(a1_2.status), (tostring(a1_2.version))),
                    })
                end

                v1 = FFlagBuildExperienceSuggestedContentRating
                    and canEdit and a1_2.contentRatingRequested == true

                if FFlagBuildExperienceActionOutcomeTelemetry then
                    local sendSuccess = ConfigurationActionTelemetry.sendSuccess
                    local Publish_2 = Action.Publish
                    local v2 = {
                        version = tostring(a1_2.version),
                        ratingComing = tostring(v1),
                        ratingRequested = tostring(a1_2.contentRatingRequested == true),
                    }

                    sendSuccess(Publish_2, u208_2, nil, v2)
                end

                if FFlagBuildAdUpsell then
                    local v3

                    if typeof(a1_2) == "table" then
                        v3 = false

                        if a1_2.status == "success" then
                            v3 = false

                            if typeof(a1_2.version) == "string" then
                                v3 = a1_2.version ~= ""
                            end
                        end
                    else
                        v3 = false
                    end

                    if v3 then
                        GetAdUpsellEventStore(false).reportMenuPublish(a1.target.universeId, a1.target.sessionId, a1_2.version, u33)
                    end
                end

                GetVersionInformationStore().clearDraft(placeId)
                u48.fetchHistory(placeId)

                if FFlagBuildExperiencePlaytestCardPublishCta then
                    u48.fetchLiveVersion(placeId)
                end

                if v1 then
                    BuildContentRating.getBuildContentRatingStore(false).expectRating(a1.target.universeId)
                end

                u118(if not v1 then publishSuccess else if suggestedRatingComing == nil then publishSuccess else suggestedRatingComing)
            end)):catch(function(a1_2)
                -- Line: 515
                -- upvalues: GameConfigurationActions (upval), publishAudienceError (upval), publishError (upval)
                -- upvalues: accountTooNewError (upval), FFlagBuildExperienceSuggestedContentRating (upval)
                -- upvalues: canEdit (upval), GetVersionInformationStore (upval), placeId (val), u48 (upval)
                -- upvalues: FFlagBuildExperiencePlaytestCardPublishCta (upval), BuildContentRating (upval), a1 (upval)
                -- upvalues: getPublishFailure (upval), SaveAndPublish (ref), debug (upval)
                -- upvalues: FFlagBuildExperienceActionOutcomeTelemetry (upval), ConfigurationActionTelemetry (upval)
                -- upvalues: Action (upval), u208_2 (upval), u118 (upval)
                local v1
                local v2 = typeof(a1_2) == "table"
                    and a1_2.stage == GameConfigurationActions.PublishFailureStage.SetAudience

                if v2 then
                    local publishResult = a1_2.publishResult

                    if typeof(publishResult) == "table" then
                        v2 = false

                        if publishResult.status == "success" then
                            v2 = false

                            if typeof(publishResult.version) == "string" then
                                v2 = publishResult.version ~= ""
                            end
                        end
                    else
                        v2 = false
                    end
                end

                local v3 = v1 and a1_2.responseCode == 16
                local v4 = if not v2 then publishError else publishAudienceError

                if v3 then
                    v4 = accountTooNewError
                end

                local v5 = v2
                    and FFlagBuildExperienceSuggestedContentRating
                        and canEdit and a1_2.publishResult.contentRatingRequested == true

                if v2 then
                    GetVersionInformationStore().clearDraft(placeId)
                    u48.fetchHistory(placeId)

                    if FFlagBuildExperiencePlaytestCardPublishCta then
                        u48.fetchLiveVersion(placeId)
                    end

                    if v5 then
                        BuildContentRating.getBuildContentRatingStore(false).expectRating(a1.target.universeId)
                    end
                end

                local v6 = getPublishFailure(a1_2, SaveAndPublish)
                local log = debug.log
                local v7 = {}
                local v8 = if not v1 or a1_2.errorMessage == nil then
                    tostring(a1_2)
                else
                    tostring(a1_2.errorMessage)
                v7.errorMessage = v8
                v7.placeId = placeId
                v7.responseCode = if not v1 then nil else a1_2.responseCode
                v7.stage = v6.stage
                v7.universeId = a1.target.universeId

                log("warn", "build_experience publish failed", v7)

                if FFlagBuildExperienceActionOutcomeTelemetry then
                    local v9
                    local sendFailure = ConfigurationActionTelemetry.sendFailure
                    local Publish = Action.Publish

                    if not v2 then
                        v9 = nil
                    else
                        v9 = {ratingComing = tostring(v5)}
                        v9.ratingRequested = tostring(a1_2.publishResult.contentRatingRequested == true)
                    end

                    sendFailure(Publish, u208_2, v6, nil, v9)
                end

                u118(v4)
            end)):finally(function() -- Line: 571; upvalues: u113 (upval)
                u113(false)
            end)
        end,
        v17
    )
    v16 = ("%*.actions"):format(a1.testId)
    local canPublish = not FFlagBuildCheckGamePermissions or v9.canPublish
    local v19 = React.useRef(nil)
    local v20 = Foundation.Hooks.useTokens()
    local v21 = React.createElement(
        Snackbar_DEPRECATED,
        {
            LayoutOrder = 1,
            ref = useClosableFocusRoot({
                surfaceIdentifier = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.PopUp,
                isOpen = u117 ~= "",
                onClose = u222,
            }),
            title = u117,
            action = if not v1 then nil else {text = share, onActivated = v15},
            onClose = if not (Responsive.usePreferredInput() == Responsive.Input.Directional) then
                u222
            else
                nil,
            testId = ("%*.publish-snackbar"):format(a1.testId),
        }
    )
    local createElement_2 = React.createElement
    local v22 = {
        PublishSnackbar = React.createElement(
            Popover.Root,
            {isOpen = u117 ~= "", testId = ("%*.publish-snackbar-popover"):format(a1.testId)},
            {
                Anchor = React.createElement(
                    Popover.Anchor,
                    {anchorRef = v19}
                ),
                Content = React.createElement(
                    Popover.Content,
                    {
                        hasArrow = false,
                        selectionGroup = false,
                        align = PopoverAlign.Center,
                        backgroundStyle = v20.Color.None,
                        side = PopoverSide.Top,
                    },
                    {Snackbar = v21}
                ),
            }
        ),
    }
    local createElement_6 = React.createElement
    local v23 = {}
    local createElement_7 = React.createElement
    local v24 = {
        LayoutOrder = 1,
        text = if not v8 then publish else updateRating,
        size = InputSize.Medium,
        variant = ButtonVariant.Emphasis,
        fillBehavior = FillBehavior.Fill,
    }
    local v25 = true

    if a1.target.placeId ~= nil then
        v25 = not canPublish
    end

    v24.isDisabled = v25
    v24.isLoading = u112
    v24.onActivated = if not v8 then v18 else v14
    v24.width = UDim.new(1, 0)
    v24.testId = ("%*-publish"):format(v16)
    v23.Publish = createElement_7(Button, v24)
    v23.Preview = if a1.showPreviewButton ~= false then
        React.createElement(
            PreviewButton,
            {
                target = a1.target,
                actionsTestId = v16,
                onPreview = a1.onPreview,
                telemetryIds = u208_2,
            }
        )
    else
        nil
    v22.Actions = createElement_6(
        View,
        {
            LayoutOrder = 2,
            tag = "row gap-small size-full-0 auto-y padding-y-medium",
            ref = v19,
            testId = v16,
        },
        v23
    )
    v22.FriendsOnlyShareDialog = if v11 ~= "friends" or u77 ~= PrivacyType.FriendsOnly then
        nil
    else
        React.createElement(
            FriendsOnlyShareDialog,
            {onCancel = v13, onShare = u255}
        )

    return (createElement_2(
        View,
        {
            LayoutOrder = 3,
            tag = {
                ["col gap-small size-full-0 auto-y"] = true,
                ["bg-surface-0"] = not FFlagBuildPublishNavigationSheet,
            },
        },
        v22
    ))
end