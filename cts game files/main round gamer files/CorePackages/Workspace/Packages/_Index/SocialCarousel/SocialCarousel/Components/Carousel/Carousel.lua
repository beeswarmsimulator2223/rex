-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Components.Carousel.Carousel
-- Decompile time: 24.01 ms

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local React = require(Parent.React)
local CollectionViews = require(Parent.CollectionViews)
local Localization = require(Parent.Localization)
local Foundation = require(Parent.Foundation)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local CollectionCarousel = CollectionViews.CollectionCarousel
local useCollectionLayoutParams = CollectionViews.useCollectionLayoutParams
local useCollectionLayout = CollectionViews.useCollectionLayout
local CollectionViewTypes = CollectionViews.CollectionViewTypes
local usePageSideMargin = CollectionViews.usePageSideMargin
local CollectionItemSize = CollectionViewTypes.CollectionItemSize
local useLocalization = Localization.Hooks.useLocalization
local TileComponents = require(SocialCarousel.Common.TileComponents)
local Tile = require(SocialCarousel.Common.Enums).Tile
local Constants = require(SocialCarousel.Common.Constants)
local useSocialCarouselContext = require(SocialCarousel.Contexts.useSocialCarouselContext)
local useColdStartLayoutReady = require(SocialCarousel.Hooks.useColdStartLayoutReady)
local useAddFriendsTileSeenImpression = require(SocialCarousel.Hooks.useAddFriendsTileSeenImpression)
local useTokens = Foundation.Hooks.useTokens
local useTilesSeenCollection = require(SocialCarousel.Analytics.useTilesSeenCollection)
local FFlagSocialCarouselShowLoadingSkeleton = require(SocialCarousel.Flags.FFlagSocialCarouselShowLoadingSkeleton)
local u72 = game:DefineFastFlag("FixCarouselTileSizeScaling", false)
local FFlagFlyoutHideFriendsHeader = require(SocialCarousel.Flags.FFlagFlyoutHideFriendsHeader)
local FlyoutSidePanelIXP = require(Parent.SharedExperimentDefinition).FlyoutSidePanelIXP
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppCompositionAlways = require(Parent.SharedFlags).FFlagLuaAppCompositionAlways
local FFlagLuaAppFriendsSortHeaderByPosition = SharedFlags.FFlagLuaAppFriendsSortHeaderByPosition
local FFlagSocialCarouselInGameTitleMarquee = require(Parent.SharedFlags).FFlagSocialCarouselInGameTitleMarquee
local FFlagSocialCarouselBuildPresence = SharedFlags.FFlagSocialCarouselBuildPresence
local FFlagSocialCarouselLogNewFriendRequestsBadge = require(SocialCarousel.Flags.FFlagSocialCarouselLogNewFriendRequestsBadge)
local FFlagShowRequestsInCarouselForAllUsers = SharedFlags.FFlagShowRequestsInCarouselForAllUsers
local FFlagSocialCarouselXXSmallTiles = require(SocialCarousel.Flags.FFlagSocialCarouselXXSmallTiles)
local FFlagSocialCarouselXSmallTileText = require(SocialCarousel.Flags.FFlagSocialCarouselXSmallTileText)
local MarqueeScrollContext = require(SocialCarousel.Stores.MarqueeSession.MarqueeScrollContext).MarqueeScrollContext
local useCarouselMarquee = nil

if FFlagSocialCarouselInGameTitleMarquee then
    useCarouselMarquee = require(SocialCarousel.Components.Carousel.useCarouselMarquee).useCarouselMarquee
end

local function friendTileMarqueeProps(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12)
    -- Line: 48
    -- upvalues: Tile (val)
    -- types: a2: number, a3: table?, a4: boolean, a5: number?, a6: function?, a7: function?, a8: function?, a9: boolean
    -- types: a10: boolean, a11: boolean, a12: boolean
    if a1 == Tile.Friend and a3 ~= nil then
        local v1 = if a3[a2] == true then if not a4 then "Playing" else "Paused" else "Idle"
        local v2 = a10 or a11

        return v1, if not a9 then nil else a6, a5, if not v2 then nil else a7, if not v2 then nil else a8,
            if not a11 then nil else true, a12
    end

    return nil, nil, nil, nil, nil, nil, nil
end

local u122 = {}
local u123 = {
    [Tile.AddFriends] = "add-friends",
    [Tile.ShareQR] = "share-qr",
    [Tile.StartSquad] = "start-squad",
    [Tile.Skeleton] = "skeleton",
}

local function findAddFriendsTileIndex(a1) -- Line: 99; upvalues: Tile (val); types: a1: table?
    if a1 == nil then
        return nil
    end

    for i, v in ipairs(a1) do
        if v and v.tileType == Tile.AddFriends then
            return i
        end
    end

    return nil
end

return function(a1)
    -- Line: 120
    -- upvalues: FFlagLuaAppCompositionAlways (val), u72 (val), useTokens (val), useSocialCarouselContext (val)
    -- upvalues: useTilesSeenCollection (val), React (val), FFlagSocialCarouselShowLoadingSkeleton (val)
    -- upvalues: Constants (val), useLocalization (val), usePageSideMargin (val), useCollectionLayoutParams (val)
    -- upvalues: CollectionItemSize (val), FFlagSocialCarouselXXSmallTiles (val)
    -- upvalues: FFlagSocialCarouselXSmallTileText (val), RobloxAppHooks (val), RobloxAppEnums (val)
    -- upvalues: useCollectionLayout (val), useColdStartLayoutReady (val)
    -- upvalues: FFlagSocialCarouselLogNewFriendRequestsBadge (val), Tile (val), useAddFriendsTileSeenImpression (val)
    -- upvalues: FFlagSocialCarouselInGameTitleMarquee (val), useCarouselMarquee (ref)
    -- upvalues: FFlagSocialCarouselBuildPresence (val), TileComponents (val)
    -- upvalues: FFlagShowRequestsInCarouselForAllUsers (val), u123 (val), u122 (val), CollectionCarousel (val)
    -- upvalues: FFlagLuaAppFriendsSortHeaderByPosition (val), FFlagFlyoutHideFriendsHeader (val)
    -- upvalues: FlyoutSidePanelIXP (val), MarqueeScrollContext (val)
    -- types: a1: table
    local u507, v1, v2, v3
    local appCompositionEnabled = FFlagLuaAppCompositionAlways or a1.appCompositionEnabled
    local u6 = if not u72 then nil else useTokens()
    local u8 = useSocialCarouselContext()
    local u10 = useTilesSeenCollection()
    local u14, v4 = React.useState(nil)
    local u19 = React.useRef(nil)
    local u23 = React.useRef({startIndex = 1, endIndex = 1})
    local u27 = React.useRef(false)
    local u31 = React.useRef(nil)
    local u35 = React.useRef(nil)
    local v5 = useLocalization({
        friendsLabel = if if not FFlagSocialCarouselShowLoadingSkeleton then
            0 < u8.friendCount
        else
            not u8.isLoading and 0 < u8.friendCount then
            {
                Constants.LOCALIZATION.FRIENDS_LABEL_WITH_COUNT,
                friendCount = u8.friendCount,
            }
        else
            Constants.LOCALIZATION.FRIENDS_LABEL,
    })
    local v6 = if FFlagLuaAppCompositionAlways then nil else usePageSideMargin(u14)
    local v7 = useCollectionLayoutParams(
        CollectionItemSize.XSmall,
        u14,
        true,
        {sideMargin = if not appCompositionEnabled then v6 else nil}
    )
    local v8 = if FFlagSocialCarouselXXSmallTiles then
        RobloxAppHooks.useDeviceType() == RobloxAppEnums.DeviceType.Phone
    else
        if not FFlagSocialCarouselXSmallTileText then
            false
        else
            RobloxAppHooks.useDeviceType() == RobloxAppEnums.DeviceType.Phone
    local v9 = useCollectionLayout(CollectionItemSize.XSmall)
    local itemsPerRow = if not FFlagSocialCarouselXXSmallTiles then
        v9.itemsPerRow
    else
        if not v8 then v9.itemsPerRow else v9.itemsPerRow + 1
    local numColumns = if not appCompositionEnabled then v7.numColumns else itemsPerRow
    local v10, u132 = React.useState(Vector2.zero)
    local v11 = useColdStartLayoutReady(RobloxAppHooks.useDeviceOrientation() ~= nil, RobloxAppHooks.useScreenSize(), v10.X, numColumns)
    local v12 = React.useCallback(
        function(a1) -- Line: 167; upvalues: u132 (val); types: a1: userdata
            u132(a1)
        end,
        {}
    )
    local u192 = nil
    local u185 = nil

    if FFlagSocialCarouselLogNewFriendRequestsBadge then
        local v13
        local useMemo = React.useMemo
        v2 = {u8.tiles}
        local v14 = useMemo(
            function() -- Line: 179; upvalues: u8 (val), Tile (upval)
                local tiles = u8.tiles

                if tiles == nil then
                    return nil
                end

                for i, v in ipairs(tiles) do
                    if v and v.tileType == Tile.AddFriends then
                        return i
                    end
                end

                return nil
            end,
            v2
        )
        u185 = React.useRef(nil)
        v13, v1 = React.useState(nil)
        local v15 = v13
        u192 = v1

        useAddFriendsTileSeenImpression(if v15 == nil then nil else if v14 == nil then nil else if not (v15.startIndex <= v14) then nil else if not (v14 <= v15.endIndex) then nil else v14)
    end

    v2 = {numColumns}
    React.useEffect(
        function() -- Line: 193; upvalues: numColumns (val), u31 (val), u27 (val), u35 (val)
            if numColumns ~= u31.current then
                u31.current = numColumns
                u27.current = false

                if u35.current then
                    pcall(task.cancel, u35.current)
                end

                u35.current = task.delay(
                    0.2,
                    function() -- Line: 202; upvalues: u27 (upval), u35 (upval)
                        u27.current = true
                        u35.current = nil
                    end
                )
            end
        end,
        v2
    )

    React.useEffect(
        function() -- Line: 209; upvalues: u35 (val)
            return function() -- Line: 210; upvalues: u35 (upval)
                if u35.current then
                    pcall(task.cancel, u35.current)
                end
            end
        end,
        {}
    )

    local XSMALL_TILE_TEXT_HEIGHT = if not FFlagSocialCarouselXSmallTileText then
        Constants.TILE_TEXT_HEIGHT
    else
        if not v8 then Constants.TILE_TEXT_HEIGHT else Constants.XSMALL_TILE_TEXT_HEIGHT
    v1 = React.useCallback(
        function(a1) -- Line: 221; upvalues: u72 (upval), XSMALL_TILE_TEXT_HEIGHT (val), u6 (val); types: a1: number
            return a1
                + (if not u72 then
                    XSMALL_TILE_TEXT_HEIGHT
                else
                    XSMALL_TILE_TEXT_HEIGHT * u6.Config.UI.Scale)
        end,
        {
            if not FFlagSocialCarouselXSmallTileText then nil else XSMALL_TILE_TEXT_HEIGHT,
            if not FFlagSocialCarouselXSmallTileText then
                nil
            else
                if not u6 then nil else u6.Config.UI.Scale,
        }
    )
    local selectionOrderBase = u8.selectionOrderBase
    local isLoading = FFlagSocialCarouselShowLoadingSkeleton and u8.isLoading
    local scrollContext = nil
    local activeByIndex = nil
    local isPaused = false
    local onMarqueeFinished = nil
    local onManualMarqueeStart = nil
    local onManualMarqueeEnd = nil
    local marqueeRunId = nil
    local handsOff = false
    local desktopEnabled = false
    local consoleEnabled = false
    local u489 = false

    if FFlagSocialCarouselInGameTitleMarquee then
        local v16 = u8.source == Constants.ANALYTICS.SRC.HOMEPAGE_FRIENDS_CAROUSEL
        v3 = useCarouselMarquee(
            u19,
            u8.tiles,
            if not FFlagSocialCarouselBuildPresence then u8.openGameJoinCardUserId else u8.openGameJoinCardUserId or u8.openBuildCardUserId,
            {
                defaultSkeletonCount = 5,
                appCompositionEnabled = appCompositionEnabled,
                itemsPerRow = numColumns,
                showSkeleton = isLoading,
                isColdStartLayoutReady = v11,
                containerFrame = u14,
                gutter = v9.gutter,
                carouselPeek = v9.carouselPeek,
                columnGap = v7.columnGap,
                sideMargin = v7.sideMargin,
                fractionalItemAmount = v7.fractionalItemAmount,
                maxTilesToShow = v7.maxTilesToShow,
            },
            u8.joinPopoverUserIdRef,
            u8.joinSheetUserIdRef,
            u8.source,
            v16
        )
        activeByIndex = v3.activeByIndex
        isPaused = v3.isPaused
        onMarqueeFinished = v3.onMarqueeFinished
        onManualMarqueeStart = v3.onManualMarqueeStart
        onManualMarqueeEnd = v3.onManualMarqueeEnd
        marqueeRunId = v3.marqueeRunId
        handsOff = v3.handsOff
        desktopEnabled = v3.desktopEnabled
        consoleEnabled = v3.consoleEnabled
        u489 = v3.marqueeShortTitlesEnabled == true
        scrollContext = v3.scrollContext
    end

    if not FFlagSocialCarouselXXSmallTiles then
        u507 = nil
    else
        u507 = v8

        if u507 then
            u507 = appCompositionEnabled == true
        end
    end

    local useCallback_3 = React.useCallback
    local v17 = {}
    local onTileContentChanged = a1.onTileContentChanged
    local source = u8.source
    local sortAnalyticsData = u8.sortAnalyticsData
    v17[1] = selectionOrderBase
    v17[2] = u507
    v17[3] = onTileContentChanged
    v17[4] = source
    v17[5] = sortAnalyticsData
    v17[6] = if not FFlagShowRequestsInCarouselForAllUsers then nil else u10
    v17[7] = if not FFlagSocialCarouselInGameTitleMarquee then nil else activeByIndex
    v17[8] = if not FFlagSocialCarouselInGameTitleMarquee then nil else isPaused
    v17[9] = if not FFlagSocialCarouselInGameTitleMarquee then nil else onMarqueeFinished
    v17[10] = if not FFlagSocialCarouselInGameTitleMarquee then nil else marqueeRunId
    v17[11] = if not FFlagSocialCarouselInGameTitleMarquee then nil else onManualMarqueeStart
    v17[12] = if not FFlagSocialCarouselInGameTitleMarquee then nil else onManualMarqueeEnd
    v17[13] = if not FFlagSocialCarouselInGameTitleMarquee then nil else handsOff
    v17[14] = if not FFlagSocialCarouselInGameTitleMarquee then nil else desktopEnabled
    v17[15] = if not FFlagSocialCarouselInGameTitleMarquee then nil else consoleEnabled
    v17[16] = if not FFlagSocialCarouselInGameTitleMarquee then nil else u489
    v3 = useCallback_3(
        function(a1_2, a2, a3)
            -- Line: 289
            -- upvalues: selectionOrderBase (val), FFlagSocialCarouselInGameTitleMarquee (upval), activeByIndex (ref)
            -- upvalues: isPaused (ref), marqueeRunId (ref), onMarqueeFinished (ref), onManualMarqueeStart (ref)
            -- upvalues: onManualMarqueeEnd (ref), handsOff (ref), desktopEnabled (ref), consoleEnabled (ref)
            -- upvalues: u489 (ref), Tile (upval), TileComponents (upval)
            -- upvalues: FFlagShowRequestsInCarouselForAllUsers (upval), u23 (val), u10 (val), a1 (val), u507 (val)
            -- upvalues: u123 (upval), u8 (val), React (upval)
            local v1, v2, v3
            local v4 = nil
            local v5 = nil
            local v6 = nil
            local v7 = nil
            local v8 = nil
            local v9 = nil
            local v10 = nil

            if FFlagSocialCarouselInGameTitleMarquee then
                local v11, v12, v13, v14
                local v15 = activeByIndex
                local v16 = consoleEnabled
                local v17 = u489

                if a1_2.tileType ~= Tile.Friend then
                    v1 = nil
                    v2 = nil
                    v11 = nil
                    v3 = nil
                    v12 = nil
                    v13 = nil
                    v14 = nil
                elseif v15 ~= nil then
                    local v18 = if v15[a2] == true then
                        if not isPaused then "Playing" else "Paused"
                    else
                        "Idle"
                    local v19 = desktopEnabled or v16
                    v1 = v18
                    v2 = if not handsOff then nil else onMarqueeFinished
                    v11 = marqueeRunId
                    v3 = if not v19 then nil else onManualMarqueeStart
                    v12 = if not v19 then nil else onManualMarqueeEnd
                    v13 = if not v16 then nil else true
                    v14 = v17
                else
                    v1 = nil
                    v2 = nil
                    v11 = nil
                    v3 = nil
                    v12 = nil
                    v13 = nil
                    v14 = nil
                end

                v4 = v1
                v5 = v2
                v6 = v11
                v7 = v3
                v8 = v12
                v9 = v13
                v10 = v14
            end

            v1 = TileComponents[a1_2.tileType](
                a1_2,
                a2,
                a3,
                if not selectionOrderBase then nil else selectionOrderBase + a2,
                function(a1_3, a2, a3)
                    -- Line: 321
                    -- upvalues: FFlagShowRequestsInCarouselForAllUsers (upval), u23 (upval), u10 (upval), a1 (upval)
                    -- upvalues: a1_2 (val)
                    -- types: a1_3: string, a2: number
                    if FFlagShowRequestsInCarouselForAllUsers and a3 then
                        local current = u23.current

                        if current.startIndex <= a2 and a2 <= current.endIndex then
                            u10.addTileToCollection(a1_3, a2, a3)
                        end
                    end

                    if a1.onTileContentChanged then
                        local v1 = if not FFlagShowRequestsInCarouselForAllUsers then
                            a1_2
                        else
                            if not a3 then a1_2 else a3
                        a1.onTileContentChanged(a1_3, a2, v1)
                    end
                end,
                u507,
                v4,
                v5,
                v6,
                v7,
                v8,
                v9,
                v10
            )
            v2 = u123[a1_2.tileType]

            if v2 then
                local sortAnalyticsData = u8.sortAnalyticsData
                v3 = u8.source or "carousel"
                local sortIndex = if not sortAnalyticsData then 1 else sortAnalyticsData.sortIndex
                v1 = React.cloneElement(
                    v1,
                    {
                        testId = ("--social-social-carousel-view-%*-%*-%*-%*"):format(v2, v3, sortIndex, a2),
                    }
                )
            end

            return v1, a1_2.tileType
        end,
        v17
    )
    local useCallback_4 = React.useCallback
    local v18 = {
        a1.onViewableItemsChanged,
        u8.tiles,
        u8.unifiedLogging,
        u14,
        u19,
        numColumns,
        u10,
        u192,
        u185,
    }
    local v19 = useCallback_4(
        function(a1, a2)
            -- Line: 377
            -- upvalues: FFlagSocialCarouselLogNewFriendRequestsBadge (upval), u192 (ref), u185 (ref), u8 (val)
            -- upvalues: u14 (val), u19 (val), u27 (val), numColumns (val), u23 (val), u10 (val)
            -- types: a1: number, a2: number
            if FFlagSocialCarouselLogNewFriendRequestsBadge and u192 ~= nil and u185 ~= nil then
                local current = u185.current

                if current == nil or current.startIndex ~= a1 or current.endIndex ~= a2 then
                    local v1 = {startIndex = a1, endIndex = a2}
                    u185.current = v1

                    u192(v1)
                end
            end

            if u8.unifiedLogging then
                u8.unifiedLogging.onCollectionViewabilityChanged(a1, a2)
            end

            if u8.tiles and u14 and u19.current and u27.current then
                local v2
                local current_2 = u19.current
                local AbsoluteSize = u14.AbsoluteSize
                local CanvasPosition = current_2.CanvasPosition
                local v3 = AbsoluteSize.X / numColumns
                local X = CanvasPosition.X
                local X_2 = AbsoluteSize.X
                local v4 = math.max(1, (math.floor(X / v3)) + 1)
                local v5 = math.min(#u8.tiles, (math.ceil((X + X_2) / v3)))
                u23.current = {startIndex = v4, endIndex = v5}

                for i = v4, v5 do
                    v2 = u8.tiles[i]

                    if v2 and v2.id then
                        u10.addTileToCollection(v2.id, i, v2)
                    end
                end
            end
        end,
        v18
    )
    local v20 = {numColumns}
    v17 = React.useMemo(
        function()
            -- Line: 434
            -- upvalues: FFlagSocialCarouselShowLoadingSkeleton (upval), numColumns (val), Tile (upval)
            local v1
            local v2 = {}

            if not FFlagSocialCarouselShowLoadingSkeleton then
                return v2
            end

            for i = 1, (numColumns or 5) + 1 do
                v1 = {id = "skeleton_" .. i, tileType = Tile.Skeleton}
                v2[i] = v1
            end

            return v2
        end,
        v20
    )
    local tiles_2 = if not isLoading then u8.tiles else v17
    local createElement = React.createElement
    local v21 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}
    v21.ref = if not FFlagShowRequestsInCarouselForAllUsers then nil else a1.carouselFrameRef
    local v22 = {
        UIPadding = React.createElement(
            "UIPadding",
            {PaddingLeft = UDim.new(0, 0), PaddingRight = UDim.new(0, 0)}
        ),
    }
    local createElement_3 = React.createElement
    local v23 = {
        LayoutOrder = 1,
        containerRef = v4,
        scrollingFrameRef = u19,
        onContainerSizeChanged = v12,
        title = v5.friendsLabel,
        items = if v11 then tiles_2 else u122,
        renderItem = v3,
        getItemHeight = v1,
    }
    v23.collectionItemSize = if not appCompositionEnabled then nil else CollectionItemSize.XSmall
    v23.numColumns = if not appCompositionEnabled then
        v7.numColumns
    else
        if not FFlagSocialCarouselXXSmallTiles then nil else if not v8 then nil else itemsPerRow
    v23.fractionalItemAmount = if not appCompositionEnabled then v7.fractionalItemAmount else nil
    v23.columnGap = if not appCompositionEnabled then v7.columnGap else nil
    v23.sideMargin = if not appCompositionEnabled then v7.sideMargin else nil
    v23.maxItemsToShow = v7.maxTilesToShow
    v23.thresholdFromEnd = v7.loadMoreThreshold
    v23.onViewableItemsChanged = if isLoading then nil else if v11 then v19 else nil
    v23.onChangeCanvasPosition = if not u8.unifiedLogging then
        nil
    else
        if isLoading then
            nil
        else
            if not v11 then nil else u8.unifiedLogging.onCollectionViewabilityChanged
    v23.onActivateHeader = a1.onActivateHeader
    v23.headerComponent = if not FFlagLuaAppFriendsSortHeaderByPosition then
        if u8.hideCarouselHeader then
            React.createElement(
                React.Fragment,
                nil,
                {}
            )
        else
            if not FFlagFlyoutHideFriendsHeader
                or not FlyoutSidePanelIXP.isFriendsSortHeaderHiddenInFlyoutIxp() then
                nil
            else
                React.createElement(
                    React.Fragment,
                    nil,
                    {}
                )
    else
        if not u8.hideCarouselHeader then
            nil
        else
            React.createElement(
                React.Fragment,
                nil,
                {}
            )
    v22.CollectionCarousel = createElement_3(CollectionCarousel, v23)
    v22.ScreenSizeImpressionsTracker = if not u8.unifiedLogging then
        nil
    else
        if not v11 then nil else u8.unifiedLogging.renderImpressionsTrackerComponent(u19)
    local v24 = createElement("Frame", v21, v22)

    if scrollContext == nil then
        return v24
    end

    return (React.createElement(
        MarqueeScrollContext.Provider,
        {value = scrollContext},
        {Carousel = v24}
    ))
end