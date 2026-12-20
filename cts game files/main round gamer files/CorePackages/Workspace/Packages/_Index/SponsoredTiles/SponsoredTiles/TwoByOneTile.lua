-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SponsoredTiles.SponsoredTiles.TwoByOneTile
-- Decompile time: 54.07 ms

local SponsoredTiles = script:FindFirstAncestor("SponsoredTiles")
local Parent = SponsoredTiles.Parent
local GameTile = require(Parent.GameTile)
local formatExperienceThumbnail = GameTile.formatExperienceThumbnail
local useIsHoveredTile = GameTile.useIsHoveredTile
local useNavigateToGameDetails = GameTile.useNavigateToGameDetails
local GameTileThumbnailBadges = GameTile.GameTileThumbnailBadges
local getAvailableGameTileOverflowMenuItems = GameTile.getAvailableGameTileOverflowMenuItems
local SpanTileOverflowMenu = require(SponsoredTiles.SpanTileOverflowMenu.SpanTileOverflowMenu)
local TwoByOneTileTelemetry = require(Parent.SponsoredTilesTelemetry).TwoByOneTileTelemetry

require(SponsoredTiles.types)

local SponsoredFootnoteLabel = require(SponsoredTiles.SponsoredFootnoteLabel)
local HiddenTileContent = GameTile.HiddenTileContent
local HoverTileCoordinator = GameTile.HoverTileCoordinator
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local ButtonSize = Foundation.Enums.ButtonSize
local useTokens = Foundation.Hooks.useTokens
local Image = Foundation.Image
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local Responsive = require(Parent.Responsive)
local AppBlox = require(Parent.AppBlox)
local getOverflowMenuSignalStore = AppBlox.getOverflowMenuSignalStore
local useOverflowMenuOpen = AppBlox.useOverflowMenuOpen
local useTriggerFeedback = require(Parent.InteractionFeedback).useTriggerFeedback
local ImpressionsTagUtility = require(Parent.Impressions).ImpressionsTagUtility
local GetTextSize = require(Parent.Style).GetTextSize
local PlayButton = require(Parent.GamePlayButton).PlayButton
local useOnPlayButtonCallback = require(Parent.GamePlayButton).useOnPlayButtonCallback
local usePlayButtonState = require(Parent.GamePlayButton).usePlayButtonState
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactServiceTags = require(Parent.RoactServiceTags)
local RoactNetworking = RoactServiceTags.RoactNetworking
local AppSessionService = RoactServiceTags.AppSessionService
local RobloxAppSessionization = require(Parent.RobloxAppSessionization)
local SetGamePlaySession = RobloxAppSessionization.SetGamePlaySession
local SessionType = RobloxAppSessionization.SessionType
local SharedFlags = require(Parent.SharedFlags)
local sponsoredGamesRecordClick = require(Parent.DiscoveryAnalytics).Requests.sponsoredGamesRecordClick
local DiscoveryTypes = require(Parent.DiscoveryTypes)
local GameCollectionItemTypes = DiscoveryTypes.GameCollectionItemTypes
local useValidTileBadges = GameTile.useValidTileBadges
local useTagAsViewportAutoplayCandidate = require(Parent.VideoUtils).useTagAsViewportAutoplayCandidate
local useTagAsSponsoredAdViewabilityCandidate = require(Parent.SponsoredAdViewability).useTagAsSponsoredAdViewabilityCandidate
local OmniRecommendationsContentType = DiscoveryTypes.OmniRecommendationsContentType
local SponsoredTilesTelemetry = require(Parent.SponsoredTilesTelemetry)
local openAdClickoutUrl = require(SponsoredTiles.openAdClickoutUrl)
local useNavigation = require(Parent.Navigation).useNavigation
local AppPage = require(Parent.RobloxAppEnums).AppPage
local FFlagLuaAppSponsoredTileBadgeContentPadding = require(SponsoredTiles.Flags.FFlagLuaAppSponsoredTileBadgeContentPadding)
local FFlagLuaAppAdClickoutEvent = require(SponsoredTiles.Flags.FFlagLuaAppAdClickoutEvent)
local u143 = game:DefineFastInt("LuaAppTwoByOneTileSmallScreenBreakpoint", 600)
local v1 = game:DefineFastInt("LuaAppTwoByOneTileLogoHeightPercentLandscape", 20)
local v2 = game:DefineFastInt("LuaAppTwoByOneTileLogoHeightPercentSquare", 36)
local v3 = game:DefineFastInt("LuaAppTwoByOneTileGradientStartOpacityPercent", 30)
local v4 = game:DefineFastInt("LuaAppTwoByOneTileGradientEndOpacityPercent", 100)
local v5 = game:DefineFastInt("LuaAppTwoByOneTileGradientWidthPercent", 50)
local FFlagLuaAppHomePageFirstImageLoadObserver = SharedFlags.FFlagLuaAppHomePageFirstImageLoadObserver
local FFlagLuaAppFeatureTileHapticsFix = SharedFlags.FFlagLuaAppFeatureTileHapticsFix
local FFlagLuaAppTileVideoCandidateOnly = SharedFlags.FFlagLuaAppTileVideoCandidateOnly
local FFlagLuaAppHomeThumbnailPrefetch = SharedFlags.FFlagLuaAppHomeThumbnailPrefetch
local FFlagLuaAppSduiSponsoredTwoByOneTile = SharedFlags.FFlagLuaAppSduiSponsoredTwoByOneTile
local FFlagLuaAppEnableReportExperience = SharedFlags.FFlagLuaAppEnableReportExperience
local FFlagLuaAppSponsoredTileFootnoteText = SharedFlags.FFlagLuaAppSponsoredTileFootnoteText
local FFlagLuaAppEnableFlexibleFeatureTileVariants = SharedFlags.FFlagLuaAppEnableFlexibleFeatureTileVariants
local FFlagLuaAppAdClickoutDeeplink = SharedFlags.FFlagLuaAppAdClickoutDeeplink
local resolveGameTileThumbnailUri = if not FFlagLuaAppHomeThumbnailPrefetch then
    nil
else
    GameTile.resolveGameTileThumbnailUri
local u187 = if not FFlagLuaAppFeatureTileHapticsFix then "TwoByOneTileLongPress" else "TileLongPress"
local u192 = Color3.new(1, 1, 1)
local u197 = Color3.new(0, 0, 0)
local u200 = v1 / 100
local u203 = v2 / 100
local u206 = v3 / 100
local u209 = v4 / 100
local u212 = v5 / 100
local u215 = {
    Default = {onCtaActivation = "JoinGame", onTileActivation = "OpenEdp"},
    Variant1 = {onTileActivation = "JoinGame"},
    Variant2 = {ctaStyle = "StandardLight", onCtaActivation = "OpenEdp", onTileActivation = "JoinGame"},
    Variant3 = {ctaStyle = "OverMedia", onCtaActivation = "OpenEdp", onTileActivation = "JoinGame"},
}

return function(a1)
    -- Line: 195
    -- upvalues: useNavigateToGameDetails (val), useRoactService (val), RoactNetworking (val), AppSessionService (val)
    -- upvalues: useLocalization (val), FFlagLuaAppEnableFlexibleFeatureTileVariants (val)
    -- upvalues: OmniRecommendationsContentType (val), useNavigation (val), u215 (val), useTokens (val)
    -- upvalues: Responsive (val), u143 (val), ButtonSize (val), React (val), GetTextSize (val), u200 (val), u203 (val)
    -- upvalues: useValidTileBadges (val), useTriggerFeedback (val), useOverflowMenuOpen (val), useIsHoveredTile (val)
    -- upvalues: FFlagLuaAppSduiSponsoredTwoByOneTile (val), sponsoredGamesRecordClick (val)
    -- upvalues: GameCollectionItemTypes (val), TwoByOneTileTelemetry (val), getAvailableGameTileOverflowMenuItems (val)
    -- upvalues: FFlagLuaAppEnableReportExperience (val), u187 (val), getOverflowMenuSignalStore (val)
    -- upvalues: SetGamePlaySession (val), SessionType (val), HoverTileCoordinator (val), usePlayButtonState (val)
    -- upvalues: useOnPlayButtonCallback (val), FFlagLuaAppAdClickoutEvent (val), SponsoredTilesTelemetry (val)
    -- upvalues: FFlagLuaAppAdClickoutDeeplink (val), openAdClickoutUrl (val), AppPage (val)
    -- upvalues: FFlagLuaAppHomeThumbnailPrefetch (val), resolveGameTileThumbnailUri (val)
    -- upvalues: formatExperienceThumbnail (val), ImpressionsTagUtility (val), useTagAsViewportAutoplayCandidate (val)
    -- upvalues: FFlagLuaAppTileVideoCandidateOnly (val), useTagAsSponsoredAdViewabilityCandidate (val)
    -- upvalues: HiddenTileContent (val), normalizeFontFace (val), FFlagLuaAppHomePageFirstImageLoadObserver (val)
    -- upvalues: u212 (val), u192 (val), u206 (val), u209 (val), u197 (val), GameTileThumbnailBadges (val)
    -- upvalues: FFlagLuaAppSponsoredTileBadgeContentPadding (val), Image (val), PlayButton (val)
    -- upvalues: FFlagLuaAppSponsoredTileFootnoteText (val), SponsoredFootnoteLabel (val), SpanTileOverflowMenu (val)
    -- types: a1: table
    local BodySmall, CaptionSmall, Medium, Medium_2, Size_800, Small, TitleLarge, TitleSmall, XXSmall, u603, v1, v2,
        v3, v4, v5
    local u2 = useNavigateToGameDetails()
    local u5 = useRoactService(RoactNetworking)
    local u8 = useRoactService(AppSessionService)
    local v6 = useLocalization({sponsoredText = "Feature.GamePage.Label.Sponsored", joinButtonText = "Common.VisitGame.Label.Play"})
    local u17 = if not FFlagLuaAppEnableFlexibleFeatureTileVariants then
        nil
    else
        a1.contentType == OmniRecommendationsContentType.AdLink
    local clickoutUrl = if not FFlagLuaAppEnableFlexibleFeatureTileVariants then
        nil
    else
        if not u17 then
            nil
        else
            if a1.clickoutUrl == "" then
                nil
            else
                if a1.ctaText == nil then
                    nil
                else
                    if a1.ctaText == "" then nil else a1.clickoutUrl
    local u32 = if not FFlagLuaAppEnableFlexibleFeatureTileVariants then nil else useNavigation()
    local ctaText = if not a1.ctaText then v6.joinButtonText else a1.ctaText
    local Default = u215[a1.tileVariant]

    if not Default then
        Default = u215.Default
    end

    if not FFlagLuaAppEnableFlexibleFeatureTileVariants then
        v1 = Default.onCtaActivation == "OpenEdp"
    else
        v1 = false

        if a1.ctaText ~= nil then
            v1 = false

            if a1.ctaText ~= "" then
                v1 = not u17 or clickoutUrl ~= nil
            end
        end
    end

    local v7 = useTokens()
    local v8 = UDim.new(0, v7.Radius.Medium)

    if not (Responsive.useResponsive({{Key = "Smaller", maxWidth = u143}}) == "Smaller") then
        Medium = v7.Padding.Large
        Medium_2 = v7.Padding.Large
        TitleLarge = v7.Typography.HeadingMedium
        BodySmall = v7.Typography.BodyMedium
        CaptionSmall = v7.Typography.CaptionMedium
        XXSmall = v7.Gap.XSmall
        Small = ButtonSize.Medium
        Size_800 = v7.Size.Size_1000
        TitleSmall = v7.Typography.TitleMedium
    else
        Medium = v7.Padding.Medium
        Medium_2 = v7.Padding.Medium
        TitleLarge = v7.Typography.TitleLarge
        BodySmall = v7.Typography.BodySmall
        CaptionSmall = v7.Typography.CaptionSmall
        XXSmall = v7.Gap.XXSmall
        Small = ButtonSize.Small
        Size_800 = v7.Size.Size_800
        TitleSmall = v7.Typography.TitleSmall
    end

    local u137 = v7.Padding.Large * 4
    local v9 = {ctaText, TitleSmall, u137}
    local v10 = React.useMemo(
        function() -- Line: 262; upvalues: GetTextSize (upval), ctaText (val), TitleSmall (ref), u137 (val)
            return UDim.new(0, (GetTextSize(ctaText, TitleSmall.FontSize, TitleSmall.Font, Vector2.new((1 / 0), (1 / 0)))).X + u137)
        end,
        v9
    )
    local Color3_2 = if FFlagLuaAppEnableFlexibleFeatureTileVariants then
        v7.Color.Extended.White.White_20.Color3
    else
        if Default.ctaStyle ~= "StandardLight" then
            v7.LightMode.ActionOverMedia.Background.Color3
        else
            v7.Color.Extended.White.White_20.Color3
    local Transparency = if FFlagLuaAppEnableFlexibleFeatureTileVariants then
        v7.Color.Extended.White.White_20.Transparency
    else
        if Default.ctaStyle ~= "StandardLight" then
            v7.LightMode.ActionOverMedia.Background.Transparency
        else
            v7.Color.Extended.White.White_20.Transparency
    local v11 = tonumber(a1.logoAspectRatio)
    local v12 = if (if not v11 then 1 else if not (v11 > 0) then 1 else v11) ~= 3 then u203 else u200
    local universeId = if not FFlagLuaAppEnableFlexibleFeatureTileVariants then
        a1.universeId
    else
        a1.universeId ~= "0" and a1.universeId or ""
    local placeId = a1.placeId
    local v13 = useValidTileBadges(universeId, a1.topicId, a1.badgeOverride)
    local hoverKey = a1.hoverKey
    local v14, u223 = React.useState(false)
    local v15 = React.useRef(nil)
    local u229 = useTriggerFeedback()
    local u232 = useOverflowMenuOpen(hoverKey)
    local u237 = useIsHoveredTile(v15, hoverKey, true)
    local u241 = React.useRef(false)
    local useCallback = React.useCallback
    local v16 = {}
    local isSponsored_2 = a1.isSponsored
    local adId = a1.adId
    local disableSponsoredClickRecording = if not FFlagLuaAppSduiSponsoredTwoByOneTile then
        nil
    else
        a1.disableSponsoredClickRecording
    v16[1] = u5
    v16[2] = isSponsored_2
    v16[3] = adId
    v16[4] = disableSponsoredClickRecording
    local u278 = useCallback(
        function()
            -- Line: 312
            -- upvalues: a1 (val), FFlagLuaAppSduiSponsoredTwoByOneTile (upval), sponsoredGamesRecordClick (upval)
            -- upvalues: u5 (val)
            if a1.isSponsored
                and a1.adId
                and (if not FFlagLuaAppSduiSponsoredTwoByOneTile then
                    true
                else
                    not a1.disableSponsoredClickRecording) then
                sponsoredGamesRecordClick(u5, a1.adId)
            end
        end,
        v16
    )
    local v17 = React.useCallback(
        function() -- Line: 329; upvalues: u241 (val)
            u241.current = false
        end,
        {}
    )
    local useCallback_3 = React.useCallback
    local v18 = {}
    local index = a1.index
    local placeIdOverride = a1.placeIdOverride
    local launchDataOverride = a1.launchDataOverride
    local reportGameDetailOpened = a1.reportGameDetailOpened
    local adId_2 = a1.adId
    local onOpenGameDetails = if not FFlagLuaAppSduiSponsoredTwoByOneTile then nil else a1.onOpenGameDetails
    v18[1] = u2
    v18[2] = universeId
    v18[3] = index
    v18[4] = placeIdOverride
    v18[5] = launchDataOverride
    v18[6] = reportGameDetailOpened
    v18[7] = adId_2
    v18[8] = onOpenGameDetails
    local u332 = useCallback_3(
        function()
            -- Line: 334
            -- upvalues: FFlagLuaAppSduiSponsoredTwoByOneTile (upval), a1 (val), GameCollectionItemTypes (upval)
            -- upvalues: u2 (val), universeId (val), TwoByOneTileTelemetry (upval)
            if not FFlagLuaAppSduiSponsoredTwoByOneTile or not a1.onOpenGameDetails then
                u2(
                    universeId,
                    {
                        index = a1.index,
                        placeIdOverride = a1.placeIdOverride,
                        experienceJoinData = {
                            launchData = if not a1.launchDataOverride then nil else a1.launchDataOverride,
                            tileType = GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile,
                            nativeAdData = a1.adId,
                        },
                    }
                )

                if not FFlagLuaAppSduiSponsoredTwoByOneTile then
                    TwoByOneTileTelemetry.logTwoByOneTileViewGameDetailsActivated()
                end

                if a1.reportGameDetailOpened then
                    a1.reportGameDetailOpened(a1.index, universeId)
                end
            else
                a1.onOpenGameDetails()
            end

            if FFlagLuaAppSduiSponsoredTwoByOneTile then
                TwoByOneTileTelemetry.logTwoByOneTileViewGameDetailsActivated()
            end
        end,
        v18
    )
    local useCallback_4 = React.useCallback
    local v19 = {a1.onSelectionGained}
    local v20 = useCallback_4(
        function() -- Line: 376; upvalues: u223 (val), a1 (val)
            u223(true)

            if a1.onSelectionGained then
                a1.onSelectionGained()
            end
        end,
        v19
    )
    local useCallback_5 = React.useCallback
    local v21 = {a1.onSelectionLost}
    v18 = useCallback_5(
        function() -- Line: 388; upvalues: u223 (val), a1 (val)
            u223(false)

            if a1.onSelectionLost then
                a1.onSelectionLost()
            end
        end,
        v21
    )
    local isSponsored = a1.isSponsored
    local useMemo_2 = React.useMemo
    local v22 = {}
    local enableSponsoredFeedback = a1.enableSponsoredFeedback
    local enableReportAd = a1.enableReportAd
    local enableReportExperience = if not FFlagLuaAppEnableReportExperience then
        nil
    else
        a1.enableReportExperience
    local enableExplicitFeedback = a1.enableExplicitFeedback
    v22[1] = isSponsored
    v22[2] = enableSponsoredFeedback
    v22[3] = enableReportAd
    v22[4] = enableReportExperience
    v22[5] = enableExplicitFeedback
    v22[6] = if not FFlagLuaAppEnableFlexibleFeatureTileVariants then nil else u17
    local u395 = useMemo_2(
        function()
            -- Line: 401
            -- upvalues: getAvailableGameTileOverflowMenuItems (upval), isSponsored (val), a1 (val)
            -- upvalues: FFlagLuaAppEnableReportExperience (upval), FFlagLuaAppEnableFlexibleFeatureTileVariants (upval)
            -- upvalues: u17 (val)
            local v1 = getAvailableGameTileOverflowMenuItems
            local v2 = {
                isSponsored = isSponsored,
                enableSponsoredFeedback = a1.enableSponsoredFeedback,
                enableReportAd = a1.enableReportAd,
            }
            v2.enableReportExperience = if not FFlagLuaAppEnableReportExperience then
                nil
            else
                if not FFlagLuaAppEnableFlexibleFeatureTileVariants then
                    a1.enableReportExperience
                else
                    if not u17 then a1.enableReportExperience else nil
            v2.enableExplicitFeedback = if not FFlagLuaAppEnableFlexibleFeatureTileVariants then
                a1.enableExplicitFeedback
            else
                if not u17 then a1.enableExplicitFeedback else nil

            return v1(v2)
        end,
        v22
    )
    local useCallback_6 = React.useCallback
    local v23 = {}
    local appPage = a1.appPage
    local topicId = a1.topicId
    local onTouchLongPress = if not FFlagLuaAppSduiSponsoredTwoByOneTile then nil else a1.onTouchLongPress
    v23[1] = hoverKey
    v23[2] = appPage
    v23[3] = topicId
    v23[4] = u229
    v23[5] = u395
    v23[6] = u232
    v23[7] = universeId
    v23[8] = onTouchLongPress
    local v24 = useCallback_6(
        function()
            -- Line: 427
            -- upvalues: u241 (val), FFlagLuaAppSduiSponsoredTwoByOneTile (upval), a1 (val), u395 (val), u229 (val)
            -- upvalues: u232 (val), universeId (val), u187 (upval), getOverflowMenuSignalStore (upval), hoverKey (val)
            local current = u241.current
            u241.current = true

            if FFlagLuaAppSduiSponsoredTwoByOneTile and current == false and a1.onTouchLongPress then
                a1.onTouchLongPress()
                return
            end

            if current == false and next(u395) ~= nil then
                if u229 and not u232 then
                    local v1 = {universeId = universeId, sortId = a1.topicId}
                    u229(u187, "Press", a1.appPage or "Unknown", v1)
                end

                getOverflowMenuSignalStore().openMenu(hoverKey)
            end
        end,
        v23
    )
    local useCallback_7 = React.useCallback
    local v25 = {
        u8,
        a1.reportExperienceLaunched,
        placeId,
        universeId,
        a1.appPage,
        a1.index,
        a1.adId,
        a1.placeIdOverride,
        a1.launchDataOverride,
        u237,
    }
    local u491 = useCallback_7(
        function(a1_2)
            -- Line: 457
            -- upvalues: u8 (val), SetGamePlaySession (upval), SessionType (upval), u237 (val)
            -- upvalues: HoverTileCoordinator (upval), a1 (val), placeId (val), universeId (val)
            -- upvalues: GameCollectionItemTypes (upval)
            -- types: a1_2: string?
            if u8 then
                SetGamePlaySession(u8, SessionType.StructuralIdentifier.GamePlayFromHoverTile, true)
            end

            if u237 then
                HoverTileCoordinator.default:reset()
            end

            if a1.reportExperienceLaunched then
                a1.reportExperienceLaunched(
                    {
                        placeId = placeId,
                        universeId = universeId,
                        adId = a1.adId,
                        tileType = GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile,
                        placeIdOverride = a1.placeIdOverride,
                        launchDataOverride = a1.launchDataOverride,
                    },
                    a1.appPage,
                    GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile,
                    GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile,
                    a1.index,
                    a1_2
                )
            end
        end,
        v25
    )
    local u500 = usePlayButtonState(u5, universeId)
    local appPage_2 = a1.appPage
    local v26 = {
        launchData = a1.launchDataOverride,
        tileType = GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile,
        nativeAdData = a1.adId,
    }
    local u524 = useOnPlayButtonCallback(universeId, appPage_2, "TwoByOneTile", nil, "TwoByOneTile", v26, if not a1.placeIdOverride then a1.placeId else a1.placeIdOverride)
    local v27 = {u278}
    local v28 = React.useCallback(
        function() -- Line: 516; upvalues: TwoByOneTileTelemetry (upval), u278 (val)
            TwoByOneTileTelemetry.logTwoByOneTileGameJoinInitiated()
            TwoByOneTileTelemetry.logTwoByOneTileCtaActivated()
            u278()
        end,
        v27
    )
    local v29 = {u278, u332}
    local v30 = React.useCallback(
        function() -- Line: 522; upvalues: TwoByOneTileTelemetry (upval), u278 (val), u332 (val)
            TwoByOneTileTelemetry.logTwoByOneTileCtaActivated()
            u278()
            u332()
        end,
        v29
    )
    local useCallback_10 = React.useCallback
    local v31 = {}
    local playButtonState = u500.playButtonState
    local secondaryPlayButtonState = if not FFlagLuaAppEnableFlexibleFeatureTileVariants then
        nil
    else
        u500.secondaryPlayButtonState
    v31[1] = u524
    v31[2] = playButtonState
    v31[3] = secondaryPlayButtonState
    v31[4] = u491
    local u566 = useCallback_10(
        function()
            -- Line: 528
            -- upvalues: TwoByOneTileTelemetry (upval), u524 (val), FFlagLuaAppEnableFlexibleFeatureTileVariants (upval)
            -- upvalues: u500 (val), u491 (val)
            TwoByOneTileTelemetry.logTwoByOneTileGameJoinInitiated()
            u524(FFlagLuaAppEnableFlexibleFeatureTileVariants and u500.secondaryPlayButtonState or u500.playButtonState, u491)
        end,
        v31
    )

    if not FFlagLuaAppEnableFlexibleFeatureTileVariants then
        u603 = nil
    else
        local useCallback_11 = React.useCallback
        v26 = {u32, u5, a1.isSponsored, a1.adId}
        u603 = useCallback_11(
            function(a1_2)
                -- Line: 548
                -- upvalues: a1 (val), sponsoredGamesRecordClick (upval), u5 (val), FFlagLuaAppAdClickoutEvent (upval)
                -- upvalues: SponsoredTilesTelemetry (upval), GameCollectionItemTypes (upval)
                -- upvalues: FFlagLuaAppAdClickoutDeeplink (upval), openAdClickoutUrl (upval), u32 (val)
                -- upvalues: AppPage (upval)
                -- types: a1_2: string
                if a1.isSponsored and a1.adId then
                    sponsoredGamesRecordClick(u5, a1.adId)
                end

                if FFlagLuaAppAdClickoutEvent and a1.adId ~= nil and a1.adId ~= "" then
                    SponsoredTilesTelemetry.Events.adClickout(a1.adId, GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile, a1_2)
                end

                if FFlagLuaAppAdClickoutDeeplink then
                    openAdClickoutUrl(u32, a1_2)
                    return
                end

                u32.navigate(
                    AppPage.GenericWebPage,
                    {detail = a1_2, extraProps = {showDomainAsTitle = true}}
                )
            end,
            v26
        )
    end

    if not FFlagLuaAppEnableFlexibleFeatureTileVariants then
        v31 = nil
    else
        v3 = {clickoutUrl, u603}
        v31 = React.useCallback(
            function() -- Line: 580; upvalues: TwoByOneTileTelemetry (upval), u603 (val), clickoutUrl (val)
                TwoByOneTileTelemetry.logTwoByOneTileCtaActivated()
                u603(clickoutUrl)
            end,
            v3
        )
    end

    local useCallback_13 = React.useCallback
    local v32 = {}
    local onTileActivation = if not FFlagLuaAppEnableFlexibleFeatureTileVariants then
        Default.onTileActivation
    else
        nil
    v32[1] = u237
    v32[2] = onTileActivation
    v32[3] = u332
    v32[4] = u566
    v32[5] = u278
    v32[6] = if not FFlagLuaAppEnableFlexibleFeatureTileVariants then nil else u17
    v32[7] = if not FFlagLuaAppEnableFlexibleFeatureTileVariants then nil else clickoutUrl
    v32[8] = if not FFlagLuaAppEnableFlexibleFeatureTileVariants then nil else u603
    v26 = useCallback_13(
        function()
            -- Line: 587
            -- upvalues: u241 (val), FFlagLuaAppEnableFlexibleFeatureTileVariants (upval), u17 (val), clickoutUrl (val)
            -- upvalues: u237 (val), HoverTileCoordinator (upval), TwoByOneTileTelemetry (upval), u603 (val), u278 (val)
            -- upvalues: u566 (val), Default (val), u332 (val)
            if u241.current then
                u241.current = false
                return
            end

            if FFlagLuaAppEnableFlexibleFeatureTileVariants and u17 and clickoutUrl == nil then
                return
            end

            if u237 then
                HoverTileCoordinator.default:reset()
            end

            if FFlagLuaAppEnableFlexibleFeatureTileVariants and u17 then
                TwoByOneTileTelemetry.logTwoByOneTileActivated()
                u603(clickoutUrl)

                return
            end

            TwoByOneTileTelemetry.logTwoByOneTileActivated()
            u278()

            if FFlagLuaAppEnableFlexibleFeatureTileVariants then
                u566()
                return
            end

            if Default.onTileActivation == "OpenEdp" then
                u332()
                return
            end

            if Default.onTileActivation == "JoinGame" then
                u566()
            end
        end,
        v32
    )
    v3 = if not FFlagLuaAppHomeThumbnailPrefetch then
        formatExperienceThumbnail(a1.wideAssetId, if not FFlagLuaAppEnableFlexibleFeatureTileVariants then placeId else placeId or "", true)
    else
        resolveGameTileThumbnailUri({
            useGridTile = true,
            isEmphasized = true,
            placeId = placeId,
            perEntryWideAssetId = a1.wideAssetId,
            topicId = a1.topicId,
        })
    local ageRatingLabel = a1.ageRatingLabel
    local u778 = React.useRef(nil)
    local useEffect = React.useEffect
    local v33 = {a1.impressionsTag, a1.index}

    useEffect(
        function() -- Line: 654; upvalues: ImpressionsTagUtility (upval), u778 (val), a1 (val)
            ImpressionsTagUtility.AddTag(u778, a1.impressionsTag, a1.index)
            return function() -- Line: 656; upvalues: ImpressionsTagUtility (upval), u778 (upval), a1 (upval)
                ImpressionsTagUtility.RemoveTag(u778, a1.impressionsTag, a1.index)
            end
        end,
        v33
    )

    useTagAsViewportAutoplayCandidate(u778, a1.videoPlaybackContext, if not FFlagLuaAppTileVideoCandidateOnly then nil else false)

    local v34 = nil

    if a1.isSponsored and a1.adId ~= nil and not a1.isHidden then
        v34 = {
            mediaType = "image",
            encryptedAdTrackingData = a1.adId,
            tileType = GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile,
        }
    end

    useTagAsSponsoredAdViewabilityCandidate(u778, v34)

    if a1.isHidden then
        local createElement = React.createElement
        v4 = {
            BackgroundTransparency = 1,
            Size = if not FFlagLuaAppSduiSponsoredTwoByOneTile then nil else a1.rootSize,
            LayoutOrder = a1.layoutOrder,
            ZIndex = a1.zIndex,
            ref = u778,
        }
        local v35 = {}
        local createElement_2 = React.createElement
        local v36 = {BackgroundTransparency = 1, Selectable = false}
        local size = a1.size or UDim2.fromScale(1, 1)
        v36.Size = size
        v36.ref = v15
        v36.SelectionOrder = a1.SelectionOrder
        local v37 = {}
        v5 = if not FFlagLuaAppSduiSponsoredTwoByOneTile or not a1.renderHiddenState then
            React.createElement(
                HiddenTileContent,
                {
                    appPage = a1.appPage,
                    collectionId = a1.topicId,
                    setGameHidden = a1.setGameHidden,
                    universeId = universeId,
                    parentRef = v15,
                    isSponsored = isSponsored,
                }
            )
        else
            a1.renderHiddenState(v15)
        v37.HiddenTileContent = v5
        v35.TwoByOneTileContainer = createElement_2("TextButton", v36, v37)

        return (createElement("Frame", v4, v35))
    end

    local footnoteText = a1.footnoteText
    v33 = false

    if ageRatingLabel ~= nil then
        v33 = false

        if ageRatingLabel ~= "" then
            v33 = not (FFlagLuaAppEnableFlexibleFeatureTileVariants and u17)
        end
    end

    v4 = false

    if footnoteText ~= nil then
        v4 = footnoteText ~= ""
    end

    local CaptionSmall_2 = v7.Typography.CaptionSmall
    local Color3_3 = v7.DarkMode.Content.Muted.Color3
    local v38 = normalizeFontFace(CaptionSmall_2.Font)
    local createElement_4 = React.createElement
    v5 = {
        BackgroundTransparency = 1,
        Size = if not FFlagLuaAppSduiSponsoredTwoByOneTile then nil else a1.rootSize,
        LayoutOrder = a1.layoutOrder,
        ZIndex = a1.zIndex,
        ref = u778,
    }
    local v39 = {}
    local createElement_5 = React.createElement
    local v40 = {}
    local size_2 = a1.size or UDim2.fromScale(1, 1)
    v40.Size = size_2
    v40.BackgroundTransparency = 1
    v40.Text = ""
    v40.AutoButtonColor = false
    v40.ref = v15
    v40.SelectionOrder = a1.SelectionOrder
    v40[React.Event.TouchLongPress] = v24
    v40[React.Event.Activated] = v26
    v40[React.Event.SelectionGained] = v20
    v40[React.Event.SelectionLost] = v18
    v40[React.Change.GuiState] = v17
    local v41 = {}
    local createElement_6 = React.createElement
    local v42 = {}
    local v43 = if not FFlagLuaAppHomePageFirstImageLoadObserver then nil else "observed-image"
    v42[React.Tag] = v43
    v42.Size = UDim2.fromScale(1, 1)
    v42.BackgroundTransparency = 1
    v42.Image = v3
    v42.ScaleType = Enum.ScaleType.Crop
    v42.ZIndex = 0
    v41.BackgroundImage = createElement_6(
        "ImageLabel",
        v42,
        {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = v8}
            ),
        }
    )
    v41.GradientOverlayLeft = React.createElement(
        "Frame",
        {
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            ZIndex = 1,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 0, 1, 0),
            Size = UDim2.new(u212, 0, 1, 0),
            BackgroundColor3 = u192,
        },
        {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = v8}
            ),
            UIGradientLeft = React.createElement(
                "UIGradient",
                {
                    Rotation = 0,
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, u206),
                        (NumberSequenceKeypoint.new(1, u209)),
                    }),
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, u197),
                        (ColorSequenceKeypoint.new(1, u197)),
                    }),
                }
            ),
        }
    )
    local createElement_11 = React.createElement
    v42 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ZIndex = 1,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 0, 1, 0),
        Size = UDim2.new(1, 0, u212, 0),
        BackgroundColor3 = u192,
    }
    local v44 = {
        UICorner = React.createElement(
            "UICorner",
            {CornerRadius = v8}
        ),
    }
    local createElement_13 = React.createElement
    local v45 = {
        Rotation = 90,
        Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, u209), (NumberSequenceKeypoint.new(1, u206))}),
    }
    local new_4 = ColorSequence.new
    local v46 = {ColorSequenceKeypoint.new(0, u197), (ColorSequenceKeypoint.new(1, u197))}
    v45.Color = new_4(v46)
    v44.UIGradientBottom = createElement_13("UIGradient", v45)
    v41.GradientOverlayBottom = createElement_11("Frame", v42, v44)
    local v47 = v13
        and React.createElement(
            "Frame",
            {BackgroundTransparency = 1, ZIndex = 2, Size = UDim2.fromScale(1, 1)},
            {
                Badge = React.createElement(
                    GameTileThumbnailBadges,
                    {
                        tileBadgesByPosition = v13,
                        padding = if not FFlagLuaAppSponsoredTileBadgeContentPadding then nil else Medium,
                    }
                ),
            }
        )
    v41.TileBadge = v47
    local createElement_16 = React.createElement
    v42 = {BackgroundTransparency = 1, ZIndex = 3, Size = UDim2.fromScale(1, 1)}
    v44 = {
        UIPadding = React.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, Medium),
                PaddingRight = UDim.new(0, Medium),
                PaddingTop = UDim.new(0, Medium_2),
                PaddingBottom = UDim.new(0, Medium_2),
            }
        ),
    }
    local logoImageAssetId = a1.logoImageAssetId
        and React.createElement(
            Image,
            {
                Position = UDim2.new(1, 0, 0, 0),
                AnchorPoint = Vector2.new(1, 0),
                Image = "rbxassetid://" .. tostring(a1.logoImageAssetId),
                Size = UDim2.new(1, 0, v12, 0),
                aspectRatio = v2,
            }
        )
    v44.Logo = logoImageAssetId
    local createElement_19 = React.createElement
    v45 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Position = UDim2.new(0, 0, 0.47, 0),
        AnchorPoint = Vector2.new(0, 0.5),
    }
    local v48 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, XXSmall),
            }
        ),
        Headline = React.createElement(
            "TextLabel",
            {
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                TextWrapped = true,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Text = a1.headline or "",
                FontFace = normalizeFontFace(TitleLarge.Font),
                TextSize = TitleLarge.FontSize,
                TextColor3 = u192,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
            }
        ),
    }
    local createElement_22 = React.createElement
    local v49 = {
        LayoutOrder = 2,
        BackgroundTransparency = 1,
        TextWrapped = true,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Text = a1.subtitle or "",
        FontFace = normalizeFontFace(BodySmall.Font),
        TextSize = BodySmall.FontSize,
        TextColor3 = u192,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
    }
    v48.Subtitle = createElement_22("TextLabel", v49)
    v44.HeaderFrame = createElement_19("Frame", v45, v48)
    v43 = not FFlagLuaAppEnableFlexibleFeatureTileVariants

    if v43 then
        v43 = false

        if Default.onCtaActivation == "JoinGame" then
            local createElement_23 = React.createElement
            v45 = {
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.XY,
                Position = UDim2.new(0, 0, 1, 0),
                AnchorPoint = Vector2.new(0, 1),
            }
            v48 = {}
            local createElement_24 = React.createElement
            v49 = {
                eventContext = "TwoByOneTile",
                launchSource = "TwoByOneTile",
                hidePlayableIcon = true,
                preferSecondaryPlayButton = true,
                universeId = universeId,
            }
            local v50 = if not a1.placeIdOverride then placeId else a1.placeIdOverride
            v49.placeId = v50
            v49.referralSource = a1.appPage
            v49.playableText = ctaText
            v49.buttonSize = Small
            v49.width = v10
            v49.onActivated = v28
            v49.reportExperienceLaunched = u491
            v49.experienceJoinData = if not a1.launchDataOverride then
                nil
            else
                {launchData = a1.launchDataOverride}
            v48.JoinButton = createElement_24(PlayButton, v49)
            v43 = createElement_23("Frame", v45, v48)
        end
    end

    v44.JoinButtonContainer = v43
    v43 = v1

    if v43 then
        v43 = React.createElement
        v45 = {
            Size = UDim2.new(v10.Scale, v10.Offset, 0, Size_800),
            Position = UDim2.new(0, 0, 1, 0),
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = Color3_2,
            BackgroundTransparency = Transparency,
            Text = ctaText,
            TextColor3 = v7.LightMode.ActionOverMedia.Foreground.Color3,
            FontFace = normalizeFontFace(TitleSmall.Font),
            TextSize = TitleSmall.FontSize,
        }
        v46 = if not FFlagLuaAppEnableFlexibleFeatureTileVariants then
            v30
        else
            if not u17 then v30 else v31
        v45[React.Event.Activated] = v46
        v43 = v43(
            "TextButton",
            v45,
            {
                UICorner = React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0, v7.Radius.Medium)}
                ),
            }
        )
    end

    v44.ViewGameDetailsButton = v43

    if not FFlagLuaAppSponsoredTileFootnoteText then
        v43 = nil
    elseif v33 then
        v43 = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.new(1 - v10.Scale, -v10.Offset - v7.Gap.XSmall, 0, 0),
                AnchorPoint = Vector2.new(1, 1),
                Position = UDim2.new(1, 0, 1, 0),
            },
            {
                UIListLayout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Right,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    }
                ),
                MaturityLabel = if not v33 then
                    nil
                else
                    React.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 1,
                            AutomaticSize = Enum.AutomaticSize.X,
                            Size = UDim2.new(0, 0, 0, v7.Size.Size_400),
                            Text = ageRatingLabel,
                            TextSize = CaptionSmall_2.FontSize,
                            FontFace = Font.new(v38.Family, Enum.FontWeight.Regular, v38.Style),
                            TextColor3 = Color3_3,
                            TextXAlignment = Enum.TextXAlignment.Right,
                            TextTruncate = Enum.TextTruncate.SplitWord,
                        }
                    ),
                FootnoteLabel = if not v4 then
                    nil
                else
                    React.createElement(
                        SponsoredFootnoteLabel,
                        {
                            layoutOrder = 2,
                            text = footnoteText,
                            textXAlignment = Enum.TextXAlignment.Right,
                            maxWidth = v7.Size.Size_2500 * 3,
                        }
                    ),
            }
        )
    elseif not v4 then
        v43 = nil
    else
        v43 = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.new(1 - v10.Scale, -v10.Offset - v7.Gap.XSmall, 0, 0),
                AnchorPoint = Vector2.new(1, 1),
                Position = UDim2.new(1, 0, 1, 0),
            },
            {
                UIListLayout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Right,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    }
                ),
                MaturityLabel = if not v33 then
                    nil
                else
                    React.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 1,
                            AutomaticSize = Enum.AutomaticSize.X,
                            Size = UDim2.new(0, 0, 0, v7.Size.Size_400),
                            Text = ageRatingLabel,
                            TextSize = CaptionSmall_2.FontSize,
                            FontFace = Font.new(v38.Family, Enum.FontWeight.Regular, v38.Style),
                            TextColor3 = Color3_3,
                            TextXAlignment = Enum.TextXAlignment.Right,
                            TextTruncate = Enum.TextTruncate.SplitWord,
                        }
                    ),
                FootnoteLabel = if not v4 then
                    nil
                else
                    React.createElement(
                        SponsoredFootnoteLabel,
                        {
                            layoutOrder = 2,
                            text = footnoteText,
                            textXAlignment = Enum.TextXAlignment.Right,
                            maxWidth = v7.Size.Size_2500 * 3,
                        }
                    ),
            }
        )
    end

    v44.BottomRightLabelStack = v43
    v44.BottomRightLabel = if FFlagLuaAppSponsoredTileFootnoteText then
        nil
    else
        if not FFlagLuaAppEnableFlexibleFeatureTileVariants then
            React.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2.new(0, 0, 0, CaptionSmall.FontSize * CaptionSmall.LineHeight),
                    Text = ageRatingLabel,
                    TextSize = CaptionSmall.FontSize,
                    FontFace = normalizeFontFace(CaptionSmall.Font),
                    TextColor3 = v7.Color.Extended.Gray.Gray_400.Color3,
                    TextXAlignment = Enum.TextXAlignment.Right,
                    TextTruncate = Enum.TextTruncate.SplitWord,
                    AnchorPoint = Vector2.new(1, 1),
                    Position = UDim2.new(1, 0, 1, 0),
                }
            )
        else
            if u17 then
                nil
            else
                React.createElement(
                    "TextLabel",
                    {
                        BackgroundTransparency = 1,
                        AutomaticSize = Enum.AutomaticSize.X,
                        Size = UDim2.new(0, 0, 0, CaptionSmall.FontSize * CaptionSmall.LineHeight),
                        Text = ageRatingLabel,
                        TextSize = CaptionSmall.FontSize,
                        FontFace = normalizeFontFace(CaptionSmall.Font),
                        TextColor3 = v7.Color.Extended.Gray.Gray_400.Color3,
                        TextXAlignment = Enum.TextXAlignment.Right,
                        TextTruncate = Enum.TextTruncate.SplitWord,
                        AnchorPoint = Vector2.new(1, 1),
                        Position = UDim2.new(1, 0, 1, 0),
                    }
                )
    v41.ContentOverlay = createElement_16("Frame", v42, v44)

    if not FFlagLuaAppSduiSponsoredTwoByOneTile or not a1.renderOverflowMenu then
        v47 = React.createElement
        v42 = {
            zIndex = 4,
            hoverKey = hoverKey,
            parentRef = v15,
            universeId = universeId,
            placeId = placeId,
            adId = a1.adId,
            payerName = a1.payerName,
            sponsoredUserCohort = a1.sponsoredUserCohort,
            appPage = a1.appPage,
            topicId = a1.topicId,
            isSponsored = a1.isSponsored,
            contentType = if not FFlagLuaAppEnableFlexibleFeatureTileVariants then nil else a1.contentType,
        }
        v44 = a1.setGameHidden
            or function() -- Line: 1007
            end
        v42.setGameHidden = v44
        v42.isHovered = u237
        v42.isSelected = v14
        v42.availableMenuItems = u395
        v47 = v47(SpanTileOverflowMenu, v42)
    else
        v47 = a1.renderOverflowMenu({isHovered = u237, isSelected = v14, menuKey = hoverKey, parentRef = v15})
    end

    v41.OverflowMenu = v47
    v39.TwoByOneTileContainer = createElement_5("TextButton", v40, v41)

    return (createElement_4("Frame", v5, v39))
end