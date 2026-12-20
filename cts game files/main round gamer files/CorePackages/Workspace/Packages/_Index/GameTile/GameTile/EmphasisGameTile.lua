-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.EmphasisGameTile
-- Decompile time: 25.25 ms

local GameTile = script:FindFirstAncestor("GameTile")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local GameTileView = require(GameTile.GameTileView)
local getGameTileLayoutData = require(GameTile.getGameTileLayoutData)

require(GameTile.GameTileTypes)

local formatExperienceThumbnail = require(GameTile.formatExperienceThumbnail)
local GameStats = require(GameTile.Footer.GameStats)
local GameTileConstants = require(GameTile.GameTileConstants)
local GameTileViewConfig = require(GameTile.GameTileViewConfig)
local CreatorNameMetadata = require(GameTile.Footer.CreatorNameMetadata)
local AppExperienceActionRow = require(GameTile.AppExperienceActionRow)
local useIsHoveredTile = require(GameTile.useIsHoveredTile)
local GridTileTextFooter = require(GameTile.Footer.GridTileTextFooter)
local ItemLayoutDataParsingUtils = require(GameTile.ItemLayoutDataParsingUtils)
local HoverTileCoordinator = require(GameTile.HoverTileCoordinator)
local getTileBadgeByPositionConfigFromEntry = require(GameTile.getTileBadgeByPositionConfigFromEntry)
local Parent = GameTile.Parent
local GameCollectionItemTypes = require(Parent.DiscoveryTypes).GameCollectionItemTypes
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local RoactUtils = require(Parent.RoactUtils)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local GameInfosReducer = require(Parent.GameInfosRodux).GameInfosReducer
local GameHydrationReact = require(Parent.GameHydrationReact)
local ApiFetchGameDetails = require(Parent.GameDetailRodux).GameDetails.ApiFetchGameDetails
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local ImpressionsTagUtility = require(Parent.Impressions).ImpressionsTagUtility
local useTokens = require(Parent.Foundation).Hooks.useTokens
local useDesignTokens = require(Parent.Style).useDesignTokens
local IsVRAppBuild = require(Parent.AppCommonLib).IsVRAppBuild
local sponsoredGamesRecordClick = require(Parent.DiscoveryAnalytics).Requests.sponsoredGamesRecordClick
local useTagAsViewportAutoplayCandidate = require(Parent.VideoUtils).useTagAsViewportAutoplayCandidate
local GameTileThumbnailBadges = require(GameTile.Overlays.GameTileThumbnailBadges)
local GameTileIarcRatingIcon = require(GameTile.Overlays.GameTileIarcRatingIcon)
local resolveIarcRatingIcon = require(GameTile.Overlays.resolveIarcRatingIcon)
local FFlagLuaAppNonSduiEmphasisTileIarcRatingIcon = require(Parent.SharedFlags).FFlagLuaAppNonSduiEmphasisTileIarcRatingIcon
local u143 = game:DefineFastInt("EmphasisTileIarcFullIconHeight", 68)
local u149 = game:DefineFastInt("EmphasisTileIarcMinimizedIconHeight", 40)
local u155 = game:DefineFastInt("EmphasisTileIarcMobileFullIconHeight", 52)
local u161 = game:DefineFastInt("EmphasisTileIarcMobileMinimizedIconHeight", 34)
local FFlagLuaAppTileVideoCandidateOnly = require(Parent.SharedFlags).FFlagLuaAppTileVideoCandidateOnly
local FFlagLuaAppHomeThumbnailPrefetch = require(Parent.SharedFlags).FFlagLuaAppHomeThumbnailPrefetch
local resolveGameTileThumbnailUri = if not FFlagLuaAppHomeThumbnailPrefetch then
    nil
else
    require(GameTile.resolveGameTileThumbnailUri)

return function(a1)
    -- Line: 93
    -- upvalues: useDesignTokens (val), useTokens (val), FFlagLuaAppNonSduiEmphasisTileIarcRatingIcon (val)
    -- upvalues: Responsive (val), useSelector (val), GameInfosReducer (val), GameHydrationReact (val)
    -- upvalues: useRoactService (val), RoactNetworking (val), useDispatch (val), React (val), ApiFetchGameDetails (val)
    -- upvalues: getGameTileLayoutData (val), FFlagLuaAppHomeThumbnailPrefetch (val), resolveGameTileThumbnailUri (val)
    -- upvalues: ItemLayoutDataParsingUtils (val), formatExperienceThumbnail (val), GameTileViewConfig (val)
    -- upvalues: IsVRAppBuild (val), useIsHoveredTile (val), HoverTileCoordinator (val), GameCollectionItemTypes (val)
    -- upvalues: sponsoredGamesRecordClick (val), AppExperienceActionRow (val), GridTileTextFooter (val)
    -- upvalues: CreatorNameMetadata (val), GameStats (val), GameTileConstants (val), ImpressionsTagUtility (val)
    -- upvalues: useTagAsViewportAutoplayCandidate (val), FFlagLuaAppTileVideoCandidateOnly (val)
    -- upvalues: getTileBadgeByPositionConfigFromEntry (val), GameTileThumbnailBadges (val), resolveIarcRatingIcon (val)
    -- upvalues: u155 (val), u143 (val), u161 (val), u149 (val), GameTileIarcRatingIcon (val), GameTileView (val)
    -- upvalues: UserGameSettings (val)
    -- types: a1: table
    local creator_2, description, downVotes, upVotes, v1, v2, v3, v4
    local u2 = useDesignTokens()
    local u4 = useTokens()
    local v5 = if not FFlagLuaAppNonSduiEmphasisTileIarcRatingIcon then
        false
    else
        Responsive.useBreakpointXOrSmaller(Responsive.Keys.Small)
    local universeId = a1.entry.universeId
    local v6 = useSelector(function(a1) -- Line: 106; upvalues: GameInfosReducer (upval), universeId (val)
        return a1.Personalization[GameInfosReducer.key][universeId]
    end)
    local v7 = GameHydrationReact.useGameInfo(universeId)
    local v8 = GameHydrationReact.useGameVotes(universeId)
    local u29 = useSelector(function(a1) -- Line: 112; upvalues: universeId (val)
        return a1.GameDetails[universeId]
    end)
    local u32 = useRoactService(RoactNetworking)
    local u34 = useDispatch()
    local v9 = {u29, universeId, u32, u34}

    React.useEffect(
        function()
            -- Line: 118
            -- upvalues: u29 (val), u34 (val), ApiFetchGameDetails (upval), u32 (val), universeId (val)
            if u29 then
                return
            end

            u34(
                ApiFetchGameDetails.Fetch(
                    u32,
                    {universeId}
                )
            )
        end,
        v9
    )

    local v10 = getGameTileLayoutData(v6, a1.topicId)
    local u49 = a1.gameTileLayoutType or "Narrow"
    local u52 = true

    if u49 ~= "Wide" then
        u52 = u49 == "Event"
    end

    local v11 = GameHydrationReact.useLargeGameIcon(universeId) or ""

    if not FFlagLuaAppHomeThumbnailPrefetch then
        v2 = formatExperienceThumbnail((if not a1.entry.primaryWideImageAssetId then ItemLayoutDataParsingUtils.getWideImageAssetId(v10) else a1.entry.primaryWideImageAssetId) or v6 and v6.primaryWideAssetId or nil, a1.entry.placeId, true)
        v1 = if not u52 then v11 else v2
    else
        v1 = resolveGameTileThumbnailUri({
            isEmphasized = true,
            iconUrl = v11,
            universeId = universeId,
            placeId = a1.entry.placeId,
            useGridTile = u52,
            perEntryWideAssetId = a1.entry.primaryWideImageAssetId,
            game = v6,
            topicId = a1.topicId,
        })
    end

    local u113 = GameTileViewConfig.getImageAspectRatio(u49)
    local title = v10 and v10.title or v7 and v7.name or ""

    if IsVRAppBuild() or not a1.useHoverTile then
        v2 = false
    else
        v2 = true

        if a1.impressionsTag == nil then
            v2 = false
        end
    end

    local v12 = React.useRef(nil)
    local u161_2 = useIsHoveredTile(v12, ("%*_%*_%*"):format(a1.impressionsTag or "", a1.index, u49), v2)
    local useCallback = React.useCallback
    local v13 = {
        universeId,
        a1.source,
        a1.onPeekViewClosed,
        a1.entry.isSponsored,
        a1.entry.adId,
        a1.reportGameDetailOpened,
        u32,
        a1.navigateToGameDetails,
        a1.referralSource,
        a1.index,
        u161_2,
    }
    local u198 = useCallback(
        function()
            -- Line: 167
            -- upvalues: u161_2 (val), HoverTileCoordinator (upval), a1 (val), GameCollectionItemTypes (upval)
            -- upvalues: universeId (val), sponsoredGamesRecordClick (upval), u32 (val)
            if u161_2 then
                HoverTileCoordinator.default:reset()
            end

            local v1 = {
                source = a1.source,
                index = a1.index,
                referralSource = a1.referralSource,
                onPeekViewClosed = a1.onPeekViewClosed,
            }
            local v2 = {}
            local tileType = a1.entry.tileType
                or GameCollectionItemTypes.GameCollectionItemType.EmphasisTile
            v2.tileType = tileType
            v2.nativeAdData = a1.entry.adId
            v1.experienceJoinData = v2

            a1.navigateToGameDetails(universeId, v1)
            a1.reportGameDetailOpened(a1.index, universeId)

            if a1.entry.isSponsored then
                sponsoredGamesRecordClick(u32, a1.entry.adId)
            end
        end,
        v13
    )
    local u200 = a1.showDescription or false

    if not v8 then
        upVotes = 0
    else
        upVotes = v8.upVotes

        if not upVotes then
            upVotes = 0
        end
    end

    if not v8 then
        downVotes = 0
    else
        downVotes = v8.downVotes

        if not downVotes then
            downVotes = 0
        end
    end

    local creator = u29

    if creator then
        creator = u29.creator

        if creator then
            creator = u29.creator.hasVerifiedBadge
        end
    end

    if not u29 then
        description = ""
    else
        description = u29.description

        if not description then
            description = ""
        end
    end

    local licenseDescription = u29 and u29.licenseDescription or nil
    local localizedFiatPrice = u29 and u29.localizedFiatPrice or nil
    local u250 = licenseDescription or localizedFiatPrice
    local hideGameStats = a1.hideGameStats

    if not hideGameStats then
        hideGameStats = u200

        if not hideGameStats then
            hideGameStats = u250 ~= nil
        end
    end

    local creator_3 = v7 and v7.creator and v7.creator.name

    if creator_3 == "" then
        creator_2 = u29

        if creator_2 then
            creator_2 = u29.creator

            if creator_2 then
                creator_2 = u29.creator.name
            end
        end
    else
        creator_2 = creator_3

        if not creator_2 then
            creator_2 = u29

            if creator_2 then
                creator_2 = u29.creator

                if creator_2 then
                    creator_2 = u29.creator.name
                end
            end
        end
    end

    local u313 = if not u250 then 3 else 2
    local v14 = {creator_2, u200, hideGameStats, u250, u313}
    local u337 = React.useMemo(
        function() -- Line: 230; upvalues: creator_2 (val), u200 (val), u313 (val), hideGameStats (val), u250 (val)
            local v1 = 0

            if creator_2 and creator_2 ~= "" then
                v1 = v1 + 1
            end

            if u200 then
                v1 = v1 + u313
            end

            if not hideGameStats then
                v1 = v1 + 1
            end

            if u250 then
                v1 = v1 + 1
            end

            return v1
        end,
        v14
    )
    local u344 = a1.isContained or false
    local playButtonHeight = GameTileViewConfig.getElementSizes(u2, a1.textSizeOffset, 1, u4, true, u337).playButtonHeight
    local useCallback_2 = React.useCallback
    local v15 = {u161_2, a1.reportExperienceLaunched}
    local u431 = useCallback_2(
        function(...) -- Line: 264; upvalues: u161_2 (val), HoverTileCoordinator (upval), a1 (val)
            if u161_2 then
                HoverTileCoordinator.default:reset()
            end

            if a1.reportExperienceLaunched then
                a1.reportExperienceLaunched(...)
            end
        end,
        v15
    )
    local useMemo_2 = React.useMemo
    local v16 = {
        universeId,
        a1.referralSource,
        u431,
        u198,
        a1.entry,
        a1.launchExperienceEventContext,
        playButtonHeight,
        a1.index,
        u113,
    }
    local v17 = useMemo_2(
        function()
            -- Line: 280
            -- upvalues: React (upval), AppExperienceActionRow (upval), universeId (val), a1 (val), u431 (val)
            -- upvalues: u198 (val), u113 (val), playButtonHeight (val)
            return React.createElement(
                AppExperienceActionRow,
                {
                    launchSource = "FeaturedSearchTile",
                    horizontalPadding = 0,
                    verticalPadding = 0,
                    isUnifiedGameTileEnabled = true,
                    universeId = universeId,
                    referralSource = a1.referralSource,
                    reportExperienceLaunched = u431,
                    openGameDetails = u198,
                    entry = a1.entry,
                    launchExperienceEventContext = a1.launchExperienceEventContext,
                    showButtonText = u113 > 1,
                    height = playButtonHeight,
                    index = a1.index,
                }
            )
        end,
        v16
    )
    local useMemo_3 = React.useMemo
    local v18 = {
        creator_2,
        upVotes,
        downVotes,
        a1.playerCountStyle,
        a1.entry.playerCount,
        u52,
        hideGameStats,
        u49,
        u200,
        description,
        u250,
        creator,
        u313,
    }
    v15 = useMemo_3(
        function()
            -- Line: 311
            -- upvalues: React (upval), u250 (val), GridTileTextFooter (upval), CreatorNameMetadata (upval)
            -- upvalues: creator_2 (val), creator (val), GameStats (upval), upVotes (val), downVotes (val), a1 (val)
            -- upvalues: GameTileConstants (upval), u52 (val), hideGameStats (val), u49 (val), u200 (val)
            -- upvalues: description (val), u313 (val)
            local createElement = React.createElement
            local Fragment = React.Fragment
            local v1 = {
                UIListLayout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    }
                ),
                ExtraMetadata = if not u250 then
                    nil
                else
                    React.createElement(
                        GridTileTextFooter,
                        {
                            LayoutOrder = 1,
                            useLargerFont = true,
                            isUnifiedGameTile = true,
                            text = u250,
                        }
                    ),
                CreatorName = React.createElement(
                    CreatorNameMetadata,
                    {LayoutOrder = 2, name = creator_2, hasVerifiedBadge = creator}
                ),
            }
            local createElement_5 = React.createElement
            local v2 = {
                LayoutOrder = 3,
                useLargerFont = true,
                isUnifiedGameTile = true,
                stats = {
                    totalUpVotes = upVotes,
                    totalDownVotes = downVotes,
                    playerCount = if a1.playerCountStyle ~= GameTileConstants.PlayerCountStyleValues.Footer then
                        nil
                    else
                        a1.entry.playerCount,
                },
                isGridTile = u52,
                hideGameStats = hideGameStats,
                gameTileLayoutType = u49,
            }
            v1.GameStats = createElement_5(GameStats, v2)
            v1.Description = if not u200 then
                nil
            else
                React.createElement(
                    GridTileTextFooter,
                    {
                        LayoutOrder = 4,
                        useLargerFont = true,
                        isUnifiedGameTile = true,
                        ClipsDescendants = true,
                        TextWrapped = true,
                        text = description,
                        linesOfText = u313,
                        TextYAlignment = Enum.TextYAlignment.Top,
                    }
                )

            return createElement(
                Fragment,
                {},
                v1
            )
        end,
        v18
    )
    local u612, u613 = React.useState(Vector2.new(0, 0))
    local useMemo_4 = React.useMemo
    local v19 = {u2, u612, u49, u344, a1.textSizeOffset, 1, u337, u4}
    local v20 = useMemo_4(
        function()
            -- Line: 380
            -- upvalues: GameTileViewConfig (upval), u2 (val), u612 (val), u49 (val), u344 (val), a1 (val), u337 (val)
            -- upvalues: u4 (val)
            return u612.Y
                - (GameTileViewConfig.getTileHeight(u2, u612.X, u49, u344, false, false, a1.textSizeOffset, nil, 1, u337, u4, true))
        end,
        v19
    )
    local u630 = React.useRef(nil)
    local useEffect_2 = React.useEffect
    local v21 = {a1.impressionsTag, a1.index}

    useEffect_2(
        function() -- Line: 411; upvalues: ImpressionsTagUtility (upval), u630 (val), a1 (val)
            ImpressionsTagUtility.AddTag(u630, a1.impressionsTag, a1.index)
            return function() -- Line: 413; upvalues: ImpressionsTagUtility (upval), u630 (upval), a1 (upval)
                ImpressionsTagUtility.RemoveTag(u630, a1.impressionsTag, a1.index)
            end
        end,
        v21
    )

    useTagAsViewportAutoplayCandidate(u630, a1.videoPlaybackContext, if not FFlagLuaAppTileVideoCandidateOnly then nil else false)

    v19 = nil
    local v22 = getTileBadgeByPositionConfigFromEntry(a1.entry)

    if v22 then
        v19 = React.createElement(
            GameTileThumbnailBadges,
            {tileBadgesByPosition = v22}
        )
    end

    if FFlagLuaAppNonSduiEmphasisTileIarcRatingIcon and not u200 and resolveIarcRatingIcon(v7) ~= nil then
        if v22
            and a1.entry.badgePosition
                == GameTileConstants.TileBadgePositionValues.ImageBottomRight then
            v19 = nil
        end

        local Scale = u4.Config.UI.Scale
        v3 = (if not v5 then u143 else u155) * Scale
        v4 = (if not v5 then u149 else u161) * Scale
        local v23 = React.createElement(
            GameTileIarcRatingIcon,
            {gameInfo = v7, fullIconHeight = v3, minimizedIconHeight = v4}
        )
        v19 = if not v19 then
            v23
        else
            React.createElement(
                React.Fragment,
                nil,
                {TileBadges = v19, IarcRatingIcon = v23}
            )
    end

    local createElement_4 = React.createElement
    v3 = {BackgroundTransparency = 1, LayoutOrder = a1.layoutOrder, ZIndex = -a1.index}
    v4 = {}
    local createElement_5 = React.createElement
    local v24 = {
        AnchorPoint = Vector2.new(0, 0),
        Position = UDim2.fromScale(0, 0),
        Size = a1.size,
        BackgroundTransparency = 1,
        ref = u630,
    }

    v24[React.Change.AbsoluteSize] = function(a1) -- Line: 482; upvalues: u613 (val); types: a1: userdata
        u613(a1.AbsoluteSize)
    end

    v4.EmphasisTileContainer = createElement_5(
        "Frame",
        v24,
        {
            GameTileView = React.createElement(
                GameTileView,
                {
                    numLinesForTitle = 1,
                    isUnifiedGameTile = true,
                    hidePlayButton = true,
                    forwardRef = v12,
                    SelectionOrder = a1.SelectionOrder,
                    isDisabled = a1.isDisabled,
                    onActivated = u198,
                    onSelectionGained = a1.onSelectionGained,
                    onSelectionLost = a1.onSelectionLost,
                    image = v1,
                    title = title,
                    numLinesForMetadata = u337,
                    isHovered = u161_2,
                    footerMetadata = v15,
                    imageAspectRatio = u113,
                    isContained = u344,
                    extraFooterContent = if not u200 then v17 else nil,
                    extraFooterSpace = if not u200 then v20 else nil,
                    reducedMotion = UserGameSettings.ReducedMotion,
                    thumbnailOverlay = v19,
                }
            ),
        }
    )

    return createElement_4("Frame", v3, v4)
end