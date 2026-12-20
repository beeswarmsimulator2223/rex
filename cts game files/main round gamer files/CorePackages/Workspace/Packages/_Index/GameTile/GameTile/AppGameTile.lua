-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.AppGameTile
-- Decompile time: 160.17 ms

local ContentProvider = game:GetService("ContentProvider")
local GameTile = script:FindFirstAncestor("GameTile")
local GridTileIconTextFooter = require(GameTile.Footer.GridTileIconTextFooter)
local GridTileFriendFooter = require(GameTile.Footer.GridTileFriendFooter).GridTileFriendFooter
local GridTileTextFooter = require(GameTile.Footer.GridTileTextFooter)
local GameStats = require(GameTile.Footer.GameStats)
local GridTileSponsoredFooter = require(GameTile.Footer.GridTileSponsoredFooter)
local RatingWithGenreFooter = require(GameTile.Footer.RatingWithGenreFooter)
local GameTileThumbnailBadges = require(GameTile.Overlays.GameTileThumbnailBadges)
local GameTileIarcRatingIcon = require(GameTile.Overlays.GameTileIarcRatingIcon)
local resolveIarcRatingIcon = require(GameTile.Overlays.resolveIarcRatingIcon)
local sortFriendsByPresenceAndRecencyFactory = require(GameTile.sortFriendsByPresenceAndRecencyFactory)
local OpenCentralOverlayForPlacesList = require(GameTile.OpenCentralOverlayForPlacesList)
local GameTileView = require(GameTile.GameTileView)
local AppExperienceActionRow = require(GameTile.AppExperienceActionRow)
local GameTileConstants = require(GameTile.GameTileConstants)
local OpenSponsoredTooltip = require(GameTile.OpenSponsoredTooltip)
local GameTileTypes = require(GameTile.GameTileTypes)
local useIsHoveredTile = require(GameTile.useIsHoveredTile)
local HoverTileCoordinator = require(GameTile.HoverTileCoordinator)
local getGameTileLayoutData = require(GameTile.getGameTileLayoutData)
local GameTileViewConfig = require(GameTile.GameTileViewConfig)
local useHasInGameFriends = require(GameTile.useHasInGameFriends)
local useInGameUserIds = require(GameTile.useInGameUserIds)
local useValidTileBadges = require(GameTile.Overlays.useValidTileBadges)
local GameTileVideoThumbnail = require(GameTile.GameTileVideoThumbnail)
local VideoEndReason = require(GameTile.Video.Analytics.VideoEndReason)
local GameVideoPlaybackDetector = require(GameTile.Video.GameVideoPlaybackDetector)
local useHasVideoThumbnailSelector = require(GameTile.Video.useHasVideoThumbnailSelector)
local getLayoutDataVideo = require(GameTile.getLayoutDataVideo)
local formatExperienceIcon = require(GameTile.formatExperienceIcon)
local formatExperienceThumbnail = require(GameTile.formatExperienceThumbnail)
local HiddenTileContent = require(GameTile.HiddenGameTile.HiddenTileContent)
local ItemLayoutDataParsingUtils = require(GameTile.ItemLayoutDataParsingUtils)
local Parent = GameTile.Parent
local GameCollectionItemTypes = require(Parent.DiscoveryTypes).GameCollectionItemTypes
local AppBlox = require(Parent.AppBlox)
local React = require(Parent.React)
local None = React.None
local Roact = require(Parent.Roact)
local RoactRodux = require(Parent.RoactRodux)
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local RoactServices = require(Parent.RoactServices).RoactServices
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local VideoUtils = require(Parent.VideoUtils)
local t = require(Parent.t)
local UIBlox = require(Parent.UIBlox)
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppGameTileNotInterestedDirectAction = SharedFlags.FFlagLuaAppGameTileNotInterestedDirectAction
local FFlagSignalsNavP3fGameDetails = SharedFlags.FFlagSignalsNavP3fGameDetails
local withStyle = UIBlox.Style.withStyle
local Images = UIBlox.App.ImageSet.Images
local AspectRatioModeEnum = UIBlox.App.Tile.AspectRatioModeEnum
local ImpressionsTagUtility = require(Parent.Impressions).ImpressionsTagUtility
local useUiModeInfo = require(Parent.RobloxAppHooks).useUiModeInfo
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local UiMode = require(Parent.RobloxAppEnums).UiMode
local memoize = require(Parent.AppCommonLib).memoize
local IntervalPerformanceTracker = require(Parent.IntervalPerformanceTracker).IntervalPerformanceTracker
local GameInfosReducer = require(Parent.GameInfosRodux).GameInfosReducer
local toLegacyGameInfoModel = require(Parent.GameInfosRodux).toLegacyGameInfoModel
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector

require(Parent.DataHydration)

local GameHydrationReact = require(Parent.GameHydrationReact)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local getOverflowMenuSignalStore = AppBlox.getOverflowMenuSignalStore
local useOverflowMenuOpen = AppBlox.useOverflowMenuOpen
local useTriggerFeedback = require(Parent.InteractionFeedback).useTriggerFeedback
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local gameTileOverflowMenuAction = DiscoveryAnalytics.Events.gameTileOverflowMenuAction
local sponsoredGamesRecordClick = DiscoveryAnalytics.Requests.sponsoredGamesRecordClick
local Responsive = require(Parent.Responsive)
local usePreferredInput = Responsive.usePreferredInput
local useTagAsViewportAutoplayCandidate = VideoUtils.useTagAsViewportAutoplayCandidate
local DiscoveryAppLaunchTracker = require(Parent.AppLaunchTracker).DiscoveryAppLaunchTracker
local GetFFlagEnableNavigationPerformanceIntervals = require(Parent.SharedFlags).GetFFlagEnableNavigationPerformanceIntervals
local FFlagLuaAppMigrateGameTileHoverFixes = require(Parent.SharedFlags).FFlagLuaAppMigrateGameTileHoverFixes
local FFlagLuaAppMigrateGameTileFixConsoleMetadataText = require(Parent.SharedFlags).FFlagLuaAppMigrateGameTileFixConsoleMetadataText
local FFlagLuaAppUnifyPlayButtonTile = require(Parent.SharedFlags).FFlagLuaAppUnifyPlayButtonTile
local FFlagLuaAppEdpMediaGalleryVideoPreview = require(Parent.SharedFlags).FFlagLuaAppEdpMediaGalleryVideoPreview
local FFlagLuaAppEdpMediaGalleryFullScreen = require(Parent.SharedFlags).FFlagLuaAppEdpMediaGalleryFullScreen
local FFlagLuaAppGameDetailsAttributionFix = require(Parent.SharedFlags).FFlagLuaAppGameDetailsAttributionFix
local FFlagLuaAppMigrateGameTileActiveFriendsHydrationFix = require(Parent.SharedFlags).FFlagLuaAppMigrateGameTileActiveFriendsHydrationFix
local FFlagGameTileMigrateOffLegacyPresence = require(Parent.SharedFlags).FFlagGameTileMigrateOffLegacyPresence
local useGetOnlineFriendsByUniverseId = if not FFlagGameTileMigrateOffLegacyPresence then
    nil
else
    require(Parent.FriendsHydrationReact).useGetOnlineFriendsByUniverseId
local FFlagLuaAppEnableReportExperience = require(Parent.SharedFlags).FFlagLuaAppEnableReportExperience
local FFlagLuaAppNarrowTileHideRating = require(Parent.SharedFlags).FFlagLuaAppNarrowTileHideRating
local FFlagLuaAppNarrowTileHidePlayerCount = require(Parent.SharedFlags).FFlagLuaAppNarrowTileHidePlayerCount
local FIntLuaAppGameTileVideoDwellTimeInSec = require(Parent.SharedFlags).FIntLuaAppGameTileVideoDwellTimeInSec
local FIntLuaAppGameTileVideoVisiblePercent = require(Parent.SharedFlags).FIntLuaAppGameTileVideoVisiblePercent
local FFlagLuaAppTileVideoCandidateOnly = require(Parent.SharedFlags).FFlagLuaAppTileVideoCandidateOnly
local FFlagLuaAppOneByTwoHoverIdleAutoplay = require(Parent.SharedFlags).FFlagLuaAppOneByTwoHoverIdleAutoplay
local FFlagLuaAppVideoTileDisableActivation = require(Parent.SharedFlags).FFlagLuaAppVideoTileDisableActivation
local FFlagLuaAppFixHiddenTileVideoCleanup = require(Parent.SharedFlags).FFlagLuaAppFixHiddenTileVideoCleanup
local FFlagLuaAppUsePrevalidatedVideoGamePlayability = require(Parent.SharedFlags).FFlagLuaAppUsePrevalidatedVideoGamePlayability
local FFlagLuaAppContinueSortInstantPlay = require(Parent.SharedFlags).FFlagLuaAppContinueSortInstantPlay
local FFlagLuaAppGameTileExtractGameDetailsCallback = require(Parent.SharedFlags).FFlagLuaAppGameTileExtractGameDetailsCallback
local InstantPlayLauncher = require(GameTile.InstantPlayLauncher)
local InstantPlayButton = require(GameTile.InstantPlayButton)
local FFlagLuaAppGenreRatingFooter = require(Parent.SharedFlags).FFlagLuaAppGenreRatingFooter
local FFlagLuaAppGameTileSelectionVideoPlayback = require(Parent.SharedFlags).FFlagLuaAppGameTileSelectionVideoPlayback
local FFlagLuaAppSuppressVideoDetectorDuringScroll = require(Parent.SharedFlags).FFlagLuaAppSuppressVideoDetectorDuringScroll
local FFlagLuaAppHomeThumbnailPrefetch = require(Parent.SharedFlags).FFlagLuaAppHomeThumbnailPrefetch
local FFlagLuaAppHomeMomentVideoFallback = require(Parent.SharedFlags).FFlagLuaAppHomeMomentVideoFallback
local FFlagLuaAppNonSduiStandardTileIarcRatingIcon = require(Parent.SharedFlags).FFlagLuaAppNonSduiStandardTileIarcRatingIcon
local FFlagLuaAppNonSduiStandardTileSuppressAgeRatingText = require(GameTile.Flags.FFlagLuaAppNonSduiStandardTileSuppressAgeRatingText)
local u377 = game:DefineFastInt("StandardTileIarcFullIconHeight", 68)
local u383 = game:DefineFastInt("StandardTileIarcMinimizedIconHeight", 40)
local u389 = game:DefineFastInt("StandardTileIarcMobileFullIconHeight", 52)
local u395 = game:DefineFastInt("StandardTileIarcMobileMinimizedIconHeight", 34)
local resolveGameTileThumbnailUri = if not FFlagLuaAppHomeThumbnailPrefetch then
    nil
else
    require(GameTile.resolveGameTileThumbnailUri)
local VideoPlaybackCoordinator = require(Parent.VideoUtils).VideoPlaybackCoordinator
local GameTileContextualActions = require(GameTile.GameTileContextualActions)
local GameTileOverflowMenu = require(GameTile.GameTileOverflowMenu)
local getAvailableGameTileOverflowMenuItems = require(GameTile.getAvailableGameTileOverflowMenuItems)
local u415 = {}

game:DefineFastInt("LuaAppGameTileHoverDelayMs", 130)

local function getHoverDelay() -- Line: 154
    return game:GetFastInt("LuaAppGameTileHoverDelayMs") / 1000
end

local u425 = if not FFlagLuaAppContinueSortInstantPlay then
    nil
else
    {
        Treatment1 = "SDUI.InstantPlay.Treatment1",
        Treatment2 = "SDUI.InstantPlay.Treatment2",
        Treatment3 = "SDUI.InstantPlay.Treatment3",
    }
local u435 = if not FFlagLuaAppContinueSortInstantPlay then
    nil
else
    {
        [u425.Treatment1] = true,
        [u425.Treatment2] = true,
        [u425.Treatment3] = true,
    }
local u440 = if not FFlagLuaAppContinueSortInstantPlay then
    nil
else
    table.freeze({isActive = false, isTreatment1 = false, isTreatment2 = false, isTreatment3 = false})
local u448 = if not FFlagLuaAppContinueSortInstantPlay then
    nil
else
    function(a1, a2) -- Line: 185; upvalues: u435 (val), u440 (val), u425 (val); types: a1: boolean?, a2: string?
        local v1 = false

        if a1 == true then
            v1 = false

            if a2 ~= nil then
                v1 = u435[a2] == true
            end
        end

        if not v1 then
            return u440
        end

        return {
            isActive = true,
            isTreatment1 = a2 == u425.Treatment1,
            isTreatment2 = a2 == u425.Treatment2,
            isTreatment3 = a2 == u425.Treatment3,
        }
    end
local v1 = Roact.PureComponent:extend("AppGameTile")
local strictInterface = t.strictInterface
local v2 = {
    entry = t.table,
    reportGameDetailOpened = t.callback,
    reportExperienceLaunched = t.optional(t.callback),
    Size = t.optional(t.union(t.UDim2, t.table)),
    ZIndex = t.optional(t.number),
    useHoverTile = t.optional(t.boolean),
    hasBackground = t.boolean,
    useGridTile = t.boolean,
    playerCountStyle = t.optional(t.string),
    isSponsoredFooterAllowed = t.optional(t.boolean),
    isSponsoredRatingFooterAllowed = t.optional(t.boolean),
    useExperienceTileMetadata = t.boolean,
    hideGameStats = t.optional(t.boolean),
    gameTileLayoutType = t.optional(t.string),
    topicId = t.optional(t.string),
    playButtonStyle = t.optional(t.string),
    onGuiStateChanged = t.optional(t.callback),
    isDisabled = t.optional(t.boolean),
    onActivated = t.optional(t.callback),
}
local callback = if not FFlagLuaAppGameTileSelectionVideoPlayback then
    t.optional(t.callback)
else
    t.callback
v2.onSelectionGained = callback
local callback_2 = if not FFlagLuaAppGameTileSelectionVideoPlayback then
    t.optional(t.callback)
else
    t.callback
v2.onSelectionLost = callback_2
v2.friendFooterEnabled = t.optional(t.boolean)
v2.index = t.optional(t.number)
v2.layoutOrder = t.optional(t.number)
v2.source = t.optional(t.string)
v2.referralSource = t.optional(t.string)
v2.onPeekViewClosed = t.optional(t.callback)
v2.rowNum = t.optional(t.number)
v2.showFriendActivity = t.boolean
v2.contentTextLineCount = t.optional(t.number)
v2.metadataTextLineCount = t.optional(t.number)
v2.thumbnailAspectRatioOverride = t.optional(t.string)
v2.impressionsTag = t.optional(t.string)
v2.launchExperienceEventContext = t.optional(t.string)
v2.navigateToGameDetails = t.callback
v2.isContained = t.optional(t.boolean)
v2.hideTitle = t.optional(t.boolean)
v2.hideMetadata = t.optional(t.boolean)
v2.textSizeOffset = t.optional(t.number)
v2.foundationTokens = t.optional(t.table)
v2.videoAnalytics = t.optional(t.table)
v2.hasPrevalidatedVideoGamePlayability = if not FFlagLuaAppUsePrevalidatedVideoGamePlayability then
    nil
else
    t.optional(t.boolean)
v2.videoPlaybackContext = t.optional(t.table)
v2.SelectionOrder = t.optional(t.number)
v2.enableExplicitFeedback = t.optional(t.boolean)
v2.setGameHidden = t.optional(t.callback)
v2.appPage = t.optional(t.string)
v2.isHidden = t.optional(t.boolean)
v2.isNarrowScreenXSmall = t.optional(t.boolean)
v2.sponsoredUserCohort = t.optional(t.string)
v2.enableSponsoredFeedback = t.optional(t.boolean)
v2.availableMenuItems = t.optional(t.table)
v2.enableReportAd = t.optional(t.boolean)
v2.enableReportExperience = if not FFlagLuaAppEnableReportExperience then
    nil
else
    t.optional(t.boolean)
v2.compactMetadataFormat = t.optional(t.boolean)
v2.hideRating = if not FFlagLuaAppNarrowTileHideRating then nil else t.optional(t.boolean)
v2.hidePlayerCount = if not FFlagLuaAppNarrowTileHidePlayerCount then
    nil
else
    t.optional(t.boolean)
v2.game = t.optional(t.table)
v2.universeId = t.string
v2.navigationUniverseId = t.optional(t.string)
v2.name = t.optional(t.string)
v2.friendActivityTitle = t.optional(t.string)
v2.friendVisitedString = t.optional(t.string)
v2.imageThumbnail = t.string
v2.wideThumbnail = t.optional(t.string)
v2.videoThumbnail = t.optional(t.string)
v2.videoAccessContext = if not FFlagLuaAppHomeMomentVideoFallback then
    nil
else
    t.optional(t.string)
v2.friendVisits = t.table
v2.hidePlayButton = t.boolean
v2.footerLayoutData = t.optional(t.table)
v2.openContextualMenu = t.callback
v2.openSponsoredTooltip = t.callback
v2.networking = t.callback
v2.hoverRef = t.table
v2.isHoverSupported = t.optional(t.boolean)
v2.isHovered = t.optional(t.boolean)
v2.gameIconUrl = t.optional(t.string)
v2.isSelected = if not FFlagLuaAppGameTileSelectionVideoPlayback then nil else t.boolean
v2.isVideoPlaying = t.boolean
v2.tileBadges = t.optional(t.table)
v2.users = t.optional(t.table)
v2.inGameUsersByGame = t.optional(t.table)
v2.hasInGameFriends = t.boolean
v2.inGameUserIds = if not FFlagLuaAppMigrateGameTileActiveFriendsHydrationFix then nil else t.table
v2.badgeOverride = t.optional(t.table)
v2.forceHideAgeRatings = t.optional(t.boolean)
v2.onGameTileActivated = if not FFlagLuaAppGameDetailsAttributionFix then
    nil
else
    t.optional(t.callback)
v2.recordSponsoredGameClick = if not FFlagLuaAppGameDetailsAttributionFix then
    nil
else
    t.optional(t.callback)
v2.overflowMenuOpen = t.optional(t.boolean)
v2.hoverKey = t.optional(t.string)
v2.triggerFeedback = t.callback
v2.videoPlaybackDetector = t.optional(t.table)
v2.enableInstantPlay = if not FFlagLuaAppContinueSortInstantPlay then
    nil
else
    t.optional(t.boolean)
v2.instantPlayTreatment = if not FFlagLuaAppContinueSortInstantPlay then
    nil
else
    t.optional(t.string)
v2.isTouchPreferredInput = if not FFlagLuaAppContinueSortInstantPlay then
    nil
else
    t.optional(t.boolean)
v2.isHoldToPlayEnabled = if not FFlagLuaAppNonSduiStandardTileIarcRatingIcon then
    nil
else
    t.optional(t.boolean)
v2.isCompact = if not FFlagLuaAppNonSduiStandardTileIarcRatingIcon then
    nil
else
    t.optional(t.boolean)
v1.validateProps = strictInterface(v2)
local Narrow = GameTileTypes.GameTileLayoutType.Narrow
v1.defaultProps = {
    useHoverTile = false,
    hasBackground = false,
    useExperienceTileMetadata = false,
    useGridTile = false,
    hideGameStats = false,
    thumbnailAspectRatioOverride = AspectRatioModeEnum.Square,
    gameTileLayoutType = Narrow,
    contentTextLineCount = GameTileConstants.TileTextLines[Narrow].titleTextLines,
}

function v1.init(a1)
    -- Line: 329
    -- upvalues: DiscoveryAppLaunchTracker (val), FFlagLuaAppGameTileSelectionVideoPlayback (val)
    -- upvalues: FFlagLuaAppContinueSortInstantPlay (val), GameHydrationReact (val), None (val)
    -- upvalues: gameTileOverflowMenuAction (val), getOverflowMenuSignalStore (val)
    -- upvalues: FFlagLuaAppGameDetailsAttributionFix (val), HoverTileCoordinator (val), VideoEndReason (val)
    -- upvalues: VideoPlaybackCoordinator (val), DiscoveryAnalytics (val), Roact (val), AppExperienceActionRow (val)
    -- upvalues: FFlagLuaAppGameTileExtractGameDetailsCallback (val), FFlagLuaAppUnifyPlayButtonTile (val), u448 (val)
    -- upvalues: sponsoredGamesRecordClick (val), GameCollectionItemTypes (val)
    -- upvalues: GetFFlagEnableNavigationPerformanceIntervals (val), IntervalPerformanceTracker (val)
    -- upvalues: toLegacyGameInfoModel (val), Responsive (val), ContentProvider (val)
    -- upvalues: FFlagLuaAppMigrateGameTileActiveFriendsHydrationFix (val), memoize (val)
    -- upvalues: sortFriendsByPresenceAndRecencyFactory (val)
    if DiscoveryAppLaunchTracker.isEnabled() and DiscoveryAppLaunchTracker.default then
        DiscoveryAppLaunchTracker.default:trackTileInit()
    end

    a1.state = {
        isHovered = false,
        canDisplayFriendFooter = false,
        isSelected = if not FFlagLuaAppGameTileSelectionVideoPlayback then false else nil,
        instantPlayRequested = if not FFlagLuaAppContinueSortInstantPlay then nil else false,
    }
    a1.gameInfoSubscription = GameHydrationReact.subscribeGameInfo({
        universeId = a1.props.entry.universeId,
        onChange = function(a1_2) -- Line: 345; upvalues: a1 (val), None (upval)
            local v1 = {}
            local gameInfo = a1_2.gameInfo or None
            v1.gameInfo = gameInfo
            local votes = a1_2.votes or None
            v1.storeVotes = votes

            a1:setState(v1)
        end,
    })

    function a1.onMenuOpenChanged(a1_2, a2)
        -- Line: 353
        -- upvalues: a1 (val), gameTileOverflowMenuAction (upval)
        -- types: a1_2: boolean, a2: string?
        local v1 = {
            universeId = a1.props.universeId,
            sortId = a1.props.topicId,
            actionType = if not a1_2 then "GameTileOverflowMenuOpened" else "GameTileOverflowMenuClosed",
            availableMenuItems = a2,
        }
        gameTileOverflowMenuAction(v1, a1.props.appPage or "Unknown")
    end

    function a1.onTouchLongPress() -- Line: 364; upvalues: a1 (val), getOverflowMenuSignalStore (upval)
        if next(a1.props.availableMenuItems) ~= nil then
            local v1

            if a1.props.triggerFeedback and not a1.props.overflowMenuOpen then
                v1 = {universeId = a1.props.universeId, sortId = a1.props.topicId}
                a1.props.triggerFeedback("TileLongPress", "Press", a1.props.appPage or "Unknown", v1)
            end

            getOverflowMenuSignalStore().openMenu(a1.props.hoverKey)

            v1 = {}

            for i, j in a1.props.availableMenuItems do
                table.insert(v1, i)
            end

            a1.onMenuOpenChanged(false, table.concat(v1, ","))
        end
    end

    a1.reportExperienceLaunched = if not FFlagLuaAppContinueSortInstantPlay then
        nil
    else
        function(...)
            -- Line: 386
            -- upvalues: FFlagLuaAppGameDetailsAttributionFix (upval), a1 (val), HoverTileCoordinator (upval)
            -- upvalues: VideoEndReason (upval), VideoPlaybackCoordinator (upval)
            if not FFlagLuaAppGameDetailsAttributionFix then
                a1.recordSponsoredGameClick()
            else
                a1.props.recordSponsoredGameClick()
            end

            if a1.props.isHovered then
                HoverTileCoordinator.default:reset()
            end

            if a1.props.reportExperienceLaunched then
                a1.props.reportExperienceLaunched(...)
            end

            if a1.props.videoPlaybackContext
                and a1.props.videoPlaybackContext.videoPlaybackCoordinator then
                a1.props.videoPlaybackContext.videoPlaybackCoordinator:reset(VideoEndReason.ExperienceLaunched, nil, a1.props.navigationUniverseId, nil)
                return
            end

            VideoPlaybackCoordinator.default:reset(VideoEndReason.ExperienceLaunched, nil, a1.props.navigationUniverseId, nil)
        end
    a1.reportExperienceLaunchedFromInstantPlay = if not FFlagLuaAppContinueSortInstantPlay then
        nil
    else
        function(a1_2) -- Line: 421; upvalues: a1 (val), DiscoveryAnalytics (upval); types: a1_2: string?
            a1.reportExperienceLaunched(a1.props.entry, a1.props.referralSource, "ExperienceTile", DiscoveryAnalytics.Constants.Context.InstantPlay, a1.props.index, a1_2)
        end
    a1.reportExperienceLaunchedFromActionBar = if not FFlagLuaAppContinueSortInstantPlay then
        function(...)
            -- Line: 435
            -- upvalues: FFlagLuaAppGameDetailsAttributionFix (upval), a1 (val), HoverTileCoordinator (upval)
            -- upvalues: VideoEndReason (upval), VideoPlaybackCoordinator (upval)
            if not FFlagLuaAppGameDetailsAttributionFix then
                a1.recordSponsoredGameClick()
            else
                a1.props.recordSponsoredGameClick()
            end

            if a1.props.isHovered then
                HoverTileCoordinator.default:reset()
            end

            if a1.props.reportExperienceLaunched then
                a1.props.reportExperienceLaunched(...)
            end

            if a1.props.videoPlaybackContext
                and a1.props.videoPlaybackContext.videoPlaybackCoordinator then
                a1.props.videoPlaybackContext.videoPlaybackCoordinator:reset(VideoEndReason.ExperienceLaunched, nil, a1.props.navigationUniverseId, nil)
                return
            end

            VideoPlaybackCoordinator.default:reset(VideoEndReason.ExperienceLaunched, nil, a1.props.navigationUniverseId, nil)
        end
    else
        a1.reportExperienceLaunched

    function a1.renderAppExperienceActionRow(a1_2)
        -- Line: 468
        -- upvalues: Roact (upval), AppExperienceActionRow (upval), a1 (val)
        -- upvalues: FFlagLuaAppGameTileExtractGameDetailsCallback (upval), FFlagLuaAppGameDetailsAttributionFix (upval)
        -- upvalues: FFlagLuaAppUnifyPlayButtonTile (upval)
        return Roact.createElement(
            AppExperienceActionRow,
            {
                launchSource = "ExperienceTile",
                universeId = a1.props.navigationUniverseId,
                referralSource = a1.props.referralSource,
                reportExperienceLaunched = a1.reportExperienceLaunchedFromActionBar,
                openGameDetails = if not FFlagLuaAppGameTileExtractGameDetailsCallback then
                    if not FFlagLuaAppGameDetailsAttributionFix then
                        a1.onActivated
                    else
                        function() -- Line: 476; upvalues: a1 (upval)
                            a1.props.onGameTileActivated(a1.isMounted)
                        end
                else
                    a1.onGameDetailsActivated,
                entry = a1.props.entry,
                launchExperienceEventContext = a1.props.launchExperienceEventContext,
                horizontalPadding = if not a1.props.useGridTile then nil else 0,
                index = a1.props.index,
                isUnifiedGameTileEnabled = if not FFlagLuaAppUnifyPlayButtonTile then nil else true,
                placeIdOverride = a1.props.entry.placeIdOverride,
                launchDataOverride = a1.props.entry.launchDataOverride,
            }
        )
    end

    a1.onInstantPlayActivated = if not FFlagLuaAppContinueSortInstantPlay then
        nil
    else
        function() -- Line: 491; upvalues: u448 (upval), a1 (val)
            if u448(a1.props.enableInstantPlay, a1.props.instantPlayTreatment).isActive then
                a1:setState({instantPlayRequested = true})
            end
        end
    a1.onInstantPlayAttemptCompleted = if not FFlagLuaAppContinueSortInstantPlay then
        nil
    else
        function() -- Line: 501; upvalues: a1 (val)
            a1:setState({instantPlayRequested = false})
        end

    function a1.onHoverChanged(a1_2) -- Line: 508; upvalues: a1 (val)
        if a1_2 and a1.props.triggerFeedback then
            a1.props.triggerFeedback("Default", "Hover")
        end

        a1:setState({isHovered = a1_2})
    end

    a1.gameTileRef = Roact.createRef()

    function a1.getTilePosition() -- Line: 520; upvalues: a1 (val)
        if a1.gameTileRef.current then
            return a1.gameTileRef.current.AbsolutePosition
        end

        return nil
    end

    function a1.getTileSize() -- Line: 528; upvalues: a1 (val)
        if a1.gameTileRef.current then
            return a1.gameTileRef.current.AbsoluteSize
        end

        return nil
    end

    a1.recordSponsoredGameClick = if not FFlagLuaAppGameDetailsAttributionFix then
        function() -- Line: 538; upvalues: a1 (val), sponsoredGamesRecordClick (upval)
            local networking = a1.props.networking
            local entry = a1.props.entry

            if entry.isSponsored then
                sponsoredGamesRecordClick(networking, entry.adId)
            end
        end
    else
        nil
    a1.onActivated = if not FFlagLuaAppGameDetailsAttributionFix then
        function()
            -- Line: 549
            -- upvalues: a1 (val), HoverTileCoordinator (upval), VideoEndReason (upval)
            -- upvalues: VideoPlaybackCoordinator (upval), GameCollectionItemTypes (upval)
            -- upvalues: GetFFlagEnableNavigationPerformanceIntervals (upval), IntervalPerformanceTracker (upval)
            if a1.props.isHovered then
                HoverTileCoordinator.default:reset()
            end

            if not a1.props.videoPlaybackContext
                or not a1.props.videoPlaybackContext.videoPlaybackCoordinator then
                VideoPlaybackCoordinator.default:reset(VideoEndReason.TileClicked, nil, a1.props.navigationUniverseId, nil)
            else
                a1.props.videoPlaybackContext.videoPlaybackCoordinator:reset(VideoEndReason.TileClicked, nil, a1.props.navigationUniverseId, nil)
            end

            if a1.isMounted then
                if a1.props.onActivated then
                    a1.props.onActivated()
                end

                local navigationUniverseId_3 = a1.props.navigationUniverseId
                local v1 = {
                    source = a1.props.source,
                    index = a1.props.index,
                    referralSource = a1.props.referralSource,
                    onPeekViewClosed = a1.props.onPeekViewClosed,
                    placeIdOverride = a1.props.entry.placeIdOverride,
                }
                local v2 = {
                    launchData = if not a1.props.entry.launchDataOverride then
                        nil
                    else
                        a1.props.entry.launchDataOverride,
                }
                local tileType = a1.props.entry.tileType
                    or GameCollectionItemTypes.GameCollectionItemType.GameTile
                v2.tileType = tileType
                v2.nativeAdData = a1.props.entry.adId
                v1.experienceJoinData = v2

                if GetFFlagEnableNavigationPerformanceIntervals() then
                    IntervalPerformanceTracker:startTracking("AppGameTile_to_GameDetail", 2)
                end

                a1.props.navigateToGameDetails(navigationUniverseId_3, v1)
                a1.props.reportGameDetailOpened(a1.props.index, navigationUniverseId_3)
                a1.recordSponsoredGameClick()
            end
        end
    else
        nil
    a1.onGameDetailsActivated = if not FFlagLuaAppGameDetailsAttributionFix then
        a1.onActivated
    else
        function() -- Line: 607; upvalues: a1 (val)
            a1.props.onGameTileActivated(a1.isMounted)
        end

    function a1.onFriendFooterActivated() -- Line: 612; upvalues: a1 (val), toLegacyGameInfoModel (upval)
        if a1.isMounted then
            local gameInfo = a1.state.gameInfo
            a1.props.openContextualMenu(a1.props.game or (if not gameInfo then nil else toLegacyGameInfoModel(gameInfo)), a1.getTileSize(), a1.getTilePosition())
        end
    end

    function a1.onActivateSponsoredTooltip() -- Line: 623; upvalues: a1 (val), Responsive (upval)
        if a1.isMounted then
            a1.props.openSponsoredTooltip(Responsive.GetInputModeStore(false).getLastInputType(false))
        end
    end

    function a1.loadWideThumbnail() -- Line: 631; upvalues: a1 (val), ContentProvider (upval)
        local wideThumbnail = a1.props.wideThumbnail

        if wideThumbnail ~= nil then
            task.spawn(function() -- Line: 634; upvalues: ContentProvider (upval), wideThumbnail (val)
                ContentProvider:PreloadAsync({wideThumbnail})
            end)
        end
    end

    function a1.getVisitedFriends()
        -- Line: 640
        -- upvalues: a1 (val), FFlagLuaAppMigrateGameTileActiveFriendsHydrationFix (upval)
        local v1
        local v2 = {}
        local friendVisits = a1.props.friendVisits
        local v3 = #friendVisits

        for i = 1, v3 do
            v1 = tostring(friendVisits[i].userId)

            if FFlagLuaAppMigrateGameTileActiveFriendsHydrationFix then
                table.insert(v2, v1)
            elseif a1.props.users and a1.props.users[v1] then
                table.insert(
                    v2,
                    {userId = v1, displayName = a1.props.users[v1].displayName}
                )
            end
        end

        return v2
    end

    a1.getSortedFriends = memoize(function(a1, a2)
        -- Line: 668
        -- upvalues: sortFriendsByPresenceAndRecencyFactory (upval)
        if a1 and a2 then
            local v1
            local v2 = {}

            for k, v in pairs(a2) do
                v1 = a1[v]

                if v1 and v1.isFriend then
                    table.insert(
                        v2,
                        {userId = v1.id, displayName = v1.displayName}
                    )
                end
            end

            table.sort(v2, (sortFriendsByPresenceAndRecencyFactory("displayName")))

            return v2
        end

        return {}
    end)

    function a1.onSelectionGained()
        -- Line: 690
        -- upvalues: FFlagLuaAppGameTileSelectionVideoPlayback (upval), a1 (val)
        if not FFlagLuaAppGameTileSelectionVideoPlayback then
            a1:setState({isSelected = true})
        end

        if a1.props.onSelectionGained or FFlagLuaAppGameTileSelectionVideoPlayback then
            a1.props.onSelectionGained(a1.props.entry, a1.props.index, a1.props.navigationUniverseId)
        end
    end

    function a1.onSelectionLost() -- Line: 700; upvalues: FFlagLuaAppGameTileSelectionVideoPlayback (upval), a1 (val)
        if not FFlagLuaAppGameTileSelectionVideoPlayback then
            a1:setState({isSelected = false})
        end

        if a1.props.onSelectionLost or FFlagLuaAppGameTileSelectionVideoPlayback then
            a1.props.onSelectionLost()
        end
    end
end

local function getTextLiteralForTextFooter(a1) -- Line: 714
    if a1 == nil or a1.type ~= "TextLabel" then
        return nil
    end

    local text = a1.text

    if text == nil then
        return nil
    end

    return text.textLiteral
end

local u1554 = nil

if FFlagLuaAppGenreRatingFooter then
    function u1554(a1) -- Line: 730
        if a1 == nil or a1.type ~= "RatingWithGenre" then
            return nil
        end

        local genre = a1.genre

        if genre == nil then
            return nil
        end

        return genre.textLiteral
    end
end

function v1:renderGridTilesFooter(a2)
    -- Line: 745
    -- upvalues: FFlagLuaAppContinueSortInstantPlay (val), u448 (val), React (val), InstantPlayButton (val)
    -- upvalues: FFlagLuaAppMigrateGameTileActiveFriendsHydrationFix (val), FFlagLuaAppGenreRatingFooter (val)
    -- upvalues: u1554 (ref), FFlagLuaAppNonSduiStandardTileSuppressAgeRatingText (val)
    -- upvalues: FFlagLuaAppGameTileSelectionVideoPlayback (val), FFlagLuaAppMigrateGameTileFixConsoleMetadataText (val)
    -- upvalues: GameTileTypes (val), Roact (val), GameStats (val), GameTileConstants (val)
    -- upvalues: FFlagLuaAppNarrowTileHideRating (val), FFlagLuaAppNarrowTileHidePlayerCount (val)
    -- upvalues: GridTileSponsoredFooter (val), GridTileTextFooter (val), RatingWithGenreFooter (val)
    -- upvalues: GridTileFriendFooter (val), GridTileIconTextFooter (val), Images (val)
    -- types: self: table, a2: boolean?
    local createElement_10, createElement_2, downVotes, entry, footerLayoutData, friendFooterEnabled, friendVisits,
        gameAgeDisplayName, gameInfo, gameMinimumAge, hasInGameFriends, hidePlayerCount, hideRating, inGameUserIds,
        inGameUsersByGame, isSelected, isSponsored, playerCount, storeVotes, text, textLiteral, upVotes, useHoverTile,
        users, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13
    local dispatch = 0

    while true do
        if dispatch < 61 then
            if dispatch < 30 then
                if dispatch < 15 then
                    if dispatch < 7 then
                        if dispatch < 3 then
                            if dispatch < 1 then
                                dispatch = if not FFlagLuaAppContinueSortInstantPlay then 2 else 1
                            else
                                v7 = if dispatch < 2 then
                                    u448(self.props.enableInstantPlay, self.props.instantPlayTreatment)
                                else
                                    nil
                                dispatch = 3
                            end
                        elseif dispatch < 5 then
                            dispatch = if dispatch < 4 then
                                if not FFlagLuaAppContinueSortInstantPlay then 7 else 4
                            else
                                if v7.isTreatment2 then 6 else 5
                        else
                            if not (dispatch < 6) then
                                return React.createElement(
                                    InstantPlayButton,
                                    {
                                        onActivated = self.onInstantPlayActivated,
                                        showIcon = v7.isTreatment2,
                                        showText = v7.isTreatment3,
                                    }
                                )
                            end

                            dispatch = if not v7.isTreatment3 then 7 else 6
                        end
                    elseif dispatch < 11 then
                        if dispatch < 9 then
                            if dispatch < 8 then
                                useHoverTile = self.props.useHoverTile
                                dispatch = if useHoverTile then 9 else 8
                            else
                                useHoverTile = self.props.useExperienceTileMetadata
                                dispatch = 9
                            end
                        elseif dispatch < 10 then
                            friendFooterEnabled = self.props.friendFooterEnabled
                            hasInGameFriends = self.props.hasInGameFriends
                            dispatch = if not FFlagLuaAppMigrateGameTileActiveFriendsHydrationFix then 11 else 10
                        else
                            inGameUserIds = self.props.inGameUserIds
                            dispatch = 12
                        end
                    elseif dispatch < 13 then
                        if dispatch < 12 then
                            inGameUserIds = nil
                            dispatch = 12
                        else
                            users = self.props.users
                            inGameUsersByGame = self.props.inGameUsersByGame
                            dispatch = if not FFlagLuaAppMigrateGameTileActiveFriendsHydrationFix then 14 else 13
                        end
                    else
                        v13 = if dispatch < 14 then
                            nil
                        else
                            self.getSortedFriends(users, inGameUsersByGame)
                        dispatch = 15
                    end
                elseif dispatch < 22 then
                    if dispatch < 18 then
                        if dispatch < 16 then
                            v1 = friendFooterEnabled
                            dispatch = if not v1 then 23 else 16
                        elseif dispatch < 17 then
                            dispatch = if not FFlagLuaAppMigrateGameTileActiveFriendsHydrationFix then 22 else 17
                        else
                            v1 = inGameUserIds
                            dispatch = if not v1 then 23 else 18
                        end
                    elseif dispatch < 20 then
                        if dispatch < 19 then
                            dispatch = if #inGameUserIds > 0 then 20 else 19
                        else
                            v1 = false
                            dispatch = 21
                        end
                    elseif dispatch < 21 then
                        v1 = true
                        dispatch = 21
                    else
                        dispatch = 23
                    end
                elseif dispatch < 26 then
                    if dispatch < 24 then
                        if dispatch < 23 then
                            v1 = hasInGameFriends
                            dispatch = 23
                        else
                            friendVisits = self.props.friendVisits
                            dispatch = if not friendVisits then 27 else 24
                        end
                    elseif dispatch < 25 then
                        dispatch = if #self.props.friendVisits > 0 then 26 else 25
                    else
                        friendVisits = false
                        dispatch = 27
                    end
                elseif dispatch < 28 then
                    if dispatch < 27 then
                        friendVisits = true
                        dispatch = 27
                    else
                        footerLayoutData = self.props.footerLayoutData
                        dispatch = if footerLayoutData ~= nil then 29 else 28
                    end
                elseif dispatch < 29 then
                    textLiteral = nil
                    dispatch = 34
                else
                    dispatch = if footerLayoutData.type == "TextLabel" then 31 else 30
                end
            elseif dispatch < 45 then
                if dispatch < 37 then
                    if dispatch < 33 then
                        if dispatch < 31 then
                            textLiteral = nil
                            dispatch = 34
                        elseif dispatch < 32 then
                            text = footerLayoutData.text
                            dispatch = if text ~= nil then 33 else 32
                        else
                            textLiteral = nil
                            dispatch = 34
                        end
                    elseif dispatch < 35 then
                        if dispatch < 34 then
                            textLiteral = text.textLiteral
                            dispatch = 34
                        else
                            v2 = nil
                            dispatch = if not FFlagLuaAppGenreRatingFooter then 36 else 35
                        end
                    elseif dispatch < 36 then
                        v2 = u1554(self.props.footerLayoutData)
                        dispatch = 36
                    else
                        v3 = false
                        v4 = nil
                        dispatch = if self.props.hidePlayButton then 50 else 37
                    end
                elseif dispatch < 41 then
                    if dispatch < 39 then
                        dispatch = if dispatch < 38 then
                            if self.props.forceHideAgeRatings then 50 else 38
                        else
                            if not FFlagLuaAppNonSduiStandardTileSuppressAgeRatingText then 40 else 39
                    elseif dispatch < 40 then
                        dispatch = if a2 then 50 else 40
                    else
                        gameInfo = self.state.gameInfo
                        dispatch = if not gameInfo then 42 else 41
                    end
                elseif dispatch < 43 then
                    if dispatch < 42 then
                        gameMinimumAge = gameInfo.gameMinimumAge
                        dispatch = if gameMinimumAge then 43 else 42
                    else
                        gameMinimumAge = 0
                        dispatch = 43
                    end
                elseif dispatch < 44 then
                    dispatch = if not gameInfo then 45 else 44
                else
                    gameAgeDisplayName = gameInfo.gameAgeDisplayName
                    dispatch = if gameAgeDisplayName then 46 else 45
                end
            elseif dispatch < 53 then
                if dispatch < 49 then
                    if dispatch < 47 then
                        if dispatch < 46 then
                            gameAgeDisplayName = ""
                            dispatch = 46
                        else
                            dispatch = if gameMinimumAge == 0 then 49 else 47
                        end
                    elseif dispatch < 48 then
                        dispatch = if gameAgeDisplayName == "" then 49 else 48
                    else
                        v4 = gameAgeDisplayName
                        dispatch = 50
                    end
                elseif dispatch < 51 then
                    if dispatch < 50 then
                        v4 = nil
                        dispatch = 50
                    else
                        dispatch = if self.props.isHovered then 55 else 51
                    end
                elseif dispatch < 52 then
                    dispatch = if not FFlagLuaAppGameTileSelectionVideoPlayback then 53 else 52
                else
                    isSelected = self.props.isSelected
                    dispatch = 54
                end
            elseif dispatch < 57 then
                if not (dispatch < 55) then
                    dispatch = if dispatch < 56 then
                        if not v4 then 58 else 56
                    else
                        if self.props.hidePlayButton then 58 else 57
                elseif dispatch < 54 then
                    isSelected = self.state.isSelected
                    dispatch = 54
                else
                    dispatch = if not isSelected then 58 else 55
                end
            elseif dispatch < 59 then
                if dispatch < 58 then
                    textLiteral = v4
                    v3 = true
                    dispatch = 58
                else
                    dispatch = if textLiteral ~= nil then 60 else 59
                end
            else
                v5 = not (dispatch < 60)
                dispatch = 61
            end
        elseif dispatch < 91 then
            if dispatch < 76 then
                if dispatch < 68 then
                    if dispatch < 64 then
                        if dispatch < 62 then
                            v6 = nil
                            dispatch = if not FFlagLuaAppGenreRatingFooter then 65 else 62
                        elseif dispatch < 63 then
                            dispatch = if v2 ~= nil then 64 else 63
                        else
                            v6 = false
                            dispatch = 65
                        end
                    elseif dispatch < 66 then
                        if dispatch < 65 then
                            v6 = true
                            dispatch = 65
                        else
                            entry = self.props.entry
                            isSponsored = entry.isSponsored
                            dispatch = if not isSponsored then 69 else 66
                        end
                    elseif dispatch < 67 then
                        isSponsored = entry.isShowSponsoredLabel
                        dispatch = if isSponsored then 69 else 67
                    else
                        isSponsored = self.props.isSponsoredFooterAllowed
                        dispatch = if isSponsored then 69 else 68
                    end
                elseif not (dispatch < 72) then
                    dispatch = if dispatch < 74 then
                        if dispatch < 73 then if isSponsored then 77 else 73 else if v5 then 77 else 74
                    else
                        if dispatch < 75 then
                            if not FFlagLuaAppGenreRatingFooter then 76 else 75
                        else
                            if v6 then 77 else 76
                elseif not (dispatch < 70) then
                    dispatch = if dispatch < 71 then
                        if self.props.gameTileLayoutType
                            ~= GameTileTypes.GameTileLayoutType.Narrow then
                            76
                        else
                            71
                    else
                        if not self.props.useExperienceTileMetadata then 76 else 72
                elseif dispatch < 69 then
                    isSponsored = self.props.isSponsoredRatingFooterAllowed
                    dispatch = 69
                else
                    dispatch = if not FFlagLuaAppMigrateGameTileFixConsoleMetadataText then 76 else 70
                end
            elseif dispatch < 83 then
                if dispatch < 79 then
                    if dispatch < 77 then
                        dispatch = if not self.props.compactMetadataFormat then 78 else 77
                    elseif dispatch < 78 then
                        useHoverTile = false
                        dispatch = 78
                    else
                        storeVotes = self.state.storeVotes
                        dispatch = if not storeVotes then 80 else 79
                    end
                elseif dispatch < 81 then
                    upVotes = if dispatch < 80 then storeVotes.upVotes else 0
                    dispatch = 81
                elseif dispatch < 82 then
                    dispatch = if not storeVotes then 83 else 82
                else
                    downVotes = storeVotes.downVotes
                    dispatch = 84
                end
            elseif dispatch < 87 then
                if dispatch < 85 then
                    if dispatch < 84 then
                        downVotes = 0
                        dispatch = 84
                    else
                        createElement_2 = Roact.createElement
                        v9 = GameStats
                        v10 = {isUnifiedGameTile = true}
                        v11 = {totalUpVotes = upVotes, totalDownVotes = downVotes}
                        dispatch = if self.props.playerCountStyle
                            ~= GameTileConstants.PlayerCountStyleValues.Footer then
                            86
                        else
                            85
                    end
                else
                    playerCount = if dispatch < 86 then self.props.entry.playerCount else nil
                    dispatch = 87
                end
            elseif dispatch < 89 then
                if dispatch < 88 then
                    v11.playerCount = playerCount
                    v10.stats = v11
                    v10.isGridTile = self.props.useGridTile
                    v10.hideGameStats = self.props.hideGameStats
                    v10.useLargerFont = useHoverTile
                    v10.gameTileLayoutType = self.props.gameTileLayoutType
                    v10.compactMetadataFormat = self.props.compactMetadataFormat
                    dispatch = if not FFlagLuaAppNarrowTileHideRating then 89 else 88
                else
                    hideRating = self.props.hideRating
                    dispatch = 90
                end
            elseif dispatch < 90 then
                hideRating = nil
                dispatch = 90
            else
                v10.hideRating = hideRating
                dispatch = if not FFlagLuaAppNarrowTileHidePlayerCount then 92 else 91
            end
        elseif dispatch < 106 then
            if dispatch < 98 then
                if dispatch < 94 then
                    if dispatch < 92 then
                        hidePlayerCount = self.props.hidePlayerCount
                        dispatch = 93
                    elseif dispatch < 93 then
                        hidePlayerCount = nil
                        dispatch = 93
                    else
                        v10.hidePlayerCount = hidePlayerCount
                        v8 = createElement_2(v9, v10)
                        dispatch = if not self.props.hideMetadata then 100 else 94
                    end
                elseif dispatch < 96 then
                    dispatch = if dispatch < 95 then
                        if not self.props.isHovered then 99 else 95
                    else
                        if not isSponsored then 97 else 96
                elseif dispatch < 97 then
                    return React.createElement(
                        GridTileSponsoredFooter,
                        {
                            isUnifiedGameTile = true,
                            useLargerFont = useHoverTile,
                            onActivateSponsoredTooltip = self.onActivateSponsoredTooltip,
                            gameTileLayoutType = self.props.gameTileLayoutType,
                            isNarrowScreenXSmall = self.props.isNarrowScreenXSmall,
                            enableSponsoredFeedback = self.props.enableSponsoredFeedback,
                            isSponsoredRatingFooterAllowed = self.props.isSponsoredRatingFooterAllowed,
                            gameStatsElement = v8,
                        }
                    )
                else
                    dispatch = if not v3 then 99 else 98
                end
            elseif dispatch < 102 then
                if dispatch < 100 then
                    if not (dispatch < 99) then
                        return nil
                    end

                    return React.createElement(
                        GridTileTextFooter,
                        {
                            isUnifiedGameTile = true,
                            text = textLiteral,
                            useLargerFont = useHoverTile,
                        }
                    )
                else
                    if not (dispatch < 101) then
                        return (React.createElement(
                            GridTileSponsoredFooter,
                            {
                                isUnifiedGameTile = true,
                                useLargerFont = useHoverTile,
                                onActivateSponsoredTooltip = self.onActivateSponsoredTooltip,
                                gameTileLayoutType = self.props.gameTileLayoutType,
                                isNarrowScreenXSmall = self.props.isNarrowScreenXSmall,
                                enableSponsoredFeedback = self.props.enableSponsoredFeedback,
                                isSponsoredRatingFooterAllowed = self.props.isSponsoredRatingFooterAllowed,
                                gameStatsElement = v8,
                            }
                        ))
                    end

                    dispatch = if not isSponsored then 102 else 101
                end
            elseif dispatch < 104 then
                dispatch = if dispatch < 103 then
                    if not FFlagLuaAppGenreRatingFooter then 106 else 103
                else
                    if not v6 then 106 else 104
            else
                if not (dispatch < 105) then
                    return (React.createElement(
                        RatingWithGenreFooter,
                        {
                            isUnifiedGameTile = true,
                            useLargerFont = useHoverTile,
                            totalUpVotes = upVotes,
                            totalDownVotes = downVotes,
                            genreText = v2,
                        }
                    ))
                end

                dispatch = if v3 then 106 else 105
            end
        elseif dispatch < 114 then
            if dispatch < 110 then
                if dispatch < 108 then
                    if not (dispatch < 107) then
                        return (React.createElement(
                            GridTileTextFooter,
                            {
                                isUnifiedGameTile = true,
                                text = textLiteral,
                                useLargerFont = useHoverTile,
                            }
                        ))
                    end

                    dispatch = if not v5 then 108 else 107
                else
                    dispatch = if dispatch < 109 then
                        if not v1 then 112 else 109
                    else
                        if not FFlagLuaAppMigrateGameTileActiveFriendsHydrationFix then 111 else 110
                end
            elseif dispatch < 112 then
                if not (dispatch < 111) then
                    return (Roact.createElement(
                        GridTileFriendFooter,
                        {showOnlineBorder = false, friends = v13, useLargerFont = useHoverTile}
                    ))
                end

                return (Roact.createElement(
                    GridTileFriendFooter,
                    {
                        showOnlineBorder = false,
                        useLargerFont = useHoverTile,
                        friendUserIds = inGameUserIds,
                        onFriendFooterActivated = self.onFriendFooterActivated,
                    }
                ))
            elseif dispatch < 113 then
                dispatch = if not self.props.friendVisitedString then 117 else 113
            else
                createElement_10 = Roact.createElement
                v10 = GridTileIconTextFooter
                v11 = {
                    icon = Images["icons/menu/recent"],
                    text = self.props.friendVisitedString,
                }
                dispatch = if not useHoverTile then 115 else 114
            end
        elseif not (dispatch < 118) then
            if not (dispatch < 120) then
                if not (dispatch < 121) then
                    return v8
                end

                return (Roact.createElement(
                    GridTileFriendFooter,
                    {
                        showOnlineBorder = false,
                        friends = self.getVisitedFriends(),
                        useLargerFont = useHoverTile,
                    }
                ))
            end

            if not (dispatch < 119) then
                return (Roact.createElement(
                    GridTileFriendFooter,
                    {
                        showOnlineBorder = false,
                        friendUserIds = self.getVisitedFriends(),
                        useLargerFont = useHoverTile,
                    }
                ))
            end

            dispatch = if not FFlagLuaAppMigrateGameTileActiveFriendsHydrationFix then 120 else 119
        elseif dispatch < 116 then
            v12 = if dispatch < 115 then 32 else 24
            dispatch = 116
        elseif dispatch < 117 then
            v11.iconSize = v12
            v11.useLargerFont = useHoverTile

            return (createElement_10(v10, v11))
        else
            dispatch = if not friendVisits then 121 else 118
        end
    end
end

function v1:renderContent(a2, a3, a4)
    -- Line: 950
    -- upvalues: FFlagLuaAppContinueSortInstantPlay (val), u448 (val)
    -- upvalues: FFlagLuaAppNonSduiStandardTileIarcRatingIcon (val), FFlagLuaAppGameTileSelectionVideoPlayback (val)
    -- upvalues: resolveIarcRatingIcon (val), GameTileConstants (val), GameTileViewConfig (val)
    -- upvalues: FFlagLuaAppNonSduiStandardTileSuppressAgeRatingText (val), React (val), GameStats (val)
    -- upvalues: HiddenTileContent (val), GameTileVideoThumbnail (val), FFlagLuaAppHomeMomentVideoFallback (val)
    -- upvalues: FFlagLuaAppVideoTileDisableActivation (val), FFlagLuaAppEdpMediaGalleryFullScreen (val)
    -- upvalues: FFlagLuaAppGameTileExtractGameDetailsCallback (val), FFlagLuaAppGameDetailsAttributionFix (val)
    -- upvalues: Roact (val), GameTileThumbnailBadges (val), u389 (val), u377 (val), u395 (val), u383 (val), Cryo (val)
    -- upvalues: GameTileIarcRatingIcon (val), Foundation (val), FFlagLuaAppGameTileNotInterestedDirectAction (val)
    -- upvalues: GameTileContextualActions (val), GameTileOverflowMenu (val), GameTileView (val)
    -- upvalues: FFlagLuaAppMigrateGameTileHoverFixes (val), AppExperienceActionRow (val)
    -- upvalues: FFlagLuaAppUnifyPlayButtonTile (val), InstantPlayLauncher (val), DiscoveryAnalytics (val)
    local isHovered, isSelected, v1, v2, v3, v4, v5
    local Size = self.props.Size or UDim2.fromScale(1, 1)
    local imageThumbnail = self.props.imageThumbnail
    local onGameTileActivated = self.props.onGameTileActivated
    local v6 = if not FFlagLuaAppContinueSortInstantPlay then
        nil
    else
        u448(self.props.enableInstantPlay, self.props.instantPlayTreatment)

    if not FFlagLuaAppNonSduiStandardTileIarcRatingIcon then
        isSelected = nil
    else
        isSelected = not self.props.isHidden

        if isSelected then
            if not self.props.isHovered then
                isSelected = if not FFlagLuaAppGameTileSelectionVideoPlayback then
                    self.state.isSelected
                else
                    self.props.isSelected

                if isSelected then
                    isSelected = false

                    if self.props.isHoldToPlayEnabled == true then
                        isSelected = resolveIarcRatingIcon(self.state.gameInfo) ~= nil
                    end
                end
            elseif not self.props.hidePlayButton then
                isSelected = resolveIarcRatingIcon(self.state.gameInfo) ~= nil
            else
                isSelected = if not FFlagLuaAppGameTileSelectionVideoPlayback then
                    self.state.isSelected
                else
                    self.props.isSelected

                if isSelected then
                    isSelected = false

                    if self.props.isHoldToPlayEnabled == true then
                        isSelected = resolveIarcRatingIcon(self.state.gameInfo) ~= nil
                    end
                end
            end
        end
    end

    if self.props.playerCountStyle == GameTileConstants.PlayerCountStyleValues.Always then
        isHovered = not isSelected
    else
        isHovered = self.props.isHovered

        if isHovered then
            isHovered = false

            if self.props.playerCountStyle == GameTileConstants.PlayerCountStyleValues.Hover then
                isHovered = not isSelected
            end
        end
    end

    local v7 = GameTileViewConfig.getImageAspectRatio(self.props.gameTileLayoutType)
    local v8 = self:renderGridTilesFooter(if not FFlagLuaAppNonSduiStandardTileSuppressAgeRatingText then nil else isSelected)
    local name = if not self.props.hideTitle then
        self.props.name
            or self.state.gameInfo and self.state.gameInfo.name or ""
    else
        nil
    local v9 = if not isHovered then
        nil
    else
        React.createElement(
            GameStats,
            {
                stats = {
                    displayConcurrentUsersPill = true,
                    playerCount = self.props.entry.playerCount,
                },
            }
        )
    local playButtonHeight = GameTileViewConfig.getElementSizes(a3.Tokens, self.props.textSizeOffset, self.props.contentTextLineCount, self.props.foundationTokens, true).playButtonHeight

    if self.props.isHidden then
        v1 = React.createElement(
            HiddenTileContent,
            {
                appPage = self.props.appPage,
                collectionId = self.props.topicId,
                setGameHidden = self.props.setGameHidden,
                universeId = self.props.universeId,
                parentRef = self.props.hoverRef,
                isSponsored = self.props.entry.isSponsored,
            }
        )
    elseif not self.props.videoThumbnail then
        v1 = nil
    else
        local createElement_3 = React.createElement
        v2 = {looped = true, ZIndex = -2, video = self.props.videoThumbnail}
        v2.accessContext = if not FFlagLuaAppHomeMomentVideoFallback then
            nil
        else
            self.props.videoAccessContext
        v2.image = imageThumbnail
        v2.playing = self.props.isVideoPlaying
        v2.Size = UDim2.fromScale(1, 1)
        v2.isTileContained = self.props.isContained
        v2.cornerRadius = a3.Tokens.Size.Size_200
        v2.onActivated = if not FFlagLuaAppVideoTileDisableActivation then
            if not FFlagLuaAppContinueSortInstantPlay then
                if not FFlagLuaAppEdpMediaGalleryFullScreen then
                    nil
                else
                    if not FFlagLuaAppGameTileExtractGameDetailsCallback then
                        if not FFlagLuaAppGameDetailsAttributionFix then
                            self.onActivated
                        else
                            function() -- Line: 1022; upvalues: onGameTileActivated (val), self (val)
                                onGameTileActivated(self.isMounted)
                            end
                    else
                        self.onGameDetailsActivated
            else
                if not v6.isTreatment1 then
                    if not FFlagLuaAppEdpMediaGalleryFullScreen then
                        nil
                    else
                        if not FFlagLuaAppGameTileExtractGameDetailsCallback then
                            if not FFlagLuaAppGameDetailsAttributionFix then
                                self.onActivated
                            else
                                function() -- Line: 1022; upvalues: onGameTileActivated (val), self (val)
                                    onGameTileActivated(self.isMounted)
                                end
                        else
                            self.onGameDetailsActivated
                else
                    self.onInstantPlayActivated
        else
            nil
        v2.itemIndex = self.props.index
        v2.videoAnalytics = self.props.videoAnalytics
        v2.universeId = self.props.universeId
        v2.videoPlaybackCoordinator = if not self.props.videoPlaybackContext then
            nil
        else
            self.props.videoPlaybackContext.videoPlaybackCoordinator
        v1 = createElement_3(GameTileVideoThumbnail, v2)
    end

    local v10 = if not self.props.tileBadges then
        v9
    else
        Roact.createFragment({
            SocialFeaturePill = v9,
            Badge = React.createElement(
                GameTileThumbnailBadges,
                {tileBadgesByPosition = self.props.tileBadges}
            ),
        })

    if isSelected then
        local Scale = a4.Config.UI.Scale
        v3 = (if not self.props.isCompact then u377 else u389) * Scale
        local v11 = (if not self.props.isCompact then u383 else u395) * Scale

        if not self.props.tileBadges then
            v4 = nil
        else
            local join = Cryo.Dictionary.join
            local tileBadges = self.props.tileBadges
            v5 = {}
            v5[GameTileConstants.TileBadgePositionValues.ImageBottomRight] = Cryo.None
            v4 = join(tileBadges, v5)
        end

        local createFragment_2 = Roact.createFragment
        v5 = {}
        v5.SocialFeaturePill = v9
        v5.Badge = if not v4 or next(v4) == nil then
            nil
        else
            React.createElement(
                GameTileThumbnailBadges,
                {tileBadgesByPosition = v4}
            )
        v5.IarcRatingIcon = React.createElement(
            GameTileIarcRatingIcon,
            {
                gameInfo = self.state.gameInfo,
                fullIconHeight = v3,
                minimizedIconHeight = v11,
            }
        )
        v10 = createFragment_2(v5)
    end

    if FFlagLuaAppContinueSortInstantPlay and v6.isTreatment1 and not self.props.isHidden then
        v2 = React.createElement(
            Foundation.View,
            {
                tag = "align-x-center align-y-center anchor-bottom-left size-600-600 radius-medium",
                backgroundStyle = a4.Color.Extended.Black.Black_70,
                Position = UDim2.new(0, a4.Padding.XSmall, 1, -a4.Padding.XSmall),
            },
            {
                Icon = React.createElement(
                    Foundation.Icon,
                    {
                        name = Foundation.Enums.IconName.PlaySmall,
                        size = Foundation.Enums.IconSize.Small,
                        style = a4.Color.Extended.White.White_100,
                    }
                ),
            }
        )
        v10 = if not v10 then v2 else Roact.createFragment({Existing = v10, PlayOverlay = v2})
    end

    local isHidden = self.props.isHidden

    if next(self.props.availableMenuItems) == nil then
        v3 = nil
    else
        local createElement_9, isSelected_3

        if self.props.isHovered then
            if isHidden then
                v3 = nil
            else
                createElement_9 = React.createElement
                v4 = {isHovered = self.props.isHovered}
                isSelected_3 = if not FFlagLuaAppGameTileSelectionVideoPlayback then
                    self.state.isSelected
                else
                    self.props.isSelected
                v4.isSelected = isSelected_3
                v4.universeId = self.props.universeId
                v4.placeId = self.props.entry.placeId
                v4.collectionId = self.props.topicId
                v4.appPage = self.props.appPage
                v4.setGameHidden = self.props.setGameHidden
                v4.menuKey = self.props.hoverKey
                v4.menuOpen = self.props.overflowMenuOpen
                v4.onMenuOpenChanged = self.onMenuOpenChanged
                v4.parentRef = self.props.hoverRef
                v4.isSponsored = self.props.entry.isSponsored
                v4.payerName = self.props.entry.payerName
                v4.sponsoredUserCohort = self.props.sponsoredUserCohort
                v4.adId = self.props.entry.adId
                v4.availableMenuItems = self.props.availableMenuItems
                v4.onGameDetailsActivated = if not FFlagLuaAppContinueSortInstantPlay then
                    nil
                else
                    if not v6.isActive then nil else self.onGameDetailsActivated
                v3 = createElement_9(if not FFlagLuaAppGameTileNotInterestedDirectAction then GameTileOverflowMenu else GameTileContextualActions, v4)
            end
        elseif not self.props.overflowMenuOpen then
            local isSelected_2 = if not FFlagLuaAppGameTileSelectionVideoPlayback then
                self.state.isSelected
            else
                self.props.isSelected

            if not isSelected_2 or isHidden then
                v3 = nil
            else
                createElement_9 = React.createElement
                v4 = {isHovered = self.props.isHovered}
                isSelected_3 = if not FFlagLuaAppGameTileSelectionVideoPlayback then
                    self.state.isSelected
                else
                    self.props.isSelected
                v4.isSelected = isSelected_3
                v4.universeId = self.props.universeId
                v4.placeId = self.props.entry.placeId
                v4.collectionId = self.props.topicId
                v4.appPage = self.props.appPage
                v4.setGameHidden = self.props.setGameHidden
                v4.menuKey = self.props.hoverKey
                v4.menuOpen = self.props.overflowMenuOpen
                v4.onMenuOpenChanged = self.onMenuOpenChanged
                v4.parentRef = self.props.hoverRef
                v4.isSponsored = self.props.entry.isSponsored
                v4.payerName = self.props.entry.payerName
                v4.sponsoredUserCohort = self.props.sponsoredUserCohort
                v4.adId = self.props.entry.adId
                v4.availableMenuItems = self.props.availableMenuItems
                v4.onGameDetailsActivated = if not FFlagLuaAppContinueSortInstantPlay then
                    nil
                else
                    if not v6.isActive then nil else self.onGameDetailsActivated
                v3 = createElement_9(if not FFlagLuaAppGameTileNotInterestedDirectAction then GameTileOverflowMenu else GameTileContextualActions, v4)
            end
        elseif isHidden then
            v3 = nil
        else
            createElement_9 = React.createElement
            v4 = {isHovered = self.props.isHovered}
            isSelected_3 = if not FFlagLuaAppGameTileSelectionVideoPlayback then
                self.state.isSelected
            else
                self.props.isSelected
            v4.isSelected = isSelected_3
            v4.universeId = self.props.universeId
            v4.placeId = self.props.entry.placeId
            v4.collectionId = self.props.topicId
            v4.appPage = self.props.appPage
            v4.setGameHidden = self.props.setGameHidden
            v4.menuKey = self.props.hoverKey
            v4.menuOpen = self.props.overflowMenuOpen
            v4.onMenuOpenChanged = self.onMenuOpenChanged
            v4.parentRef = self.props.hoverRef
            v4.isSponsored = self.props.entry.isSponsored
            v4.payerName = self.props.entry.payerName
            v4.sponsoredUserCohort = self.props.sponsoredUserCohort
            v4.adId = self.props.entry.adId
            v4.availableMenuItems = self.props.availableMenuItems
            v4.onGameDetailsActivated = if not FFlagLuaAppContinueSortInstantPlay then
                nil
            else
                if not v6.isActive then nil else self.onGameDetailsActivated
            v3 = createElement_9(if not FFlagLuaAppGameTileNotInterestedDirectAction then GameTileOverflowMenu else GameTileContextualActions, v4)
        end
    end

    local createElement_10 = React.createElement
    local v12 = {
        BackgroundTransparency = 1,
        Size = Size,
        ZIndex = self.props.ZIndex,
        LayoutOrder = self.props.layoutOrder,
        ref = self.gameTileRef,
    }
    v5 = {}
    local createElement_11 = React.createElement
    local v13 = {
        isUnifiedGameTile = true,
        SelectionOrder = self.props.SelectionOrder,
        Selectable = not isHidden,
    }
    v13.hoverPadding = if FFlagLuaAppMigrateGameTileHoverFixes then
        nil
    else
        if self.props.useGridTile then nil else a3.Tokens.Size.Size_200
    v13.numLinesForTitle = self.props.contentTextLineCount
    v13.numLinesForMetadata = self.props.metadataTextLineCount
    v13.imageAspectRatio = v7
    v13.isContained = self.props.isContained
    v13.containmentSidePadding = GameTileViewConfig.getContainmentSidePadding(a3.Tokens, self.props.gameTileLayoutType, self.props.foundationTokens)
    v13.Size = UDim2.fromScale(1, 1)
    v13.image = imageThumbnail
    v13.thumbnailComponent = v1
    v13.title = if not isHidden then name else nil
    v13.isDisabled = if not isHidden then self.props.isDisabled else true
    v13.onActivated = if not FFlagLuaAppContinueSortInstantPlay then
        if not FFlagLuaAppGameTileExtractGameDetailsCallback then
            if not FFlagLuaAppGameDetailsAttributionFix then
                self.onActivated
            else
                if isHidden then
                    self.onActivated
                else
                    function() -- Line: 1173; upvalues: onGameTileActivated (val), self (val)
                        onGameTileActivated(self.isMounted)
                    end
        else
            if isHidden then self.onActivated else self.onGameDetailsActivated
    else
        if not v6.isTreatment1 then
            if not FFlagLuaAppGameTileExtractGameDetailsCallback then
                if not FFlagLuaAppGameDetailsAttributionFix then
                    self.onActivated
                else
                    if isHidden then
                        self.onActivated
                    else
                        function() -- Line: 1173; upvalues: onGameTileActivated (val), self (val)
                            onGameTileActivated(self.isMounted)
                        end
            else
                if isHidden then self.onActivated else self.onGameDetailsActivated
        else
            if isHidden then
                if not FFlagLuaAppGameTileExtractGameDetailsCallback then
                    if not FFlagLuaAppGameDetailsAttributionFix then
                        self.onActivated
                    else
                        if isHidden then
                            self.onActivated
                        else
                            function() -- Line: 1173; upvalues: onGameTileActivated (val), self (val)
                                onGameTileActivated(self.isMounted)
                            end
                else
                    if isHidden then self.onActivated else self.onGameDetailsActivated
            else
                self.onInstantPlayActivated
    v13.onGuiStateChanged = self.props.onGuiStateChanged
    v13.onSelectionGained = self.onSelectionGained
    v13.onSelectionLost = self.onSelectionLost
    v13.onTouchLongPress = if isHidden then nil else self.onTouchLongPress
    v13.onMetadataActivated = if not FFlagLuaAppContinueSortInstantPlay then
        nil
    else
        if not v6.isTreatment1 then nil else if isHidden then nil else self.onGameDetailsActivated
    v13.reducedMotion = a2
    v13.isHovered = if not isHidden then self.props.isHovered else false
    v13.forwardRef = self.props.hoverRef
    v13.hidePlayButton = if not isHidden then self.props.hidePlayButton else true
    v13.hoverActionRow = if self.props.hidePlayButton or isHidden then
        nil
    else
        if not FFlagLuaAppContinueSortInstantPlay then
            React.createElement(
                AppExperienceActionRow,
                {
                    launchSource = "ExperienceTile",
                    horizontalPadding = 0,
                    verticalPadding = 0,
                    universeId = self.props.navigationUniverseId,
                    referralSource = self.props.referralSource,
                    reportExperienceLaunched = self.reportExperienceLaunchedFromActionBar,
                    openGameDetails = if not FFlagLuaAppGameTileExtractGameDetailsCallback then
                        if not FFlagLuaAppGameDetailsAttributionFix then
                            self.onActivated
                        else
                            function() -- Line: 1200; upvalues: onGameTileActivated (val), self (val)
                                onGameTileActivated(self.isMounted)
                            end
                    else
                        self.onGameDetailsActivated,
                    entry = self.props.entry,
                    launchExperienceEventContext = self.props.launchExperienceEventContext,
                    fetchDelayInSeconds = game:GetFastInt("LuaAppGameTileHoverDelayMs") / 1000,
                    index = self.props.index,
                    height = playButtonHeight,
                    showButtonText = v7 > 1,
                    isUnifiedGameTileEnabled = if not FFlagLuaAppUnifyPlayButtonTile then nil else true,
                    placeIdOverride = self.props.entry.placeIdOverride,
                    launchDataOverride = self.props.entry.launchDataOverride,
                }
            )
        else
            if v6.isActive then
                nil
            else
                React.createElement(
                    AppExperienceActionRow,
                    {
                        launchSource = "ExperienceTile",
                        horizontalPadding = 0,
                        verticalPadding = 0,
                        universeId = self.props.navigationUniverseId,
                        referralSource = self.props.referralSource,
                        reportExperienceLaunched = self.reportExperienceLaunchedFromActionBar,
                        openGameDetails = if not FFlagLuaAppGameTileExtractGameDetailsCallback then
                            if not FFlagLuaAppGameDetailsAttributionFix then
                                self.onActivated
                            else
                                function() -- Line: 1200; upvalues: onGameTileActivated (val), self (val)
                                    onGameTileActivated(self.isMounted)
                                end
                        else
                            self.onGameDetailsActivated,
                        entry = self.props.entry,
                        launchExperienceEventContext = self.props.launchExperienceEventContext,
                        fetchDelayInSeconds = game:GetFastInt("LuaAppGameTileHoverDelayMs") / 1000,
                        index = self.props.index,
                        height = playButtonHeight,
                        showButtonText = v7 > 1,
                        isUnifiedGameTileEnabled = if not FFlagLuaAppUnifyPlayButtonTile then nil else true,
                        placeIdOverride = self.props.entry.placeIdOverride,
                        launchDataOverride = self.props.entry.launchDataOverride,
                    }
                )
    v13.thumbnailOverlay = if not isHidden then v10 else nil
    v13.overflowMenu = v3
    v13.footerMetadata = if not isHidden then v8 else nil
    v13.textSizeOffset = self.props.textSizeOffset
    v13.hideMetadata = self.props.hideMetadata
    v13.isTouchPreferredInput = if not FFlagLuaAppContinueSortInstantPlay then
        nil
    else
        self.props.isTouchPreferredInput
    v5.Tile = createElement_11(GameTileView, v13)
    v5.VideoPlaybackDetector = self.props.videoPlaybackDetector
    v5.InstantPlayLauncher = if not FFlagLuaAppContinueSortInstantPlay
        or not v6.isActive or not self.state.instantPlayRequested then
        nil
    else
        React.createElement(
            InstantPlayLauncher,
            {
                launchSource = "ExperienceTile",
                universeId = self.props.navigationUniverseId,
                referralSource = self.props.referralSource,
                eventContext = DiscoveryAnalytics.Constants.Context.InstantPlay,
                launchData = self.props.entry.launchDataOverride,
                placeId = self.props.entry.placeIdOverride,
                reportExperienceLaunched = self.reportExperienceLaunchedFromInstantPlay,
                openGameDetails = self.onGameDetailsActivated,
                onLaunchAttemptCompleted = self.onInstantPlayAttemptCompleted,
            }
        )

    return createElement_10("Frame", v12, v5)
end

function v1.render(a1) -- Line: 1246; upvalues: DiscoveryAppLaunchTracker (val), withStyle (val)
    if DiscoveryAppLaunchTracker.isEnabled() and DiscoveryAppLaunchTracker.default then
        DiscoveryAppLaunchTracker.default:trackTileRender()
    end

    if a1.props.game == nil then
        return nil
    end

    return withStyle(function(a1_2) -- Line: 1256; upvalues: a1 (val)
        return a1:renderContent(a1_2.Settings.ReducedMotion, a1_2, a1.props.foundationTokens)
    end)
end

function v1.didMount(a1) -- Line: 1262; upvalues: ImpressionsTagUtility (val)
    a1.isMounted = true
    ImpressionsTagUtility.AddTag(a1.gameTileRef, a1.props.impressionsTag, a1.props.index)

    if not a1.props.useGridTile
        and a1.props.friendFooterEnabled
        and a1.props.hasInGameFriends then
        a1:setState({canDisplayFriendFooter = true})
    end

    if a1.props.useGridTile then
        a1.loadWideThumbnail()
    end
end

function v1.willUnmount(a1) -- Line: 1277; upvalues: ImpressionsTagUtility (val)
    a1.isMounted = false
    ImpressionsTagUtility.RemoveTag(a1.gameTileRef, a1.props.impressionsTag, a1.props.index)
    a1.gameInfoSubscription.dispose()
end

function v1.didUpdate(a1, a2) -- Line: 1283; upvalues: ImpressionsTagUtility (val)
    a1.gameInfoSubscription.update(a1.props.entry.universeId)

    if a2.impressionsTag ~= a1.props.impressionsTag
        or a2.index ~= a1.props.index then
        ImpressionsTagUtility.RemoveTag(a1.gameTileRef, a2.impressionsTag, a2.index)
        ImpressionsTagUtility.AddTag(a1.gameTileRef, a1.props.impressionsTag, a1.props.index)
    end

    if a1.props.useGridTile and a2.universeId ~= a1.props.universeId then
        a1.loadWideThumbnail()
    end

    if not a1.props.useGridTile then
        if a2.friendFooterEnabled ~= a1.props.friendFooterEnabled then
            if a1.props.friendFooterEnabled and a1.props.hasInGameFriends then
                a1:setState({canDisplayFriendFooter = true})
            end
        elseif a2.hasInGameFriends ~= a1.props.hasInGameFriends
            and a1.props.friendFooterEnabled
            and a1.props.hasInGameFriends then
            a1:setState({canDisplayFriendFooter = true})
        end
    end
end

local u2692 = RoactRodux.connect(
    function(a1, a2)
        -- Line: 1310
        -- upvalues: FFlagLuaAppGameDetailsAttributionFix (val), GameInfosReducer (val), GameTileConstants (val)
        -- upvalues: getGameTileLayoutData (val), FFlagLuaAppHomeThumbnailPrefetch (val)
        -- upvalues: resolveGameTileThumbnailUri (val), ItemLayoutDataParsingUtils (val)
        -- upvalues: formatExperienceThumbnail (val), formatExperienceIcon (val)
        -- upvalues: FFlagLuaAppHomeMomentVideoFallback (val), getLayoutDataVideo (val), u415 (val)
        local primaryWideVideoAssetId, v1, v2, v3, v4
        local universeId = a2.entry.universeId
        local navigationUniverseId = nil

        if not FFlagLuaAppGameDetailsAttributionFix then
            navigationUniverseId = if not a2.entry.navigationUniverseId then
                a2.entry.universeId
            else
                if a2.entry.navigationUniverseId == "" then
                    a2.entry.universeId
                else
                    if a2.entry.navigationUniverseId == "0" then
                        a2.entry.universeId
                    else
                        a2.entry.navigationUniverseId
        end

        local u25 = a1.Personalization[GameInfosReducer.key][universeId]
        local friendActivityTitle = u25 and u25.friendActivityTitle or nil
        local v5 = if a2.gameTileLayoutType ~= "Event" then
            if a2.gameTileLayoutType ~= "Wide" then
                false
            else
                a2.playButtonStyle == GameTileConstants.PlayButtonStyleValues.Disabled
        else
            a2.playButtonStyle ~= GameTileConstants.PlayButtonStyleValues.Enabled
        local v6 = getGameTileLayoutData(u25, a2.topicId)
        local gameIconUrl = a2.gameIconUrl

        if not FFlagLuaAppHomeThumbnailPrefetch then
            v4 = formatExperienceThumbnail((if not a2.entry.primaryWideImageAssetId then ItemLayoutDataParsingUtils.getWideImageAssetId(v6) else a2.entry.primaryWideImageAssetId) or u25 and u25.primaryWideAssetId or nil, a2.entry.placeId)
            v1 = if not a2.useGridTile then formatExperienceIcon(gameIconUrl, universeId) else v4
        else
            local function resolveThumbnail(a1)
                -- Line: 1347
                -- upvalues: resolveGameTileThumbnailUri (upval), gameIconUrl (val), universeId (val), a2 (val)
                -- upvalues: u25 (val)
                -- types: a1: boolean
                return resolveGameTileThumbnailUri({
                    iconUrl = gameIconUrl,
                    universeId = universeId,
                    placeId = a2.entry.placeId,
                    useGridTile = a1,
                    perEntryWideAssetId = a2.entry.primaryWideImageAssetId,
                    game = u25,
                    topicId = a2.topicId,
                })
            end

            v2 = a2.useGridTile == true
            v1 = resolveGameTileThumbnailUri({
                iconUrl = gameIconUrl,
                universeId = universeId,
                placeId = a2.entry.placeId,
                useGridTile = v2,
                perEntryWideAssetId = a2.entry.primaryWideImageAssetId,
                game = u25,
                topicId = a2.topicId,
            })
            v4 = if not a2.useGridTile then
                resolveGameTileThumbnailUri({
                    useGridTile = true,
                    iconUrl = gameIconUrl,
                    universeId = universeId,
                    placeId = a2.entry.placeId,
                    perEntryWideAssetId = a2.entry.primaryWideImageAssetId,
                    game = u25,
                    topicId = a2.topicId,
                })
            else
                v1
        end

        v2 = nil

        if FFlagLuaAppHomeMomentVideoFallback then
            v3 = getLayoutDataVideo(v6, a2.entry.primaryWideVideoAssetId)
            primaryWideVideoAssetId = v3 and v3.assetId
            v2 = v3 and v3.accessContext
        else
            primaryWideVideoAssetId = if not a2.entry.primaryWideVideoAssetId then
                v6 and v6.primaryMediaAsset and v6.primaryMediaAsset.wideVideoAssetId
            else
                a2.entry.primaryWideVideoAssetId
        end

        v3 = if not primaryWideVideoAssetId then nil else ("rbxassetid://%*"):format(primaryWideVideoAssetId)
        local friendVisits = u25 and u25.friendVisits or u415
        local friendVisitedString = if not u25 then
            nil
        else
            if u25.friendVisitedString == "" then nil else u25.friendVisitedString
        local footer = v6 and v6.footer or nil

        return {
            game = u25,
            universeId = universeId,
            navigationUniverseId = if FFlagLuaAppGameDetailsAttributionFix then nil else navigationUniverseId,
            name = v6 and v6.title,
            imageThumbnail = v1,
            wideThumbnail = v4,
            videoThumbnail = v3,
            videoAccessContext = if not FFlagLuaAppHomeMomentVideoFallback then nil else v2,
            friendActivityTitle = friendActivityTitle,
            friendVisits = friendVisits,
            friendVisitedString = friendVisitedString,
            hidePlayButton = v5,
            footerLayoutData = footer,
        }
    end,
    function(a1) -- Line: 1408; upvalues: OpenCentralOverlayForPlacesList (val), OpenSponsoredTooltip (val)
        return {
            openContextualMenu = function(a1_2, a2, a3) -- Line: 1410; upvalues: a1 (val), OpenCentralOverlayForPlacesList (upval)
                a1(OpenCentralOverlayForPlacesList(a1_2, a2, a3))
            end,
            openSponsoredTooltip = function(a1_2) -- Line: 1413; upvalues: a1 (val), OpenSponsoredTooltip (upval)
                return a1(OpenSponsoredTooltip(a1_2))
            end,
        }
    end
)(v1)

if not FFlagLuaAppGameDetailsAttributionFix then
    u2692 = RoactServices.connect({networking = RoactNetworking})(u2692)
end

local function v3(a1)
    -- Line: 1425
    -- upvalues: React (val), useTokens (val), FFlagLuaAppNonSduiStandardTileIarcRatingIcon (val), Responsive (val)
    -- upvalues: GameHydrationReact (val), useIsHoveredTile (val), useUiModeInfo (val), UiMode (val)
    -- upvalues: useValidTileBadges (val), useSelector (val), FFlagLuaAppMigrateGameTileActiveFriendsHydrationFix (val)
    -- upvalues: useHasInGameFriends (val), FFlagGameTileMigrateOffLegacyPresence (val)
    -- upvalues: useGetOnlineFriendsByUniverseId (val), Cryo (val), useInGameUserIds (val)
    -- upvalues: FFlagLuaAppGameTileSelectionVideoPlayback (val), FFlagLuaAppSuppressVideoDetectorDuringScroll (val)
    -- upvalues: FFlagLuaAppFixHiddenTileVideoCleanup (val), FFlagLuaAppGameDetailsAttributionFix (val)
    -- upvalues: useRoactService (val), RoactNetworking (val), sponsoredGamesRecordClick (val)
    -- upvalues: HoverTileCoordinator (val), VideoEndReason (val), VideoPlaybackCoordinator (val)
    -- upvalues: GameCollectionItemTypes (val), GetFFlagEnableNavigationPerformanceIntervals (val)
    -- upvalues: IntervalPerformanceTracker (val), useOverflowMenuOpen (val), useTriggerFeedback (val)
    -- upvalues: FFlagLuaAppContinueSortInstantPlay (val), u448 (val), getAvailableGameTileOverflowMenuItems (val)
    -- upvalues: FFlagLuaAppEnableReportExperience (val), useHasVideoThumbnailSelector (val)
    -- upvalues: useTagAsViewportAutoplayCandidate (val), FFlagLuaAppTileVideoCandidateOnly (val)
    -- upvalues: FFlagLuaAppOneByTwoHoverIdleAutoplay (val), FFlagLuaAppEdpMediaGalleryVideoPreview (val)
    -- upvalues: usePreferredInput (val), GameVideoPlaybackDetector (val), FIntLuaAppGameTileVideoDwellTimeInSec (val)
    -- upvalues: FIntLuaAppGameTileVideoVisiblePercent (val), FFlagLuaAppUsePrevalidatedVideoGamePlayability (val)
    -- upvalues: u2692 (ref)
    local u124, v1, v2, v3, v4
    local v5 = React.useRef(nil)
    local v6 = useTokens()
    local v7 = if not FFlagLuaAppNonSduiStandardTileIarcRatingIcon then
        nil
    else
        Responsive.useBreakpointXOrSmaller(Responsive.Keys.Small)
    local useHoverTile = a1.useHoverTile
    local v8 = GameHydrationReact.useGameIcon(a1.entry.universeId)
    local v9 = ("%*_%*_%*"):format(a1.impressionsTag or "", a1.index or "0", a1.gameTileLayoutType or "Narrow")

    if a1.impressionsTag == nil or a1.index == nil then
        useHoverTile = false
    end

    local v10 = useIsHoveredTile(v5, v9, useHoverTile)
    local useHoverTile_2 = if not (useUiModeInfo().uiMode == UiMode.TenFoot) then
        a1.useHoverTile
    else
        true
    local useExperienceTileMetadata = if a1.useExperienceTileMetadata == nil then
        v4
    else
        a1.useExperienceTileMetadata
    local v11 = useValidTileBadges(a1.entry.universeId, a1.topicId, a1.badgeOverride)
    local v12 = useSelector(function(a1) -- Line: 1453
        return a1.LocalUserId
    end)
    local v13 = nil

    if not FFlagLuaAppMigrateGameTileActiveFriendsHydrationFix then
        v13 = useSelector(function(a1) -- Line: 1459
            return a1.Users
        end)
    end

    local v14 = useSelector(function(a1_2) -- Line: 1464; upvalues: a1 (val)
        return a1_2.InGameUsersByGame[a1.entry.universeId]
    end)
    local v15 = useHasInGameFriends(v12, v13, v14)
    local u97 = if not FFlagGameTileMigrateOffLegacyPresence then
        nil
    else
        useGetOnlineFriendsByUniverseId(a1.entry.universeId)

    if not FFlagGameTileMigrateOffLegacyPresence then
        v1 = nil
    else
        v2 = {u97}
        v1 = React.useMemo(
            function() -- Line: 1475; upvalues: Cryo (upval), u97 (val)
                return Cryo.List.map(
                    u97 or {},
                    function(a1) -- Line: 1476
                        return a1.id
                    end
                )
            end,
            v2
        )
    end

    local v16 = if not FFlagLuaAppMigrateGameTileActiveFriendsHydrationFix then
        nil
    else
        if not FFlagGameTileMigrateOffLegacyPresence then useInGameUserIds(v12, v14) else v1
    v2, u124 = React.useState(false)
    local v17 = nil
    local v18 = nil
    local v19 = nil

    if FFlagLuaAppGameTileSelectionVideoPlayback then
        local v20
        v20, v3 = React.useState(false)
        v17 = v20
        local u136 = v3
        local useCallback = React.useCallback
        local v21 = {a1.onSelectionGained}
        v18 = useCallback(
            function(a1_2, a2, a3) -- Line: 1496; upvalues: u136 (ref), a1 (val)
                u136(true)

                if a1.onSelectionGained then
                    a1.onSelectionGained(a1_2, a2, a3)
                end
            end,
            v21
        )
        local useCallback_2 = React.useCallback
        v21 = {a1.onSelectionLost}
        v19 = useCallback_2(
            function() -- Line: 1504; upvalues: u136 (ref), a1 (val)
                u136(false)

                if a1.onSelectionLost then
                    a1.onSelectionLost()
                end
            end,
            v21
        )
    end

    local u160 = false

    if a1.videoPlaybackContext ~= nil then
        u160 = a1.videoPlaybackContext.disablePlayback == true
    end

    v3 = FFlagLuaAppSuppressVideoDetectorDuringScroll

    if v3 then
        v3 = false

        if a1.videoPlaybackContext ~= nil then
            v3 = a1.videoPlaybackContext.disableDetectors == true
        end
    end

    local useEffect = React.useEffect
    local v22 = {a1.isHidden, u160}

    useEffect(
        function()
            -- Line: 1518
            -- upvalues: FFlagLuaAppFixHiddenTileVideoCleanup (upval), a1 (val), u160 (val), u124 (val)
            if not FFlagLuaAppFixHiddenTileVideoCleanup then
                if u160 then
                    u124(false)
                end
            elseif a1.isHidden or u160 then
                u124(false)
            end
        end,
        v22
    )

    local u190 = nil
    local navigationUniverseId = nil
    v22 = nil
    local u215 = nil

    if FFlagLuaAppGameDetailsAttributionFix then
        u190 = useRoactService(RoactNetworking)
        navigationUniverseId = if not a1.entry.navigationUniverseId then
            a1.entry.universeId
        else
            if a1.entry.navigationUniverseId == "" then
                a1.entry.universeId
            else
                if a1.entry.navigationUniverseId == "0" then
                    a1.entry.universeId
                else
                    a1.entry.navigationUniverseId
        local useCallback_3 = React.useCallback
        local v23 = {u190, a1.entry.isSponsored, a1.entry.adId}
        u215 = useCallback_3(
            function() -- Line: 1541; upvalues: a1 (val), sponsoredGamesRecordClick (upval), u190 (ref)
                local entry = a1.entry

                if entry.isSponsored then
                    sponsoredGamesRecordClick(u190, entry.adId)
                end
            end,
            v23
        )
        local useCallback_4 = React.useCallback
        v23 = {
            a1.isHovered,
            a1.index,
            a1.videoAnalytics,
            a1.onActivated,
            a1.source,
            a1.referralSource,
            a1.onPeekViewClosed,
            a1.navigateToGameDetails,
            a1.reportGameDetailOpened,
            navigationUniverseId,
            u215,
            a1.entry.placeIdOverride,
            a1.entry.launchDataOverride,
            if not a1.videoPlaybackContext then
                nil
            else
                a1.videoPlaybackContext.videoPlaybackCoordinator,
        }
        v22 = useCallback_4(
            function(a1_2)
                -- Line: 1550
                -- upvalues: a1 (val), HoverTileCoordinator (upval), VideoEndReason (upval), navigationUniverseId (ref)
                -- upvalues: VideoPlaybackCoordinator (upval), GameCollectionItemTypes (upval)
                -- upvalues: GetFFlagEnableNavigationPerformanceIntervals (upval), IntervalPerformanceTracker (upval)
                -- upvalues: u215 (ref)
                local v1

                if a1.isHovered then
                    HoverTileCoordinator.default:reset()
                end

                if not a1.videoPlaybackContext
                    or not a1.videoPlaybackContext.videoPlaybackCoordinator then
                    v1 = navigationUniverseId
                    VideoPlaybackCoordinator.default:reset(VideoEndReason.TileClicked, nil, v1, nil)
                else
                    v1 = navigationUniverseId
                    a1.videoPlaybackContext.videoPlaybackCoordinator:reset(VideoEndReason.TileClicked, nil, v1, nil)
                end

                if a1_2 then
                    if a1.onActivated then
                        a1.onActivated()
                    end

                    local v2 = {
                        source = a1.source,
                        index = a1.index,
                        referralSource = a1.referralSource,
                        onPeekViewClosed = a1.onPeekViewClosed,
                        placeIdOverride = a1.entry.placeIdOverride,
                    }
                    local v3 = {
                        launchData = if not a1.entry.launchDataOverride then
                            nil
                        else
                            a1.entry.launchDataOverride,
                    }
                    local tileType = a1.entry.tileType
                        or GameCollectionItemTypes.GameCollectionItemType.GameTile
                    v3.tileType = tileType
                    v3.nativeAdData = a1.entry.adId
                    v2.experienceJoinData = v3

                    if GetFFlagEnableNavigationPerformanceIntervals() then
                        IntervalPerformanceTracker:startTracking("AppGameTile_to_GameDetail", 2)
                    end

                    a1.navigateToGameDetails(navigationUniverseId, v2)
                    a1.reportGameDetailOpened(a1.index, navigationUniverseId)
                    u215()
                end
            end,
            v23
        )
    end

    local v24 = useOverflowMenuOpen(v9)
    local v25 = useTriggerFeedback()
    local u285 = if not FFlagLuaAppContinueSortInstantPlay then
        nil
    else
        u448(a1.enableInstantPlay, a1.instantPlayTreatment)
    local useMemo_2 = React.useMemo
    local v26 = {
        a1.entry.isSponsored,
        a1.enableExplicitFeedback,
        a1.enableSponsoredFeedback,
        a1.enableReportAd,
        if not FFlagLuaAppContinueSortInstantPlay then nil else u285.isTreatment1,
        if not FFlagLuaAppEnableReportExperience then nil else a1.enableReportExperience,
    }
    local v27 = useMemo_2(
        function()
            -- Line: 1622
            -- upvalues: getAvailableGameTileOverflowMenuItems (upval), a1 (val)
            -- upvalues: FFlagLuaAppContinueSortInstantPlay (upval), u285 (val)
            -- upvalues: FFlagLuaAppEnableReportExperience (upval)
            return getAvailableGameTileOverflowMenuItems({
                isSponsored = a1.entry.isSponsored,
                enableExplicitFeedback = a1.enableExplicitFeedback,
                enableSponsoredFeedback = a1.enableSponsoredFeedback,
                enableReportAd = a1.enableReportAd,
                enableGameDetails = if not FFlagLuaAppContinueSortInstantPlay then nil else u285.isTreatment1,
                enableReportExperience = if not FFlagLuaAppEnableReportExperience then nil else a1.enableReportExperience,
            })
        end,
        v26
    )
    local v28 = useHasVideoThumbnailSelector(a1.entry.universeId, a1.topicId)
    v26 = true

    if a1.entry.primaryWideVideoAssetId == nil then
        v26 = v28
    end

    local v29 = v5
    local v30 = if not FFlagLuaAppOneByTwoHoverIdleAutoplay or not v26 then
        nil
    else
        {isUserIntentModeAutoplayCandidate = false, videoKey = v9}

    useTagAsViewportAutoplayCandidate(v29, a1.videoPlaybackContext, if not FFlagLuaAppTileVideoCandidateOnly then nil else v26, if not FFlagLuaAppFixHiddenTileVideoCleanup then nil else a1.isHidden, nil, nil, nil, v30)

    local v31 = nil

    if not FFlagLuaAppGameTileSelectionVideoPlayback then
        v31 = if not FFlagLuaAppEdpMediaGalleryVideoPreview then nil else usePreferredInput()
    end

    if not v26 or a1.isHidden then
        v29 = nil
    else
        local createElement, v32

        if not FFlagLuaAppSuppressVideoDetectorDuringScroll then
            if u160 then
                v29 = nil
            else
                createElement = React.createElement
                v32 = {
                    videoKey = v9,
                    itemIndex = a1.index,
                    universeId = a1.entry.universeId,
                    tileRef = v5,
                    isHoverSupported = useHoverTile,
                    isHovered = v10,
                }
                v32.isSelected = if not FFlagLuaAppGameTileSelectionVideoPlayback then nil else v17
                v32.autoplay = if not FFlagLuaAppGameTileSelectionVideoPlayback then
                    if not FFlagLuaAppEdpMediaGalleryVideoPreview then
                        nil
                    else
                        v31 == Responsive.Input.Touch
                else
                    nil
                v32.onPlaybackChange = u124
                v32.videoAnalytics = a1.videoAnalytics
                v32.videoDwellTimeInSec = FIntLuaAppGameTileVideoDwellTimeInSec
                v32.videoVisiblePercent = FIntLuaAppGameTileVideoVisiblePercent
                v32.hasPrevalidatedVideoGamePlayability = if not FFlagLuaAppUsePrevalidatedVideoGamePlayability then
                    nil
                else
                    a1.hasPrevalidatedVideoGamePlayability
                v32.pageContext = a1.appPage
                v32.videoPlaybackContext = a1.videoPlaybackContext
                v29 = createElement(GameVideoPlaybackDetector, v32)
            end
        elseif v3 or u160 then
            v29 = nil
        else
            createElement = React.createElement
            v32 = {
                videoKey = v9,
                itemIndex = a1.index,
                universeId = a1.entry.universeId,
                tileRef = v5,
                isHoverSupported = useHoverTile,
                isHovered = v10,
            }
            v32.isSelected = if not FFlagLuaAppGameTileSelectionVideoPlayback then nil else v17
            v32.autoplay = if not FFlagLuaAppGameTileSelectionVideoPlayback then
                if not FFlagLuaAppEdpMediaGalleryVideoPreview then
                    nil
                else
                    v31 == Responsive.Input.Touch
            else
                nil
            v32.onPlaybackChange = u124
            v32.videoAnalytics = a1.videoAnalytics
            v32.videoDwellTimeInSec = FIntLuaAppGameTileVideoDwellTimeInSec
            v32.videoVisiblePercent = FIntLuaAppGameTileVideoVisiblePercent
            v32.hasPrevalidatedVideoGamePlayability = if not FFlagLuaAppUsePrevalidatedVideoGamePlayability then
                nil
            else
                a1.hasPrevalidatedVideoGamePlayability
            v32.pageContext = a1.appPage
            v32.videoPlaybackContext = a1.videoPlaybackContext
            v29 = createElement(GameVideoPlaybackDetector, v32)
        end
    end

    return (React.createElement(
        u2692,
        (Cryo.Dictionary.join(
            a1,
            {
                useExperienceTileMetadata = useExperienceTileMetadata,
                hasBackground = useHoverTile_2,
                gameIconUrl = v8,
                hoverRef = v5,
                isHoverSupported = useHoverTile,
                isHovered = v10,
                isSelected = if not FFlagLuaAppGameTileSelectionVideoPlayback then nil else v17,
                isVideoPlaying = v2,
                tileBadges = v11,
                foundationTokens = v6,
                users = v13,
                inGameUsersByGame = v14,
                hasInGameFriends = v15,
                inGameUserIds = if not FFlagLuaAppMigrateGameTileActiveFriendsHydrationFix then nil else v16,
                networking = if not FFlagLuaAppGameDetailsAttributionFix then nil else u190,
                navigationUniverseId = if not FFlagLuaAppGameDetailsAttributionFix then nil else navigationUniverseId,
                onGameTileActivated = if not FFlagLuaAppGameDetailsAttributionFix then nil else v22,
                recordSponsoredGameClick = if not FFlagLuaAppGameDetailsAttributionFix then nil else u215,
                overflowMenuOpen = v24,
                hoverKey = v9,
                triggerFeedback = v25,
                availableMenuItems = v27,
                onSelectionGained = if not FFlagLuaAppGameTileSelectionVideoPlayback then a1.onSelectionGained else v18,
                onSelectionLost = if not FFlagLuaAppGameTileSelectionVideoPlayback then a1.onSelectionLost else v19,
                videoPlaybackDetector = v29,
                isCompact = if not FFlagLuaAppNonSduiStandardTileIarcRatingIcon then nil else v7,
            }
        ))
    ))
end

return if not FFlagSignalsNavP3fGameDetails then v3 else React.memo(v3)