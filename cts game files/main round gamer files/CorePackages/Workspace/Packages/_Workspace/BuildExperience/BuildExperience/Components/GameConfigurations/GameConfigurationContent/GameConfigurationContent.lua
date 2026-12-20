-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.GameConfigurations.GameConfigurationContent.GameConfigurationContent
-- Decompile time: 33.13 ms

local CaptureService = game:GetService("CaptureService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local useOpenWebView = require(Parent.WebViewUtils).useOpenWebView
local useLocalization = Localization.Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)

require(Parent.DataHydration)

local ExperienceGuidelines = require(Parent.DataHydration.ExperienceGuidelines)
local UniverseConfiguration = require(Parent.DataHydration.UniverseConfiguration)
local UniverseActivation = require(Parent.DataHydration.UniverseActivation)
local GameConfigurationLabels = require(BuildExperience.utils.GameConfigurationLabels)
local ArchiveGameDialog = require(BuildExperience.Components.GameConfigurations.ArchiveGameDialog)
local ExperienceShareOverlays = require(BuildExperience.Components.ShareAudience.ExperienceShareOverlays)
local BuildMaturityBanner = require(BuildExperience.Components.GameConfigurations.BuildMaturityBanner.BuildMaturityBanner)
local ContentMaturityUtils = require(BuildExperience.utils.ContentMaturityUtils)
local GameConfigurationActions = require(BuildExperience.utils.GameConfigurationActions)
local refreshPublishEligibility = require(BuildExperience.utils.refreshPublishEligibility)
local useArchiveGameFlow = require(BuildExperience.utils.useArchiveGameFlow)
local useExperienceShareFlow = require(BuildExperience.utils.useExperienceShareFlow)
local useGamePermissions = require(BuildExperience.useGamePermissions)
local GameConfigurationList = require(script.Parent.Parent.GameConfigurationList.GameConfigurationList)
local getPrivatePlaytestersStore = require(Parent.DataHydration.PrivatePlaytesters).getPrivatePlaytestersStore
local FFlagBuildExperiencePrivateInvites = require(BuildExperience.Flags.FFlagBuildExperiencePrivateInvites)
local FFlagBuildExperienceMonetizationNativeUI = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)
local FFlagBuildCheckGamePermissions = require(BuildExperience.Flags.FFlagBuildCheckGamePermissions)
local FFlagBuildExperienceConfigurationRowTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceConfigurationRowTelemetry)
local FFlagBuildExperienceUpdateVerbiage = require(BuildExperience.Flags.FFlagBuildExperienceUpdateVerbiage)
local sendConfigurationRowClick = require(BuildExperience.Telemetry.sendConfigurationRowClick)
local Text = Foundation.Text
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local FFlagMyStatsMediaSelector = SharedFlags.FFlagMyStatsMediaSelector

if FFlagMyStatsMediaSelector then
    FFlagMyStatsMediaSelector = CaptureService.PromptCaptureGalleryPermissionAsync

    if FFlagMyStatsMediaSelector then
        FFlagMyStatsMediaSelector = game:GetEngineFeature("CaptureServiceStartUploadCoreScriptBypass")
    end
end

local PrivacyType = UniverseConfiguration.PrivacyType
local u148 = Signals.createSignal(nil)

return function(a1)
    -- Line: 79
    -- upvalues: useLocalization (val), LocalizationStrings (val), React (val), Localization (val)
    -- upvalues: FFlagBuildCheckGamePermissions (val), useGamePermissions (val), useOpenWebView (val)
    -- upvalues: useArchiveGameFlow (val), FFlagBuildExperiencePrivateInvites (val), useExperienceShareFlow (val)
    -- upvalues: UniverseConfiguration (val), ExperienceGuidelines (val), SignalsReact (val), u148 (val)
    -- upvalues: GameConfigurationLabels (val), PrivacyType (val), UniverseActivation (val), ContentMaturityUtils (val)
    -- upvalues: GameConfigurationActions (val), refreshPublishEligibility (val), FFlagMyStatsMediaSelector (val)
    -- upvalues: IconName (val), getPrivatePlaytestersStore (val), Signals (val)
    -- upvalues: FFlagBuildExperienceMonetizationNativeUI (val), FFlagBuildExperienceConfigurationRowTelemetry (val)
    -- upvalues: sendConfigurationRowClick (val), View (val), GameConfigurationList (val), BuildMaturityBanner (val)
    -- upvalues: FFlagBuildExperienceUpdateVerbiage (val), Text (val), ArchiveGameDialog (val)
    -- upvalues: ExperienceShareOverlays (val)
    -- types: a1: table
    local u746, v1
    local v2 = a1.testId or "game-configuration-content"
    local v3 = useLocalization({
        access = LocalizationStrings.GAME_CONFIGURATION_ACCESS,
        accessAndSharing = LocalizationStrings.GAME_CONFIGURATION_ACCESS_AND_SHARING,
        accessBody = LocalizationStrings.GAME_CONFIGURATION_ACCESS_BODY,
        archiveGame = LocalizationStrings.GAME_CONFIGURATION_ARCHIVE_GAME,
        audience = LocalizationStrings.GAME_CONFIGURATION_AUDIENCE,
        contentRating = LocalizationStrings.GAME_CONFIGURATION_CONTENT_RATING,
        creatorHub = LocalizationStrings.GAME_CONFIGURATION_CREATOR_HUB,
        creatorHubDescription = LocalizationStrings.GAME_CONFIGURATION_CREATOR_HUB_DESCRIPTION,
        gameConfiguration = LocalizationStrings.GAME_CONFIGURATION_GAME_CONFIGURATION,
        gameConfigurationBody = LocalizationStrings.GAME_CONFIGURATION_GAME_CONFIGURATION_BODY,
        salesOptions = LocalizationStrings.GAME_CONFIGURATION_SALES_OPTIONS,
        friendsOnlyAudience = LocalizationStrings.GAME_CONFIGURATION_AUDIENCE_FRIENDS_ONLY,
        gameDetails = LocalizationStrings.GAME_CONFIGURATION_GAME_DETAILS,
        gameDetailsBody = LocalizationStrings.GAME_CONFIGURATION_GAME_DETAILS_BODY,
        iconAndThumbnails = LocalizationStrings.GAME_CONFIGURATION_ICON_AND_THUMBNAILS,
        loading = LocalizationStrings.GAME_CONFIGURATION_LOADING,
        moreSettings = LocalizationStrings.GAME_CONFIGURATION_MORE_SETTINGS,
        privateAudience = LocalizationStrings.GAME_CONFIGURATION_AUDIENCE_PRIVATE,
        privateInvitesRowDescription = LocalizationStrings.PRIVATE_INVITES_ROW_DESCRIPTION,
        privateInvitesRowLoadError = LocalizationStrings.PRIVATE_INVITES_ROW_LOAD_ERROR,
        privateInvitesRowTitle = LocalizationStrings.PRIVATE_INVITES_ROW_TITLE,
        privateInvitesRowTitleEmpty = LocalizationStrings.PRIVATE_INVITES_ROW_TITLE_EMPTY,
        privateInvitesShareLink = LocalizationStrings.PRIVATE_INVITES_SHARE_LINK,
        publicAudience = LocalizationStrings.GAME_CONFIGURATION_AUDIENCE_PUBLIC,
        questionnaireRequiredBanner = LocalizationStrings.GAME_CONFIGURATION_QUESTIONNAIRE_REQUIRED_BANNER,
        titleAndDescription = LocalizationStrings.GAME_CONFIGURATION_TITLE_AND_DESCRIPTION,
        unknownAudience = LocalizationStrings.GAME_CONFIGURATION_AUDIENCE_UNKNOWN,
    })
    local v4 = React.useContext(Localization.LocalizationRoactContext)
    local access = v3.access
    local accessAndSharing = v3.accessAndSharing
    local accessBody = v3.accessBody
    local archiveGame = v3.archiveGame
    local audience = v3.audience
    local contentRating = v3.contentRating
    local creatorHub = v3.creatorHub
    local creatorHubDescription = v3.creatorHubDescription
    local friendsOnlyAudience = v3.friendsOnlyAudience
    local gameDetails = v3.gameDetails
    local gameDetailsBody = v3.gameDetailsBody
    local iconAndThumbnails = v3.iconAndThumbnails
    local loading = v3.loading
    local privateAudience = v3.privateAudience
    local privateInvitesRowDescription = v3.privateInvitesRowDescription
    local privateInvitesRowLoadError = v3.privateInvitesRowLoadError
    local privateInvitesRowTitle = v3.privateInvitesRowTitle
    local privateInvitesRowTitleEmpty = v3.privateInvitesRowTitleEmpty
    local privateInvitesShareLink = v3.privateInvitesShareLink
    local publicAudience = v3.publicAudience
    local questionnaireRequiredBanner = v3.questionnaireRequiredBanner
    local titleAndDescription = v3.titleAndDescription
    local unknownAudience = v3.unknownAudience
    local v5 = if not FFlagBuildCheckGamePermissions then
        nil
    else
        useGamePermissions({universeId = a1.universeId, isNewGame = a1.isNewGame})
    local canPublish = not FFlagBuildCheckGamePermissions

    if not canPublish then
        canPublish = v5.canPublish
    end

    local canMonetize = not FFlagBuildCheckGamePermissions or v5.canMonetize
    local canViewOnCreatorHub = not FFlagBuildCheckGamePermissions

    if not canViewOnCreatorHub then
        canViewOnCreatorHub = v5.canViewOnCreatorHub
    end

    local u108 = useOpenWebView()
    local u111 = useArchiveGameFlow({context = "settings"})
    local v6 = if not FFlagBuildExperiencePrivateInvites then
        nil
    else
        useExperienceShareFlow(a1.universeId, a1.placeId)
    local onShare = if v6 == nil then nil else v6.onShare
    local useMemo = React.useMemo
    local v7 = {a1.universeId}
    local v8 = useMemo(
        function() -- Line: 150; upvalues: UniverseConfiguration (upval), a1 (val)
            return UniverseConfiguration.getUniverseConfigurationStore().getAndFetchConfiguration(a1.universeId)
        end,
        v7
    )
    local useMemo_2 = React.useMemo
    local v9 = {a1.universeId}
    local v10 = useMemo_2(
        function()
            -- Line: 157
            -- upvalues: FFlagBuildExperiencePrivateInvites (upval), UniverseConfiguration (upval), a1 (val)
            if not FFlagBuildExperiencePrivateInvites then
                return nil
            end

            return UniverseConfiguration.getUniverseConfigurationStore().getAndFetchSummary(a1.universeId)
        end,
        v9
    )
    local useMemo_3 = React.useMemo
    local v11 = {a1.universeId}
    v7 = useMemo_3(
        function() -- Line: 163; upvalues: ExperienceGuidelines (upval), a1 (val)
            return ExperienceGuidelines.getExperienceGuidelinesStore().getAndFetchDetailedGuidelines(a1.universeId)
        end,
        v11
    )
    v9 = SignalsReact.useSignalState(v8.data)
    v11 = SignalsReact.useSignalState(if v10 == nil then u148 else v10.data)
    local v12 = SignalsReact.useSignalState(v7.data)
    local v13 = false

    if v11 ~= nil then
        v13 = v11.creatorType == "Group"
    end

    local v14 = if not v9 then nil else GameConfigurationLabels.getAudience(v9)
    local u234 = if v9 ~= nil then
        if v14 ~= PrivacyType.Private then
            if v14 ~= PrivacyType.Public then
                if v14 ~= PrivacyType.FriendsOnly then
                    GameConfigurationLabels.getAudienceText(v9) or unknownAudience
                else
                    friendsOnlyAudience
            else
                publicAudience
        else
            privateAudience
    else
        loading
    local v15 = nil
    local useMemo_4 = React.useMemo
    local v16 = {a1.universeId}
    local v17 = SignalsReact.useSignalState(
        (useMemo_4(
            function() -- Line: 188; upvalues: UniverseActivation (upval), a1 (val)
                return UniverseActivation.getUniverseActivationStore().getAndFetchEligibility(a1.universeId)
            end,
            v16
        )).data
    )
    local useMemo_5 = React.useMemo
    local v18 = {v17, a1.universeId}
    v16 = useMemo_5(
        function() -- Line: 192; upvalues: ContentMaturityUtils (upval), a1 (val)
            return ContentMaturityUtils.isSealBroken(a1.universeId)
        end,
        v18
    )
    local useMemo_6 = React.useMemo
    local v19 = {v17, a1.universeId}
    local v20 = useMemo_6(
        function() -- Line: 195; upvalues: ContentMaturityUtils (upval), a1 (val)
            return ContentMaturityUtils.isContentUnrated(a1.universeId)
        end,
        v19
    )
    local provisionalRating = if not v17 then nil else v17.provisionalRating

    if v16 and v20 then
        v15 = questionnaireRequiredBanner
    end

    local u306 = GameConfigurationLabels.getContentMaturityText(v12, provisionalRating, v20 and not v16)
        or loading
    local useCallback = React.useCallback
    local v21 = {creatorHub, u108, a1.universeId}
    local u339 = useCallback(
        function() -- Line: 212; upvalues: u108 (val), GameConfigurationActions (upval), a1 (val), creatorHub (val)
            u108(GameConfigurationActions.getCreatorHubConfigureUrl(a1.universeId), creatorHub)
        end,
        v21
    )
    local useCallback_2 = React.useCallback
    local v22 = {creatorHub, u108, a1.universeId}
    local u347 = useCallback_2(
        function()
            -- Line: 216
            -- upvalues: u108 (val), GameConfigurationActions (upval), a1 (val), creatorHub (val)
            -- upvalues: refreshPublishEligibility (upval)
            u108(
                GameConfigurationActions.getExperienceQuestionnaireUrl(a1.universeId),
                creatorHub,
                function() -- Line: 217; upvalues: refreshPublishEligibility (upval), a1 (upval)
                    refreshPublishEligibility(a1.universeId)
                end
            )
        end,
        v22
    )
    local useMemo_7 = React.useMemo
    local v23 = {
        canViewOnCreatorHub,
        u339,
        a1.experienceName,
        a1.onOpenMediaSelectionPage,
        a1.onOpenTitleDescriptionPage,
        iconAndThumbnails,
        titleAndDescription,
    }
    v21 = useMemo_7(
        function()
            -- Line: 223
            -- upvalues: iconAndThumbnails (val), FFlagMyStatsMediaSelector (upval), IconName (upval), a1 (val)
            -- upvalues: u339 (val), canViewOnCreatorHub (val), titleAndDescription (val)
            return {
                {
                    id = "icon-thumbnails",
                    title = iconAndThumbnails,
                    trailingIcon = if not FFlagMyStatsMediaSelector then IconName.ArrowUpRightFromSquare else nil,
                    onActivated = if not FFlagMyStatsMediaSelector then u339 else a1.onOpenMediaSelectionPage,
                    isDisabled = not FFlagMyStatsMediaSelector and not canViewOnCreatorHub,
                },
                {
                    id = "title-description",
                    title = titleAndDescription,
                    description = a1.experienceName,
                    onActivated = a1.onOpenTitleDescriptionPage,
                },
            }
        end,
        v23
    )
    local onOpenPlaytestPicker = a1.onOpenPlaytestPicker
    local onOpenPlaytestManagement = a1.onOpenPlaytestManagement
    local u407 = FFlagBuildExperiencePrivateInvites

    if u407 then
        u407 = false

        if onOpenPlaytestPicker ~= nil then
            u407 = false

            if onOpenPlaytestManagement ~= nil then
                u407 = not v13
            end
        end
    end

    local useMemo_8 = React.useMemo
    local v24 = {u407, a1.universeId}
    local u416 = useMemo_8(
        function() -- Line: 261; upvalues: u407 (val), getPrivatePlaytestersStore (upval), a1 (val)
            if not u407 then
                return nil
            end

            return getPrivatePlaytestersStore(false).getAndFetchInvitedPlayers(a1.universeId)
        end,
        v24
    )
    local v25 = {u416}
    v24 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 268; upvalues: Signals (upval), u416 (val)
                return Signals.createComputed(function(a1) -- Line: 269; upvalues: u416 (upval)
                    if u416 ~= nil then
                        return #u416.players(a1)
                    end

                    return 0
                end)
            end,
            v25
        ))
    )
    local v26 = {u416}
    local v27 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 275; upvalues: Signals (upval), u416 (val)
                return Signals.createComputed(function(a1) -- Line: 276; upvalues: u416 (upval)
                    if u416 ~= nil then
                        return (u416.status(a1))
                    end

                    return "NotReady"
                end)
            end,
            v26
        ))
    )
    local MAX_INVITES = (getPrivatePlaytestersStore(false)).MAX_INVITES
    local u541 = nil

    if u407 then
        if v27 ~= "Ready" then
            u541 = {
                id = "playtest",
                title = privateInvitesRowTitle,
                description = if v27 ~= "Failed" then loading else privateInvitesRowLoadError,
            }
        else
            v1 = nil

            if v24 > 0 then
                v1 = v4:Format(
                    LocalizationStrings.PRIVATE_INVITES_SENT,
                    {INVITED_COUNT = v24, MAX_INVITES = MAX_INVITES}
                )
            end

            u541 = if not (v24 > 0) then
                {
                    id = "playtest",
                    title = privateInvitesRowTitleEmpty,
                    description = privateInvitesRowDescription,
                    onActivated = onOpenPlaytestPicker,
                }
            else
                {
                    id = "playtest",
                    title = privateInvitesRowTitle,
                    description = v1,
                    onActivated = onOpenPlaytestManagement,
                }
        end
    end

    local useMemo_11 = React.useMemo
    local v28 = {
        u234,
        canPublish,
        u306,
        u347,
        u541,
        onShare,
        a1.onOpenAudiencePage,
        audience,
        contentRating,
        privateInvitesShareLink,
    }
    v1 = useMemo_11(
        function()
            -- Line: 326
            -- upvalues: audience (val), u234 (ref), a1 (val), canPublish (val), u541 (ref)
            -- upvalues: privateInvitesShareLink (val), onShare (val), contentRating (val), u306 (val), IconName (upval)
            -- upvalues: u347 (val)
            local v1 = {
                {
                    id = "audience",
                    title = audience,
                    description = u234,
                    onActivated = a1.onOpenAudiencePage,
                    isDisabled = not canPublish,
                },
            }

            if u541 ~= nil then
                table.insert(v1, u541)

                table.insert(
                    v1,
                    {
                        id = "playtest-share-link",
                        title = privateInvitesShareLink,
                        onActivated = onShare,
                    }
                )
            end

            table.insert(
                v1,
                {
                    id = "content-rating",
                    title = contentRating,
                    description = u306,
                    trailingIcon = IconName.ArrowUpRightFromSquare,
                    onActivated = u347,
                }
            )

            return v1
        end,
        v28
    )
    local v29 = {canViewOnCreatorHub, creatorHub, creatorHubDescription, u339}
    local v30 = React.useMemo(
        function()
            -- Line: 372
            -- upvalues: creatorHub (val), creatorHubDescription (val), IconName (upval), u339 (val)
            -- upvalues: canViewOnCreatorHub (val)
            return {
                {
                    id = "creator-hub",
                    title = creatorHub,
                    description = creatorHubDescription,
                    trailingIcon = IconName.ArrowUpRightFromSquare,
                    onActivated = u339,
                    isDisabled = not canViewOnCreatorHub,
                },
            }
        end,
        v29
    )
    v28 = {}

    if FFlagBuildExperienceMonetizationNativeUI then
        table.insert(
            v28,
            {
                id = "sales-options",
                title = v3.salesOptions,
                onActivated = a1.onOpenMonetizationPage,
                isDisabled = not canMonetize,
            }
        )
    end

    v29 = FFlagBuildExperienceMonetizationNativeUI

    if not FFlagBuildExperienceConfigurationRowTelemetry then
        u746 = nil
    else
        local useCallback_3 = React.useCallback
        local v31 = {a1.universeId, a1.placeId, a1.sessionId}
        u746 = useCallback_3(
            function(a1_2) -- Line: 397; upvalues: sendConfigurationRowClick (upval), a1 (val); types: a1_2: string
                sendConfigurationRowClick(
                    "settings",
                    {
                        universeId = a1.universeId,
                        placeId = a1.placeId,
                        sessionId = a1.sessionId,
                    },
                    a1_2
                )
            end,
            v31
        )
    end

    local useCallback_4 = React.useCallback
    local v32 = {u111.requestArchive, a1.universeId, u746}
    local v33 = useCallback_4(
        function()
            -- Line: 406
            -- upvalues: FFlagBuildExperienceConfigurationRowTelemetry (upval), u746 (val), u111 (val), a1 (val)
            if FFlagBuildExperienceConfigurationRowTelemetry and u746 ~= nil then
                u746("archive-game")
            end

            u111.requestArchive(a1.universeId)
        end,
        v32
    )
    local createElement = React.createElement
    local v34 = {
        tag = "col gap-xlarge size-full-0 auto-y padding-y-large",
        LayoutOrder = a1.layoutOrder,
        testId = v2,
    }
    local v35 = {
        GameDetails = React.createElement(
            GameConfigurationList,
            {
                layoutOrder = 1,
                title = gameDetails,
                body = gameDetailsBody,
                rows = v21,
                onRowActivated = u746,
                testId = ("%*-game-details"):format(v2),
            }
        ),
    }
    v35.Access = React.createElement(
        View,
        {LayoutOrder = 2, tag = "col gap-medium size-full-0 auto-y"},
        {
            Configuration = React.createElement(
                GameConfigurationList,
                {
                    layoutOrder = 1,
                    title = if not u407 then access else accessAndSharing,
                    body = accessBody,
                    rows = v1,
                    onRowActivated = u746,
                    testId = ("%*-access"):format(v2),
                }
            ),
            BuildMaturityBanner = if v15 == nil then nil else React.createElement(
                BuildMaturityBanner,
                {text = v15}
            ),
        }
    )
    v35.GameConfiguration = if not v29 then
        nil
    else
        React.createElement(
            GameConfigurationList,
            {
                layoutOrder = 3,
                title = v3.gameConfiguration,
                body = v3.gameConfigurationBody,
                rows = v28,
                onRowActivated = u746,
                testId = ("%*-game-configuration"):format(v2),
            }
        )
    local createElement_7 = React.createElement
    local v36 = {layoutOrder = if not v29 then 3 else 4}
    local moreSettings = if not FFlagBuildExperienceUpdateVerbiage then creatorHub else v3.moreSettings
    v36.title = moreSettings
    v36.rows = v30
    v36.onRowActivated = u746
    v36.testId = ("%*-creator-hub"):format(v2)
    v35.CreatorHub = createElement_7(GameConfigurationList, v36)
    v35.ArchiveGame = React.createElement(
        View,
        {
            tag = "row align-y-center size-full-0 auto-y padding-large stroke-standard stroke-default radius-large bg-surface-0",
            LayoutOrder = if not v29 then 4 else 5,
            onActivated = v33,
            stateLayer = {},
            testId = ("%*-archive-game"):format(v2),
        },
        {
            Label = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "fill auto-y text-title-medium text-align-x-left content-default",
                    Text = archiveGame,
                }
            ),
        }
    )
    v35.ArchiveDialog = React.createElement(
        ArchiveGameDialog,
        {isOpen = u111.isOpen, onArchive = u111.confirm, onCancel = u111.cancel}
    )
    v35.ShareOverlays = if not FFlagBuildExperiencePrivateInvites or v6 == nil then
        nil
    else
        React.createElement(
            ExperienceShareOverlays,
            {
                activeDialog = v6.activeDialog,
                hasShareError = v6.hasShareError,
                onCancel = v6.onCancelDialog,
                onConfirmFriends = v6.onConfirmFriends,
                onConfirmPlaytesters = v6.onConfirmPlaytesters,
            }
        )

    return (createElement(View, v34, v35))
end