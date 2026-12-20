-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SponsoredTiles.SponsoredTiles.OneByTwoTile
-- Decompile time: 67.74 ms

local SponsoredTiles = script:FindFirstAncestor("SponsoredTiles")
local Parent = SponsoredTiles.Parent
local GameTile = require(Parent.GameTile)
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Responsive = require(Parent.Responsive)
local Image = Foundation.Image
local ButtonSize = Foundation.Enums.ButtonSize
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local PlayButton = require(Parent.GamePlayButton).PlayButton
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local DiscoveryTypes = require(Parent.DiscoveryTypes)
local OmniRecommendationsContentType = DiscoveryTypes.OmniRecommendationsContentType
local GameCollectionItemTypes = DiscoveryTypes.GameCollectionItemTypes
local GameHydrationReact = require(Parent.GameHydrationReact)
local useNavigation = require(Parent.Navigation).useNavigation
local AppPage = require(Parent.RobloxAppEnums).AppPage
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactServiceTags = require(Parent.RoactServiceTags)
local RoactNetworking = RoactServiceTags.RoactNetworking
local AppSessionService = RoactServiceTags.AppSessionService
local RobloxAppSessionization = require(Parent.RobloxAppSessionization)
local SetGamePlaySession = RobloxAppSessionization.SetGamePlaySession
local SessionType = RobloxAppSessionization.SessionType
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local sponsoredGamesRecordClick = DiscoveryAnalytics.Requests.sponsoredGamesRecordClick
local SponsoredTilesTelemetry = require(Parent.SponsoredTilesTelemetry)
local OneByTwoTileTelemetry = SponsoredTilesTelemetry.OneByTwoTileTelemetry
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger

require(SponsoredTiles.types)

local SponsoredFootnoteLabel = require(SponsoredTiles.SponsoredFootnoteLabel)
local openAdClickoutUrl = require(SponsoredTiles.openAdClickoutUrl)
local VideoPlayer = require(Parent.VideoPlayer)
local VideoDisplay = VideoPlayer.VideoDisplay
local VideoLoadingState = VideoPlayer.VideoLoadingState
local VideoUtils = require(Parent.VideoUtils)
local VideoPlaybackDetector = VideoUtils.VideoPlaybackDetector
local VideoPlaybackDetectionMethod = VideoUtils.VideoPlaybackDetectionMethod
local VideoPlaybackCoordinator = VideoUtils.VideoPlaybackCoordinator
local useTagAsViewportAutoplayCandidate = VideoUtils.useTagAsViewportAutoplayCandidate
local AdsViewportAutoplayCandidateTag = require(script.Parent.AdsViewportAutoplayCandidateTag)
local useTagAsAdsViewportAutoplayCandidate = require(script.Parent.useTagAsAdsViewportAutoplayCandidate)
local getPlaybackDetectionMethod = VideoUtils.getPlaybackDetectionMethod
local useCanDevicePlayVideoPreview = VideoUtils.useCanDevicePlayVideoPreview
local VideoEndReason = VideoUtils.AnalyticsEnums.VideoEndReason
local useTagAsSponsoredAdViewabilityCandidate = require(Parent.SponsoredAdViewability).useTagAsSponsoredAdViewabilityCandidate
local ImpressionsTagUtility = require(Parent.Impressions).ImpressionsTagUtility
local useIsHoveredTile = GameTile.useIsHoveredTile
local useValidTileBadges = GameTile.useValidTileBadges
local GameTileThumbnailBadges = GameTile.GameTileThumbnailBadges
local HoverTileCoordinator = GameTile.HoverTileCoordinator
local TileVideoBlockingConfig = GameTile.TileVideoBlockingConfig
local getAvailableGameTileOverflowMenuItems = GameTile.getAvailableGameTileOverflowMenuItems
local SpanTileOverflowMenu = require(SponsoredTiles.SpanTileOverflowMenu.SpanTileOverflowMenu)
local AppBlox = require(Parent.AppBlox)
local getOverflowMenuSignalStore = AppBlox.getOverflowMenuSignalStore
local useOverflowMenuOpen = AppBlox.useOverflowMenuOpen
local useTriggerFeedback = require(Parent.InteractionFeedback).useTriggerFeedback
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppFeatureTileHapticsFix = SharedFlags.FFlagLuaAppFeatureTileHapticsFix
local FIntLuaAppGameTileVideoDwellTimeInSec = SharedFlags.FIntLuaAppGameTileVideoDwellTimeInSec
local FIntLuaAppGameTileVideoVisiblePercent = SharedFlags.FIntLuaAppGameTileVideoVisiblePercent
local FFlagLuaAppGameTileSelectionVideoPlayback = SharedFlags.FFlagLuaAppGameTileSelectionVideoPlayback
local FFlagLuaAppSuppressVideoDetectorDuringScroll = SharedFlags.FFlagLuaAppSuppressVideoDetectorDuringScroll
local FFlagLuaAppSuppressOneByTwoVideoDetectorDuringScroll = SharedFlags.FFlagLuaAppSuppressOneByTwoVideoDetectorDuringScroll
local FFlagLuaAppSduiSponsoredOneByTwoTile = SharedFlags.FFlagLuaAppSduiSponsoredOneByTwoTile
local FFlagLuaAppAdClickoutDeeplink = SharedFlags.FFlagLuaAppAdClickoutDeeplink
local FFlagLuaAppOneByTwoHoverIdleAutoplay = SharedFlags.FFlagLuaAppOneByTwoHoverIdleAutoplay
local FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback = SharedFlags.FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback
local FFlagLuaAppEnableReportExperience = SharedFlags.FFlagLuaAppEnableReportExperience
local FFlagLuaAppEnableOneByTwoTileFunnelTelemetry = SharedFlags.FFlagLuaAppEnableOneByTwoTileFunnelTelemetry
local FFlagLuaAppAllowNoCtaGameOneByTwoTiles = SharedFlags.FFlagLuaAppAllowNoCtaGameOneByTwoTiles
local FFlagLuaAppSponsoredTileFootnoteText = SharedFlags.FFlagLuaAppSponsoredTileFootnoteText
local FFlagLuaAppSponsoredTileBadgeContentPadding = require(SponsoredTiles.Flags.FFlagLuaAppSponsoredTileBadgeContentPadding)
local FFlagLuaAppAdClickoutEvent = require(SponsoredTiles.Flags.FFlagLuaAppAdClickoutEvent)
local v1 = game:DefineFastInt("LuaAppOneByTwoTileLogoWidthPercentLandscape", 40)
local v2 = game:DefineFastInt("LuaAppOneByTwoTileLogoWidthPercentSquare", 25)
local v3 = game:DefineFastInt("LuaAppOneByTwoTileGradientBottomTransparencyPercent", 25)
local v4 = game:DefineFastInt("LuaAppOneByTwoTileGradientTopTransparencyPercent", 100)
local v5 = game:DefineFastInt("LuaAppOneByTwoTileGradientBottomHeightPercent", 50)
local u194 = v1 / 100
local u195 = v2 / 100
local u197 = if not FFlagLuaAppFeatureTileHapticsFix then "OneByTwoTileLongPress" else "TileLongPress"
local u199 = v3 / 100
local u201 = v4 / 100
local u203 = v5 / 100

local function getTextOrDefault(a1, a2) -- Line: 179; types: a1: string?, a2: string?
    if a1 ~= nil and a1 ~= "" then
        return a1
    end

    if a2 ~= nil and a2 ~= "" then
        return a2
    end

    return nil
end

return React.memo(function(a1)
    -- Line: 187
    -- upvalues: useTokens (val), Responsive (val), React (val), useIsHoveredTile (val)
    -- upvalues: OmniRecommendationsContentType (val), GameHydrationReact (val), useOverflowMenuOpen (val)
    -- upvalues: useTriggerFeedback (val), DiscoveryEventErrorLogger (val), GameCollectionItemTypes (val)
    -- upvalues: FFlagLuaAppEnableOneByTwoTileFunnelTelemetry (val), OneByTwoTileTelemetry (val)
    -- upvalues: FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (val), FFlagLuaAppOneByTwoHoverIdleAutoplay (val)
    -- upvalues: VideoPlaybackCoordinator (val), AdsViewportAutoplayCandidateTag (val)
    -- upvalues: useTagAsAdsViewportAutoplayCandidate (val), useTagAsViewportAutoplayCandidate (val)
    -- upvalues: useTagAsSponsoredAdViewabilityCandidate (val), getAvailableGameTileOverflowMenuItems (val)
    -- upvalues: FFlagLuaAppEnableReportExperience (val), FFlagLuaAppSduiSponsoredOneByTwoTile (val), u197 (val)
    -- upvalues: getOverflowMenuSignalStore (val), VideoLoadingState (val)
    -- upvalues: FFlagLuaAppSuppressVideoDetectorDuringScroll (val)
    -- upvalues: FFlagLuaAppSuppressOneByTwoVideoDetectorDuringScroll (val), useCanDevicePlayVideoPreview (val)
    -- upvalues: TileVideoBlockingConfig (val), useRoactService (val), RoactNetworking (val), AppSessionService (val)
    -- upvalues: useNavigation (val), useLocalization (val), FFlagLuaAppAllowNoCtaGameOneByTwoTiles (val)
    -- upvalues: DiscoveryAnalytics (val), sponsoredGamesRecordClick (val), SetGamePlaySession (val), SessionType (val)
    -- upvalues: HoverTileCoordinator (val), VideoEndReason (val), AppPage (val), FFlagLuaAppAdClickoutEvent (val)
    -- upvalues: SponsoredTilesTelemetry (val), FFlagLuaAppAdClickoutDeeplink (val), openAdClickoutUrl (val)
    -- upvalues: ImpressionsTagUtility (val), useValidTileBadges (val), u194 (val), u195 (val), ButtonSize (val)
    -- upvalues: FFlagLuaAppSponsoredTileFootnoteText (val), VideoDisplay (val), u201 (val), u203 (val), u199 (val)
    -- upvalues: GameTileThumbnailBadges (val), FFlagLuaAppSponsoredTileBadgeContentPadding (val), Image (val)
    -- upvalues: SpanTileOverflowMenu (val), normalizeFontFace (val), PlayButton (val), SponsoredFootnoteLabel (val)
    -- upvalues: FFlagLuaAppGameTileSelectionVideoPlayback (val), getPlaybackDetectionMethod (val)
    -- upvalues: VideoPlaybackDetector (val), VideoPlaybackDetectionMethod (val)
    -- upvalues: FIntLuaAppGameTileVideoDwellTimeInSec (val), FIntLuaAppGameTileVideoVisiblePercent (val)
    -- types: a1: table
    local Medium, TitleLarge, cellVerticalPadding, u119, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13
    local v14 = useTokens()
    local v15 = Responsive.useResponsive({Responsive.BreakpointConfig.sizes.Small})
        == Responsive.Keys.Small
    local u19 = React.useRef(nil)
    local u23 = React.useRef(nil)
    local hoverKey = a1.hoverKey
    local u41 = useIsHoveredTile(u19, hoverKey, Responsive.useLastInput() ~= Responsive.Input.Touch)
    local v16 = Responsive.usePreferredInput()
    local u50 = false

    if a1.adId ~= nil then
        u50 = a1.adId ~= ""
    end

    local u56 = a1.contentType == OmniRecommendationsContentType.AdLink

    if not u56 then
        v1 = false

        if a1.universeId ~= nil then
            v1 = a1.universeId ~= ""
        end

        assert(v1, "OneByTwoTile Game requires universeId")
    else
        v1 = false

        if a1.clickoutUrl ~= nil then
            v1 = a1.clickoutUrl ~= ""
        end

        assert(v1, "OneByTwoTile AdLink requires clickoutUrl")
    end

    local headline = a1.headline
    local subtitle = a1.subtitle
    local name = nil
    local gameAgeDisplayName = nil
    local v17 = GameHydrationReact.useGameInfo(a1.universeId or "")

    if v17 then
        name = v17.name
        gameAgeDisplayName = v17.gameAgeDisplayName
    end

    if a1.contentType == OmniRecommendationsContentType.Game then
        v2 = headline
        headline = if v2 == nil then
            if name == nil then nil else if name == "" then nil else name
        else
            if v2 ~= "" then v2 else if name == nil then nil else if name == "" then nil else name
        v2 = subtitle
        subtitle = if v2 == nil then
            if gameAgeDisplayName == nil then
                nil
            else
                if gameAgeDisplayName == "" then nil else gameAgeDisplayName
        else
            if v2 ~= "" then
                v2
            else
                if gameAgeDisplayName == nil then
                    nil
                else
                    if gameAgeDisplayName == "" then nil else gameAgeDisplayName
    end

    v2, u119 = React.useState(false)
    local u134 = useOverflowMenuOpen(hoverKey)
    local u136 = useTriggerFeedback()
    local u140 = React.useRef(false)
    local u165 = (if a1.cellVerticalPadding == nil then
        if a1.size == nil then
            nil
        else
            if not (1 < a1.size.Height.Scale) then
                nil
            else
                a1.size.Height.Offset / (a1.size.Height.Scale - 1)
    else
        a1.cellVerticalPadding)
        == nil
    local Large = cellVerticalPadding or v14.Gap.Large
    local v18 = {u165}

    React.useEffect(
        function() -- Line: 237; upvalues: u165 (val), DiscoveryEventErrorLogger (upval)
            if u165 then
                DiscoveryEventErrorLogger.reportError("SponsoredTiles", "OneByTwoTile: could not resolve cellVerticalPadding for a 1x2 tile")
            end
        end,
        v18
    )

    local useEffect_2 = React.useEffect
    v18 = {a1.alignmentType}

    useEffect_2(
        function()
            -- Line: 246
            -- upvalues: a1 (val), GameCollectionItemTypes (upval), DiscoveryEventErrorLogger (upval)
            if a1.alignmentType ~= GameCollectionItemTypes.AlignmentType.LeftPin
                and a1.alignmentType ~= GameCollectionItemTypes.AlignmentType.RightPin then
                DiscoveryEventErrorLogger.reportError(
                    "SponsoredTiles",
                    "OneByTwoTile: 1x2 tile is neither left- nor right-pinned",
                    {alignmentType = tostring(a1.alignmentType)}
                )
            end
        end,
        v18
    )

    if FFlagLuaAppEnableOneByTwoTileFunnelTelemetry then
        local useEffect_3 = React.useEffect
        v18 = {
            a1.oneByTwoTileFlowId,
            a1.recommendationsRequestId,
            a1.topicId,
            a1.contentType,
            a1.adId,
            a1.alignmentType,
            a1.isSdui,
        }

        useEffect_3(
            function()
                -- Line: 261
                -- upvalues: a1 (val), OneByTwoTileTelemetry (upval), GameCollectionItemTypes (upval)
                if a1.oneByTwoTileFlowId then
                    OneByTwoTileTelemetry.logOneByTwoTileRendered({
                        oneByTwoTileFlowId = a1.oneByTwoTileFlowId,
                        recommendationsRequestId = a1.recommendationsRequestId,
                        topicId = a1.topicId,
                        contentType = a1.contentType,
                        adId = a1.adId,
                        componentType = GameCollectionItemTypes.GameCollectionItemType.OneByTwoTile,
                        alignmentType = a1.alignmentType,
                        isSdui = a1.isSdui == true,
                    })
                end
            end,
            v18
        )
    end

    local viewportVideoAutoplayController = nil
    local v19 = nil
    local u347 = nil

    if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
        local u272
        viewportVideoAutoplayController = if not a1.videoPlaybackContext then
            nil
        else
            a1.videoPlaybackContext.viewportVideoAutoplayController
        local u232 = FFlagLuaAppOneByTwoHoverIdleAutoplay

        if u232 then
            u232 = false

            if viewportVideoAutoplayController ~= nil then
                u232 = viewportVideoAutoplayController:isUserIntentWithSelectiveAutoplay()
            end
        end

        local u267 = if not u50 then hoverKey else ("%*|%*"):format(hoverKey, a1.adId)
        v3, u272 = React.useState(nil)
        local u281 = true

        if v3 ~= u267 then
            u281 = false

            if viewportVideoAutoplayController ~= nil then
                u281 = viewportVideoAutoplayController:hasCompletedAdsPlayback(u267)
            end
        end

        v4 = {viewportVideoAutoplayController, u232, u281}
        v19 = React.useMemo(
            function()
                -- Line: 305
                -- upvalues: viewportVideoAutoplayController (ref), u232 (val), u281 (val)
                -- upvalues: VideoPlaybackCoordinator (upval), AdsViewportAutoplayCandidateTag (upval)
                if viewportVideoAutoplayController and not u232 and not u281 then
                    local v1 = viewportVideoAutoplayController:getAdsPlaybackCoordinator()

                    if v1 then
                        return v1
                    end

                    local v2 = VideoPlaybackCoordinator.new()
                    viewportVideoAutoplayController:attachAdsPlaybackCoordinator(v2, AdsViewportAutoplayCandidateTag)

                    return v2
                end

                return nil
            end,
            v4
        )

        useTagAsAdsViewportAutoplayCandidate(u19, if not v19 then nil else viewportVideoAutoplayController)

        local u327 = v19 ~= nil
        v5 = {u327, viewportVideoAutoplayController, u267}
        u347 = React.useCallback(
            function()
                -- Line: 335
                -- upvalues: u19 (val), u327 (val), viewportVideoAutoplayController (ref), u267 (val), u272 (val)
                local current = u19.current

                if u327 and viewportVideoAutoplayController and current then
                    viewportVideoAutoplayController:completeAdsPlayback(current, u267)
                    u272(u267)
                end
            end,
            v5
        )
    end

    local v20 = if not FFlagLuaAppOneByTwoHoverIdleAutoplay or not u50 then
        hoverKey
    else
        ("%*|%*"):format(hoverKey, a1.adId)
    local v21 = if not FFlagLuaAppOneByTwoHoverIdleAutoplay then
        nil
    else
        {isUserIntentModeAutoplayCandidate = true, videoKey = v20}

    useTagAsViewportAutoplayCandidate(u19, if not FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then a1.videoPlaybackContext else if not v19 then a1.videoPlaybackContext else nil, true, nil, 2, Large, a1.alignmentType, v21)

    local v22 = React.useRef(nil)
    v3 = nil

    if u50 then
        v3 = {
            mediaType = "video",
            encryptedAdTrackingData = a1.adId,
            tileType = GameCollectionItemTypes.GameCollectionItemType.OneByTwoTile,
            videoPlaybackStateRef = v22,
            videoSource = ("rbxassetid://%*"):format(a1.primaryVideoAssetId),
        }
    end

    useTagAsSponsoredAdViewabilityCandidate(u19, v3)

    local videoPlaybackCoordinator = if not FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
        if not a1.videoPlaybackContext then
            VideoPlaybackCoordinator.default
        else
            a1.videoPlaybackContext.videoPlaybackCoordinator
    else
        if not v19 then
            if not a1.videoPlaybackContext then
                VideoPlaybackCoordinator.default
            else
                a1.videoPlaybackContext.videoPlaybackCoordinator
        else
            v19

    if not FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
        viewportVideoAutoplayController = if not FFlagLuaAppOneByTwoHoverIdleAutoplay then
            nil
        else
            if not a1.videoPlaybackContext then
                nil
            else
                a1.videoPlaybackContext.viewportVideoAutoplayController
    end

    local v23 = FFlagLuaAppOneByTwoHoverIdleAutoplay

    if v23 then
        v23 = v9

        if v23 then
            v23 = false

            if viewportVideoAutoplayController ~= nil then
                v23 = viewportVideoAutoplayController:isUserIntentWithSelectiveAutoplay()
            end
        end
    end

    local useMemo_2 = React.useMemo
    v4 = {}
    local enableSponsoredFeedback = a1.enableSponsoredFeedback
    local enableReportAd = a1.enableReportAd
    local enableReportExperience = if not FFlagLuaAppEnableReportExperience then
        nil
    else
        a1.enableReportExperience
    v4[1] = u50
    v4[2] = u56
    v4[3] = enableSponsoredFeedback
    v4[4] = enableReportAd
    v4[5] = enableReportExperience
    v4[6] = a1.enableExplicitFeedback
    local u591 = useMemo_2(
        function()
            -- Line: 402
            -- upvalues: getAvailableGameTileOverflowMenuItems (upval), u50 (val), a1 (val)
            -- upvalues: FFlagLuaAppEnableReportExperience (upval), u56 (val)
            return getAvailableGameTileOverflowMenuItems({
                isSponsored = u50,
                enableSponsoredFeedback = a1.enableSponsoredFeedback,
                enableReportAd = a1.enableReportAd,
                enableReportExperience = if not FFlagLuaAppEnableReportExperience then
                    nil
                else
                    if not u56 then a1.enableReportExperience else nil,
                enableExplicitFeedback = if not u56 then a1.enableExplicitFeedback else nil,
            })
        end,
        v4
    )
    local v24 = React.useCallback(
        function() -- Line: 423; upvalues: u140 (val)
            u140.current = false
        end,
        {}
    )
    local onSelectionGained = a1.onSelectionGained
    local v25 = {onSelectionGained}
    v5 = React.useCallback(
        function() -- Line: 428; upvalues: u119 (val), onSelectionGained (val)
            u119(true)

            if onSelectionGained then
                onSelectionGained()
            end
        end,
        v25
    )
    local onSelectionLost = a1.onSelectionLost
    local v26 = {onSelectionLost}
    v25 = React.useCallback(
        function() -- Line: 436; upvalues: u119 (val), onSelectionLost (val)
            u119(false)

            if onSelectionLost then
                onSelectionLost()
            end
        end,
        v26
    )
    local useCallback_5 = React.useCallback
    local v27 = {}
    local appPage = a1.appPage
    local topicId = a1.topicId
    local universeId = a1.universeId
    local onTouchLongPress = if not FFlagLuaAppSduiSponsoredOneByTwoTile then nil else a1.onTouchLongPress
    v27[1] = hoverKey
    v27[2] = appPage
    v27[3] = topicId
    v27[4] = universeId
    v27[5] = u136
    v27[6] = u134
    v27[7] = u591
    v27[8] = onTouchLongPress
    local v28 = useCallback_5(
        function()
            -- Line: 444
            -- upvalues: u140 (val), FFlagLuaAppSduiSponsoredOneByTwoTile (upval), a1 (val), u591 (val), u136 (val)
            -- upvalues: u134 (val), u197 (upval), getOverflowMenuSignalStore (upval), hoverKey (val)
            local current = u140.current
            u140.current = true

            if FFlagLuaAppSduiSponsoredOneByTwoTile and current == false and a1.onTouchLongPress then
                a1.onTouchLongPress()
                return
            end

            if current == false and next(u591) ~= nil then
                if u136 and not u134 then
                    local v1 = {
                        universeId = tostring(a1.universeId or ""),
                        sortId = a1.topicId,
                    }
                    u136(u197, "Press", a1.appPage or "Unknown", v1)
                end

                getOverflowMenuSignalStore().openMenu(hoverKey)
            end
        end,
        v27
    )
    local u747 = React.useRef(0)
    local u751, u752 = React.useState(nil)
    local u757, u758 = React.useState(VideoLoadingState.Idle)

    local function v29(a1) -- Line: 477; upvalues: VideoLoadingState (upval), u758 (val)
        if a1 ~= VideoLoadingState.Idle then
            u758(a1)
        end
    end

    local useCallback_6 = React.useCallback
    local v30 = {u752, a1.adId}
    local v31 = useCallback_6(
        function(a1_2, a2)
            -- Line: 483
            -- upvalues: u747 (val), OneByTwoTileTelemetry (upval), a1 (val), u752 (val)
            -- types: a1_2: number, a2: number
            u747.current = 0
            OneByTwoTileTelemetry.logOneByTwoTileVideoLoaded(a1_2, a2, a1.adId)
            u752({duration = a1_2, loadTime = a2})
        end,
        v30
    )
    local useCallback_7 = React.useCallback
    local v32 = {}
    local videoAnalytics = a1.videoAnalytics
    local index = a1.index
    v32[1] = videoAnalytics
    v32[2] = videoPlaybackCoordinator
    v32[3] = index
    v32[4] = if not FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then nil else u347
    local v33 = useCallback_7(
        function()
            -- Line: 498
            -- upvalues: u747 (val), a1 (val), videoPlaybackCoordinator (val)
            -- upvalues: FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (upval), u347 (ref)
            u747.current = 0

            if a1.videoAnalytics then
                a1.videoAnalytics.reportVideoLoop(a1.index, videoPlaybackCoordinator.currentPlaybackSessionId)
            end

            if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback and u347 then
                u347()
            end
        end,
        v32
    )
    v30 = nil

    if FFlagLuaAppOneByTwoHoverIdleAutoplay then
        local v34 = {viewportVideoAutoplayController, u19}
        v30 = React.useCallback(
            function()
                -- Line: 517
                -- upvalues: u19 (val), DiscoveryEventErrorLogger (upval), viewportVideoAutoplayController (ref)
                local current = u19.current

                if current == nil then
                    DiscoveryEventErrorLogger.reportError("SponsoredTiles", "OneByTwoTile: tile ref missing when reporting video completion")
                    return
                end

                if viewportVideoAutoplayController then
                    viewportVideoAutoplayController:onVideoCompleted(current)
                end
            end,
            v34
        )
    end

    v32 = React.useCallback(
        function(a1) -- Line: 533; upvalues: u747 (val); types: a1: number
            u747.current = a1
        end,
        {}
    )
    local u838, u839 = React.useState(false)
    local useEffect_4 = React.useEffect
    local v35 = {u838, u751, videoPlaybackCoordinator, a1.videoAnalytics, a1.index, u752}

    useEffect_4(
        function()
            -- Line: 539
            -- upvalues: u751 (val), u838 (val), videoPlaybackCoordinator (val), a1 (val), u752 (val)
            if u838 and u751 ~= nil then
                local currentPlaybackSessionId = videoPlaybackCoordinator.currentPlaybackSessionId

                if currentPlaybackSessionId == nil then
                    return
                end

                if a1.videoAnalytics then
                    a1.videoAnalytics.reportVideoLoad(a1.index, currentPlaybackSessionId, u751.duration, u751.loadTime)
                    u752(nil)
                end
            end
        end,
        v35
    )

    local u864 = false

    if a1.videoPlaybackContext ~= nil then
        u864 = a1.videoPlaybackContext.disablePlayback == true
    end

    local v36 = FFlagLuaAppSuppressVideoDetectorDuringScroll

    if v36 then
        v36 = FFlagLuaAppSuppressOneByTwoVideoDetectorDuringScroll

        if v36 then
            v36 = false

            if a1.videoPlaybackContext ~= nil then
                v36 = a1.videoPlaybackContext.disableDetectors == true
            end
        end
    end

    local v37 = {u864}
    React.useEffect(
        function() -- Line: 568; upvalues: u864 (val), u839 (val)
            if u864 then
                u839(false)
            end
        end,
        v37
    )

    local u887, u888 = React.useState(false)
    local u896 = useCanDevicePlayVideoPreview(TileVideoBlockingConfig, a1.universeId or "", a1.pageContext or "")
    local v38 = {u896}
    local v39 = React.useCallback(
        function() -- Line: 579; upvalues: u888 (val), u896 (val)
            u888(u896())
        end,
        v38
    )

    React.useEffect(
        v39,
        {v39}
    )

    local u911 = useRoactService(RoactNetworking)
    local u914 = useRoactService(AppSessionService)
    local u916 = useNavigation()
    local v40 = useLocalization({joinButtonText = "Common.VisitGame.Label.Play"})
    local ctaText = if FFlagLuaAppAllowNoCtaGameOneByTwoTiles then
        a1.ctaText
    else
        if not u56 then
            if a1.ctaText == "" then v40.joinButtonText else a1.ctaText
        else
            a1.ctaText
    local u942 = u56

    if u942 then
        u942 = false

        if a1.clickoutUrl ~= nil then
            u942 = false

            if a1.clickoutUrl ~= "" then
                u942 = ctaText ~= ""
            end
        end
    end

    local launchExperienceEventContext = a1.launchExperienceEventContext

    if not launchExperienceEventContext then
        launchExperienceEventContext = DiscoveryAnalytics.Constants.Context.ExperienceTile
    end

    local useCallback_11 = React.useCallback
    local v41 = {u911, a1.adId}
    local u960 = useCallback_11(
        function() -- Line: 598; upvalues: a1 (val), sponsoredGamesRecordClick (upval), u911 (val)
            if a1.adId then
                sponsoredGamesRecordClick(u911, a1.adId)
            end
        end,
        v41
    )
    local useCallback_12 = React.useCallback
    local v42 = {
        u914,
        a1.reportExperienceLaunched,
        a1.placeId,
        a1.universeId,
        a1.adId,
        a1.placeIdOverride,
        a1.launchDataOverride,
        a1.referralSource,
        launchExperienceEventContext,
        a1.index,
        u41,
    }
    local v43 = useCallback_12(
        function(a1_2)
            -- Line: 605
            -- upvalues: u914 (val), SetGamePlaySession (upval), SessionType (upval), u41 (val)
            -- upvalues: HoverTileCoordinator (upval), a1 (val), GameCollectionItemTypes (upval)
            -- upvalues: launchExperienceEventContext (val)
            -- types: a1_2: string?
            if u914 then
                SetGamePlaySession(u914, SessionType.StructuralIdentifier.GamePlayFromHoverTile, true)
            end

            if u41 then
                HoverTileCoordinator.default:reset()
            end

            if a1.reportExperienceLaunched then
                a1.reportExperienceLaunched(
                    {
                        placeId = a1.placeId,
                        universeId = a1.universeId,
                        adId = a1.adId,
                        tileType = GameCollectionItemTypes.GameCollectionItemType.OneByTwoTile,
                        placeIdOverride = a1.placeIdOverride,
                        launchDataOverride = a1.launchDataOverride,
                    },
                    a1.referralSource,
                    "OneByTwoTile",
                    launchExperienceEventContext,
                    a1.index,
                    a1_2
                )
            end
        end,
        v42
    )
    local useCallback_13 = React.useCallback
    local v44 = {
        u41,
        u916,
        videoPlaybackCoordinator,
        a1.universeId,
        a1.primaryVideoAssetId,
        a1.primaryImageAssetId,
        a1.attributionThumbnailAssetId,
        a1.videoPlaybackContext,
        headline,
        subtitle,
        a1.contentType,
        a1.payerName,
        a1.sponsoredUserCohort,
        a1.adId,
        a1.enableReportAd,
        a1.clickoutUrl,
    }
    local ctaText_2 = a1.ctaText
    local placeId = a1.placeId
    local placeIdOverride = a1.placeIdOverride
    local launchDataOverride = a1.launchDataOverride
    local referralSource = a1.referralSource
    local index_2 = a1.index
    local reportGameDetailOpened = a1.reportGameDetailOpened
    local reportExperienceLaunched = a1.reportExperienceLaunched
    local onOpenGameDetails = if not FFlagLuaAppSduiSponsoredOneByTwoTile then nil else a1.onOpenGameDetails
    local disableGameLaunchSponsoredClickRecording = if not FFlagLuaAppSduiSponsoredOneByTwoTile then
        nil
    else
        a1.disableGameLaunchSponsoredClickRecording
    v44[17] = ctaText_2
    v44[18] = placeId
    v44[19] = placeIdOverride
    v44[20] = launchDataOverride
    v44[21] = referralSource
    v44[22] = launchExperienceEventContext
    v44[23] = index_2
    v44[24] = reportGameDetailOpened
    v44[25] = reportExperienceLaunched
    v44[26] = onOpenGameDetails
    v44[27] = disableGameLaunchSponsoredClickRecording
    v44[28] = u887
    v44[29] = u757
    v41 = useCallback_13(
        function()
            -- Line: 648
            -- upvalues: u140 (val), u41 (val), HoverTileCoordinator (upval), u887 (val), u757 (val)
            -- upvalues: VideoLoadingState (upval), OneByTwoTileTelemetry (upval), u747 (val)
            -- upvalues: videoPlaybackCoordinator (val), VideoEndReason (upval), a1 (val), u916 (val), AppPage (upval)
            -- upvalues: headline (ref), subtitle (ref), GameCollectionItemTypes (upval)
            -- upvalues: launchExperienceEventContext (val), FFlagLuaAppSduiSponsoredOneByTwoTile (upval)
            if u140.current then
                u140.current = false
                return
            end

            if u41 then
                HoverTileCoordinator.default:reset()
            end

            if u887 and u757 == VideoLoadingState.Loaded then
                OneByTwoTileTelemetry.logOneByTwoTileActivated()

                local current = u747.current
                videoPlaybackCoordinator:reset(VideoEndReason.TileClicked, nil, a1.universeId, nil)

                u916.navigate(
                    AppPage.FeatureTileAdPlayer,
                    {
                        extraProps = {
                            videoAssetId = a1.primaryVideoAssetId,
                            imageAssetId = a1.primaryImageAssetId,
                            startPlaybackProgress = current,
                            attributionThumbnailAssetId = a1.attributionThumbnailAssetId,
                            videoPlaybackContext = a1.videoPlaybackContext,
                            title = headline,
                            subtitle = subtitle,
                            contentType = a1.contentType,
                            payerName = a1.payerName,
                            sponsoredUserCohort = a1.sponsoredUserCohort,
                            adId = a1.adId,
                            enableReportAd = a1.enableReportAd,
                            clickoutUrl = a1.clickoutUrl,
                            ctaText = a1.ctaText,
                            universeId = a1.universeId,
                            index = a1.index,
                            placeId = a1.placeId,
                            placeIdOverride = a1.placeIdOverride,
                            launchDataOverride = a1.launchDataOverride,
                            referralSource = a1.referralSource,
                            source = GameCollectionItemTypes.GameCollectionItemType.OneByTwoTile,
                            launchExperienceEventContext = launchExperienceEventContext,
                            reportGameDetailOpened = a1.reportGameDetailOpened,
                            reportExperienceLaunched = a1.reportExperienceLaunched,
                            onOpenGameDetails = if not FFlagLuaAppSduiSponsoredOneByTwoTile then nil else a1.onOpenGameDetails,
                            disableGameLaunchSponsoredClickRecording = if not FFlagLuaAppSduiSponsoredOneByTwoTile then
                                nil
                            else
                                a1.disableGameLaunchSponsoredClickRecording,
                        },
                    }
                )
            end
        end,
        v44
    )
    local useCallback_14 = React.useCallback
    local v45 = {}
    local disableGameLaunchSponsoredClickRecording_2 = if not FFlagLuaAppSduiSponsoredOneByTwoTile then
        nil
    else
        a1.disableGameLaunchSponsoredClickRecording
    v45[1] = u960
    v45[2] = disableGameLaunchSponsoredClickRecording_2
    v42 = useCallback_14(
        function()
            -- Line: 732
            -- upvalues: OneByTwoTileTelemetry (upval), FFlagLuaAppSduiSponsoredOneByTwoTile (upval), a1 (val)
            -- upvalues: u960 (val)
            OneByTwoTileTelemetry.logOneByTwoTileGameJoinInitiated()
            OneByTwoTileTelemetry.logOneByTwoTileCtaActivated(OneByTwoTileTelemetry.CtaType.GameJoin)

            if not FFlagLuaAppSduiSponsoredOneByTwoTile then
                u960()
                return
            end

            if a1.disableGameLaunchSponsoredClickRecording then
                return
            end

            u960()
        end,
        v45
    )
    local useCallback_15 = React.useCallback
    local v46 = {}
    local clickoutUrl = a1.clickoutUrl
    local adId_3 = if not FFlagLuaAppAdClickoutEvent then nil else a1.adId
    v46[1] = u942
    v46[2] = u916
    v46[3] = clickoutUrl
    v46[4] = u960
    v46[5] = adId_3
    v44 = useCallback_15(
        function()
            -- Line: 750
            -- upvalues: u942 (val), OneByTwoTileTelemetry (upval), u960 (val), FFlagLuaAppAdClickoutEvent (upval)
            -- upvalues: a1 (val), SponsoredTilesTelemetry (upval), GameCollectionItemTypes (upval)
            -- upvalues: FFlagLuaAppAdClickoutDeeplink (upval), openAdClickoutUrl (upval), u916 (val), AppPage (upval)
            if not u942 then
                return
            end

            OneByTwoTileTelemetry.logOneByTwoTileCtaActivated(OneByTwoTileTelemetry.CtaType.Clickout)
            u960()

            if FFlagLuaAppAdClickoutEvent then
                local adId = a1.adId

                if adId ~= nil and adId ~= "" then
                    SponsoredTilesTelemetry.Events.adClickout(adId, GameCollectionItemTypes.GameCollectionItemType.OneByTwoTile, a1.clickoutUrl)
                end
            end

            if FFlagLuaAppAdClickoutDeeplink then
                openAdClickoutUrl(u916, a1.clickoutUrl)
                return
            end

            u916.navigate(
                AppPage.GenericWebPage,
                {detail = a1.clickoutUrl, extraProps = {showDomainAsTitle = true}}
            )
        end,
        v46
    )
    local useEffect_7 = React.useEffect
    local v47 = {a1.impressionsTag, a1.index}

    useEffect_7(
        function() -- Line: 787; upvalues: ImpressionsTagUtility (upval), u23 (val), a1 (val)
            ImpressionsTagUtility.AddTag(u23, a1.impressionsTag, a1.index)
            return function() -- Line: 789; upvalues: ImpressionsTagUtility (upval), u23 (upval), a1 (upval)
                ImpressionsTagUtility.RemoveTag(u23, a1.impressionsTag, a1.index)
            end
        end,
        v47
    )

    v45 = useValidTileBadges(a1.universeId or "", a1.topicId, a1.badgeOverride)
    v46 = tonumber(a1.logoAspectRatio)
    local v48 = if (if not v46 then 1 else if not (v46 > 0) then 1 else v46) ~= 3 then u195 else u194

    if not v15 then
        Medium = v14.Padding.Large
        TitleLarge = v14.Typography.HeadingMedium
        v6 = v14.Typography.BodyMedium
        v7 = v14.Size.Size_800
        v8 = v14.Size.Size_500
        v10 = v14.Gap.XSmall
        v11 = ButtonSize.Medium
        v12 = v14.Size.Size_1000
        v13 = v14.Typography.TitleMedium
    else
        Medium = v14.Padding.Medium
        TitleLarge = v14.Typography.TitleLarge
        v6 = v14.Typography.BodySmall
        v7 = v14.Size.Size_600
        v8 = v14.Size.Size_500
        v10 = v14.Gap.XXSmall
        v11 = ButtonSize.Small
        v12 = v14.Size.Size_800
        v13 = v14.Typography.TitleSmall
    end

    local v49 = FFlagLuaAppSponsoredTileFootnoteText

    if v49 then
        v49 = false

        if a1.footnoteText ~= nil then
            v49 = a1.footnoteText ~= ""
        end
    end

    local v50 = React.createElement
    local v51 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = if not FFlagLuaAppSduiSponsoredOneByTwoTile then nil else a1.rootSize,
        LayoutOrder = a1.index,
        ZIndex = a1.zIndex,
        ref = u23,
    }
    local v52 = {}
    local v53 = React.createElement
    local v54 = {ref = u19}
    local v55 = a1.size or UDim2.fromScale(1, 1)
    v54.Size = v55
    v54.BackgroundColor3 = v14.Color.Surface.Surface_100.Color3
    v54.BorderSizePixel = 0
    v54.ClipsDescendants = true
    v54.Text = ""
    v54.AutoButtonColor = false
    v54.SelectionOrder = a1.SelectionOrder
    v54[React.Event.Activated] = v41
    v54[React.Event.TouchLongPress] = v28
    v54[React.Event.SelectionGained] = v5
    v54[React.Event.SelectionLost] = v25
    v54[React.Change.GuiState] = v24
    v55 = {
        UICorner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, v14.Radius.Medium)}
        ),
    }
    local v56 = React.createElement
    local v57 = {muted = true, ZIndex = 0, video = ("rbxassetid://%*"):format(a1.primaryVideoAssetId)}
    v57.thumbnail = ("rbxassetid://%*"):format(a1.primaryImageAssetId)
    v57.shouldStartPlayback = u838
    local v58 = u887 and u757 ~= VideoLoadingState.Failed
    v57.loadImmediately = v58
    v57.looped = if not FFlagLuaAppOneByTwoHoverIdleAutoplay then true else not v23 or u41
    v57.Size = UDim2.fromScale(1, 1)
    v57.ScaleType = Enum.ScaleType.Crop
    v57.cornerRadius = v14.Radius.Medium
    v57.onVideoLoaded = v31
    v57.onLoadingStateChanged = v29
    v57.onVideoEnded = if not FFlagLuaAppOneByTwoHoverIdleAutoplay then
        nil
    else
        if not v23 then nil else v30
    v57.onVideoLooped = v33
    v57.onVideoProgressChanged = v32
    v57.videoPlaybackStateRef = if not u50 then nil else v22
    v55.Video = v56(VideoDisplay, v57)
    v56 = React.createElement
    v57 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ZIndex = 1,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 0, 1, 0),
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = v14.Color.Extended.Black.Black_100.Color3,
    }
    v58 = {
        UICorner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, v14.Radius.Medium)}
        ),
        UIGradientBottom = React.createElement(
            "UIGradient",
            {
                Rotation = 90,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, u201),
                    NumberSequenceKeypoint.new(1 - u203, u201),
                    (NumberSequenceKeypoint.new(1, u199)),
                }),
            }
        ),
    }
    v55.GradientOverlayBottom = v56("Frame", v57, v58)
    v55.TileBadge = if not v45 then
        nil
    else
        React.createElement(
            "Frame",
            {BackgroundTransparency = 1, ZIndex = 2, Size = UDim2.fromScale(1, 1)},
            {
                Badge = React.createElement(
                    GameTileThumbnailBadges,
                    {
                        tileBadgesByPosition = v45,
                        padding = if not FFlagLuaAppSponsoredTileBadgeContentPadding then nil else Medium,
                    }
                ),
            }
        )
    v55.Logo = if not a1.logoImageAssetId then
        nil
    else
        React.createElement(
            Image,
            {
                tag = "anchor-top-right",
                ZIndex = 2,
                Image = ("rbxassetid://%*"):format(a1.logoImageAssetId),
                Position = UDim2.new(1, -v14.Padding.Medium, 0, v14.Padding.Medium),
                Size = UDim2.new(v48, 0, 1, 0),
                aspectRatio = v47,
            }
        )

    if not FFlagLuaAppSduiSponsoredOneByTwoTile or not a1.renderOverflowMenu then
        v56 = React.createElement
        v57 = {
            zIndex = 4,
            hoverKey = hoverKey,
            parentRef = u19,
            universeId = a1.universeId,
            placeId = a1.placeId,
            adId = a1.adId,
            payerName = a1.payerName,
            sponsoredUserCohort = a1.sponsoredUserCohort,
            appPage = a1.appPage,
            topicId = a1.topicId,
            isSponsored = u50,
            contentType = a1.contentType,
        }
        v58 = if not FFlagLuaAppSduiSponsoredOneByTwoTile then
            a1.setGameHidden
        else
            a1.setGameHidden
                or function() -- Line: 939
                end
        v57.setGameHidden = v58
        v57.isHovered = u41
        v57.isSelected = v2
        v57.availableMenuItems = u591
        v56 = v56(SpanTileOverflowMenu, v57)
    else
        v56 = a1.renderOverflowMenu({isHovered = u41, isSelected = v2, menuKey = hoverKey, parentRef = u19})
    end

    v55.OverflowMenu = v56
    v56 = React.createElement
    v57 = {BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 2}
    v57.Size = UDim2.new(1, -2 * Medium, 0, 0)
    v57.AutomaticSize = Enum.AutomaticSize.Y
    v57.Position = UDim2.new(0, Medium, 1, -Medium)
    v57.AnchorPoint = Vector2.new(0, 1)
    v58 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                Padding = UDim.new(0, if not v49 then Medium else v14.Gap.Medium),
            }
        ),
    }
    local v59 = React.createElement
    local v60 = {
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local v61 = {
        UIPadding = if not v49 then
            nil
        else
            React.createElement(
                "UIPadding",
                {PaddingBottom = UDim.new(0, Medium - v14.Gap.Medium)}
            ),
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                Padding = UDim.new(0, v10),
            }
        ),
        Headline = if not headline then
            nil
        else
            React.createElement(
                "TextLabel",
                {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    TextWrapped = true,
                    Size = UDim2.new(1, 0, 0, 2 * v7),
                    Text = headline,
                    FontFace = normalizeFontFace(TitleLarge.Font),
                    LineHeight = TitleLarge.LineHeight,
                    TextSize = TitleLarge.FontSize,
                    TextColor3 = v14.LightMode.ActionOverMedia.Foreground.Color3,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Bottom,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                }
            ),
        Subtitle = if not subtitle then
            nil
        else
            React.createElement(
                "TextLabel",
                {
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    TextWrapped = false,
                    Size = UDim2.new(1, 0, 0, v8),
                    Text = subtitle,
                    FontFace = normalizeFontFace(v6.Font),
                    LineHeight = v6.LineHeight,
                    TextSize = v6.FontSize,
                    TextColor3 = v14.LightMode.ActionOverMedia.Foreground.Color3,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                }
            ),
    }
    v58.TextStack = v59("Frame", v60, v61)

    if not u56 then
        if not FFlagLuaAppAllowNoCtaGameOneByTwoTiles then
            if not a1.universeId then
                v59 = nil
            else
                v59 = React.createElement
                v60 = {
                    LayoutOrder = 2,
                    launchSource = "OneByTwoTile",
                    hidePlayableIcon = true,
                    preferSecondaryPlayButton = true,
                    universeId = a1.universeId,
                }
                v61 = if not a1.placeIdOverride then a1.placeId else a1.placeIdOverride
                v60.placeId = v61
                v60.referralSource = a1.referralSource
                v60.eventContext = launchExperienceEventContext
                v60.playableText = ctaText
                v60.buttonSize = v11
                v60.onActivated = v42
                v60.reportExperienceLaunched = v43
                v60.experienceJoinData = {
                    launchData = a1.launchDataOverride,
                    tileType = GameCollectionItemTypes.GameCollectionItemType.OneByTwoTile,
                    nativeAdData = a1.adId,
                }
                v59 = v59(PlayButton, v60)
            end
        elseif ctaText == "" or not a1.universeId then
            v59 = nil
        else
            v59 = React.createElement
            v60 = {
                LayoutOrder = 2,
                launchSource = "OneByTwoTile",
                hidePlayableIcon = true,
                preferSecondaryPlayButton = true,
                universeId = a1.universeId,
            }
            v61 = if not a1.placeIdOverride then a1.placeId else a1.placeIdOverride
            v60.placeId = v61
            v60.referralSource = a1.referralSource
            v60.eventContext = launchExperienceEventContext
            v60.playableText = ctaText
            v60.buttonSize = v11
            v60.onActivated = v42
            v60.reportExperienceLaunched = v43
            v60.experienceJoinData = {
                launchData = a1.launchDataOverride,
                tileType = GameCollectionItemTypes.GameCollectionItemType.OneByTwoTile,
                nativeAdData = a1.adId,
            }
            v59 = v59(PlayButton, v60)
        end
    else
        v59 = if not u942 then
            nil
        else
            React.createElement(
                "TextButton",
                {
                    LayoutOrder = 2,
                    Size = UDim2.fromOffset(0, v12),
                    AutomaticSize = Enum.AutomaticSize.X,
                    BackgroundColor3 = v14.Color.Extended.White.White_20.Color3,
                    BackgroundTransparency = v14.Color.Extended.White.White_20.Transparency,
                    BorderSizePixel = 0,
                    Text = ctaText,
                    TextColor3 = v14.LightMode.ActionOverMedia.Foreground.Color3,
                    FontFace = normalizeFontFace(v13.Font),
                    TextSize = v13.FontSize,
                    [React.Event.Activated] = v44,
                },
                {
                    UICorner = React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(0, v14.Radius.Medium)}
                    ),
                    UIPadding = React.createElement(
                        "UIPadding",
                        {
                            PaddingLeft = UDim.new(0, v14.Padding.Large),
                            PaddingRight = UDim.new(0, v14.Padding.Large),
                        }
                    ),
                }
            )
    end

    v58.CtaButton = v59
    v58.FootnoteLabel = if not v49 then
        nil
    else
        React.createElement(
            SponsoredFootnoteLabel,
            {
                layoutOrder = 3,
                text = a1.footnoteText,
                textXAlignment = Enum.TextXAlignment.Left,
                textColor = v14.DarkMode.Content.Default.Color3,
            }
        )
    v55.BottomStack = v56("Frame", v57, v58)
    v52.Container = v53("TextButton", v54, v55)
    v50 = v50("Frame", v51, v52)
    local v62 = nil

    if FFlagLuaAppOneByTwoHoverIdleAutoplay or FFlagLuaAppGameTileSelectionVideoPlayback then
        v62 = getPlaybackDetectionMethod(v16, v9)
    end

    v51 = React.createElement
    v52 = React.Fragment
    local v63 = {Tile = v50}

    if u864 then
        v54 = nil
    elseif not FFlagLuaAppSuppressVideoDetectorDuringScroll then
        v54 = React.createElement
        v56 = {
            videoKey = if not FFlagLuaAppOneByTwoHoverIdleAutoplay then hoverKey else v20,
            itemIndex = a1.index,
            itemFrameRef = u19,
        }
        v56.playbackDetectionMethod = if FFlagLuaAppGameTileSelectionVideoPlayback then
            v62
        else
            if not FFlagLuaAppOneByTwoHoverIdleAutoplay then nil else v62
        v56.isHoverSupported = if not FFlagLuaAppGameTileSelectionVideoPlayback then v9 else nil
        v56.autoplay = if not FFlagLuaAppGameTileSelectionVideoPlayback then true else nil
        v56.isHovered = u41
        v56.hasVideoPlaybackUserIntent = if not FFlagLuaAppOneByTwoHoverIdleAutoplay then
            nil
        else
            if v62 ~= VideoPlaybackDetectionMethod.Hover then nil else u41
        v56.onPlaybackChange = u839
        v56.videoAnalytics = a1.videoAnalytics
        v56.videoDwellTimeInSec = FIntLuaAppGameTileVideoDwellTimeInSec
        v56.videoVisiblePercent = FIntLuaAppGameTileVideoVisiblePercent
        v56.videoPlaybackCoordinator = videoPlaybackCoordinator
        v56.viewportVideoAutoplayController = if not FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
            if not a1.videoPlaybackContext then
                nil
            else
                a1.videoPlaybackContext.viewportVideoAutoplayController
        else
            viewportVideoAutoplayController
        v56.isVideoEligible = u887
        v56.onPlaybackCandidate = v39
        v54 = v54(VideoPlaybackDetector, v56)
    elseif v36 then
        v54 = nil
    else
        v54 = React.createElement
        v56 = {
            videoKey = if not FFlagLuaAppOneByTwoHoverIdleAutoplay then hoverKey else v20,
            itemIndex = a1.index,
            itemFrameRef = u19,
        }
        v56.playbackDetectionMethod = if FFlagLuaAppGameTileSelectionVideoPlayback then
            v62
        else
            if not FFlagLuaAppOneByTwoHoverIdleAutoplay then nil else v62
        v56.isHoverSupported = if not FFlagLuaAppGameTileSelectionVideoPlayback then v9 else nil
        v56.autoplay = if not FFlagLuaAppGameTileSelectionVideoPlayback then true else nil
        v56.isHovered = u41
        v56.hasVideoPlaybackUserIntent = if not FFlagLuaAppOneByTwoHoverIdleAutoplay then
            nil
        else
            if v62 ~= VideoPlaybackDetectionMethod.Hover then nil else u41
        v56.onPlaybackChange = u839
        v56.videoAnalytics = a1.videoAnalytics
        v56.videoDwellTimeInSec = FIntLuaAppGameTileVideoDwellTimeInSec
        v56.videoVisiblePercent = FIntLuaAppGameTileVideoVisiblePercent
        v56.videoPlaybackCoordinator = videoPlaybackCoordinator
        v56.viewportVideoAutoplayController = if not FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
            if not a1.videoPlaybackContext then
                nil
            else
                a1.videoPlaybackContext.viewportVideoAutoplayController
        else
            viewportVideoAutoplayController
        v56.isVideoEligible = u887
        v56.onPlaybackCandidate = v39
        v54 = v54(VideoPlaybackDetector, v56)
    end

    v63.VideoPlaybackDetector = v54
    v51 = v51(v52, nil, v63)

    return v51
end)