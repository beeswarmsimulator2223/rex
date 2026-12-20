-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.GameCollectionGrid
-- Decompile time: 21.11 ms

local GameCollections = script:FindFirstAncestor("GameCollections")
local useControllerBarFocusNavigationBindings = require(GameCollections.GameCollectionNavigationBindings).useControllerBarFocusNavigationBindings
local useGetGameTileHeight = require(GameCollections.useGetGameTileHeight)
local useIsHoldToPlayEnabledForGames = require(GameCollections.useIsHoldToPlayEnabledForGames)
local useRenderGameCollectionItem = require(GameCollections.useRenderGameCollectionItem)
local useGameCollectionLayoutParams = require(GameCollections.useGameCollectionLayoutParams)
local useGameSortAnalytics = require(GameCollections.useGameSortAnalytics)
local GameSortImpressionsDetector = require(GameCollections.Impressions.GameSortImpressionsDetector)
local useGameSortData = require(GameCollections.useGameSortData)
local useGameSortImpressionsParams = require(GameCollections.Impressions.useGameSortImpressionsParams)
local useGameSortTooltipParams = require(GameCollections.useGameSortTooltipParams)
local WaitForPropWrapper = require(GameCollections.Impressions.WaitForPropWrapper)
local useSizeAdjustedEntries = require(GameCollections.useSizeAdjustedEntries)
local usePersonalizedRecommendationsMenuItems = require(GameCollections.usePersonalizedRecommendationsMenuItems)
local Parent = GameCollections.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local t = require(Parent.t)
local DiscoveryUtils = require(Parent.DiscoveryUtils)
local validateProps = DiscoveryUtils.validateProps
local composeRefs = DiscoveryUtils.composeRefs
local GameTile = require(Parent.GameTile)
local getGameTileCollectionItemSize = GameTile.getGameTileCollectionItemSize
local getGameTileHiddenStore = GameTile.getGameTileHiddenStore
local GameTileConstants = GameTile.GameTileConstants

require(Parent.VideoUtils)
require(Parent.AppCommonLib)

local Responsive = require(Parent.Responsive)
local usePreferredInput = Responsive.usePreferredInput
local useBreakpointXOrSmaller = Responsive.useBreakpointXOrSmaller
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy

require(Parent.Foundation)

local CollectionGrid = require(Parent.CollectionViews).CollectionGrid
local useCollectionLayout = require(Parent.CollectionViews).useCollectionLayout
local AppPage = require(Parent.RobloxAppEnums).AppPage
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local useTextSizeOffset = require(Parent.UIBlox).Core.Style.useTextSizeOffset
local HoldToPlay = require(Parent.HoldToPlay)
local HoldToPlayLauncher = HoldToPlay.HoldToPlayLauncher
local useHoldToPlayStateAndCallbacks = HoldToPlay.useHoldToPlayStateAndCallbacks

require(Parent.DiscoveryTypes)

local Cryo = require(Parent.Cryo)
require(Parent.CollectionViews)

local FFlagLuaAppEnableReportExperience = require(Parent.SharedFlags).FFlagLuaAppEnableReportExperience
local FFlagLuaAppCompositionAlways = require(Parent.SharedFlags).FFlagLuaAppCompositionAlways
local FFlagLuaAppNarrowTileHideRating = require(Parent.SharedFlags).FFlagLuaAppNarrowTileHideRating
local FFlagLuaAppNarrowTileHidePlayerCount = require(Parent.SharedFlags).FFlagLuaAppNarrowTileHidePlayerCount
local FFlagLuaAppRfyRevealRows = require(Parent.SharedFlags).FFlagLuaAppRfyRevealRows
local FFlagLuaAppSortHeaderAnchorTag = require(Parent.SharedFlags).FFlagLuaAppSortHeaderAnchorTag
local FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint = require(Parent.SharedFlags).FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint
local u155 = game:DefineFastInt("LuaAppGameGridBufferRowsBelowScreen", 2)
local u161 = game:DefineFastInt("LuaAppGameGridBufferRowsAboveScreen", 1)
local u334 = t.strictInterface({
    entries = t.optional(t.table),
    title = t.optional(t.string),
    headerComponent = t.optional(t.table),
    headerTag = if not FFlagLuaAppSortHeaderAnchorTag then nil else t.optional(t.string),
    personalizedRecommendationsSurfaceKey = if not FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then
        nil
    else
        t.optional(t.string),
    verticalScrollingFrameRef = t.table,
    gridContainerRef = t.optional(t.union(t.table, t.callback)),
    LayoutOrder = if not FFlagLuaAppRfyRevealRows then nil else t.optional(t.number),
    ZIndex = if not FFlagLuaAppRfyRevealRows then nil else t.optional(t.number),
    maxNumRows = t.optional(t.number),
    useGridTiles = t.optional(t.boolean),
    gameSortId = t.string,
    sortIndex = t.number,
    pageContext = t.string,
    scrollViewPositionChangedSignal = t.optional(t.table),
    friendFooterEnabled = t.optional(t.boolean),
    playerCountStyle = t.optional(t.string),
    isSponsoredFooterAllowed = t.optional(t.boolean),
    componentType = t.optional(t.string),
    gameTileLayoutType = t.optional(t.string),
    infoText = t.optional(t.string),
    linkPath = t.optional(t.string),
    gridSupportAllowed = t.optional(t.boolean),
    isHoverSupportEnabled = t.optional(t.boolean),
    onItemsPerRowChanged = t.optional(t.callback),
    startRow = t.optional(t.number),
    playButtonStyle = t.optional(t.string),
    sideMargin = if FFlagLuaAppCompositionAlways then nil else t.optional(t.number),
    shouldHideTileMetadata = t.optional(t.boolean),
    shouldHideTileTitle = t.optional(t.boolean),
    containedTile = t.optional(t.boolean),
    numUpdatesToDelayImpressions = t.optional(t.number),
    selectionOrderBase = t.optional(t.number),
    enableExplicitFeedback = t.optional(t.boolean),
    sponsoredUserCohort = t.optional(t.string),
    enableSponsoredFeedback = t.optional(t.boolean),
    enableReportAd = t.optional(t.boolean),
    enableReportExperience = if not FFlagLuaAppEnableReportExperience then nil else t.optional(t.boolean),
    searchParams = t.optional(t.table),
    layoutOverrides = t.optional(t.table),
    isSponsoredRatingFooterAllowed = t.optional(t.boolean),
    launchExperienceEventContextOverride = t.optional(t.string),
    appCompositionEnabled = t.optional(t.boolean),
    videoPlaybackContext = t.optional(t.table),
})

return React.memo(function(a1)
    -- Line: 173
    -- upvalues: validateProps (val), u334 (val), useAppPolicy (val), usePreferredInput (val), u155 (val), u161 (val)
    -- upvalues: Responsive (val), FFlagLuaAppCompositionAlways (val), useBreakpointXOrSmaller (val)
    -- upvalues: FFlagLuaAppNarrowTileHideRating (val), FFlagLuaAppNarrowTileHidePlayerCount (val)
    -- upvalues: getGameTileCollectionItemSize (val), React (val), composeRefs (val), useGameSortData (val), Cryo (val)
    -- upvalues: useGameCollectionLayoutParams (val), useCollectionLayout (val), useSizeAdjustedEntries (val)
    -- upvalues: useGameSortAnalytics (val), GameTile (val)
    -- upvalues: FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint (val)
    -- upvalues: usePersonalizedRecommendationsMenuItems (val), useGameSortTooltipParams (val)
    -- upvalues: useGameSortImpressionsParams (val), useIsHoldToPlayEnabledForGames (val)
    -- upvalues: useHoldToPlayStateAndCallbacks (val), useControllerBarFocusNavigationBindings (val)
    -- upvalues: useTextSizeOffset (val), GameTileConstants (val), useGetGameTileHeight (val)
    -- upvalues: getGameTileHiddenStore (val), SignalsReact (val), useRenderGameCollectionItem (val), AppPage (val)
    -- upvalues: DiscoveryAnalytics (val), FFlagLuaAppEnableReportExperience (val), GameSortImpressionsDetector (val)
    -- upvalues: CollectionGrid (val), FFlagLuaAppRfyRevealRows (val), FFlagLuaAppSortHeaderAnchorTag (val)
    -- upvalues: WaitForPropWrapper (val), HoldToPlayLauncher (val)
    -- types: a1: table
    local v1, v2, v3, v4
    validateProps(u334, a1)

    local u7 = useAppPolicy(function(a1) -- Line: 177
        return a1.useGridPageLayout()
    end)
    local v5 = usePreferredInput()
    local isHoverSupportEnabled = a1.isHoverSupportEnabled
        and u7 and v5 == Responsive.Input.Pointer
    local v6 = a1.gameTileLayoutType or "Narrow"
    local appCompositionEnabled = FFlagLuaAppCompositionAlways

    if not appCompositionEnabled then
        appCompositionEnabled = a1.appCompositionEnabled
    end

    local v7 = useBreakpointXOrSmaller(Responsive.Keys.Small)
    local v8 = appCompositionEnabled

    if v8 then
        v8 = false

        if v6 == "Narrow" then
            v8 = v7
        end
    end

    local v9 = if not FFlagLuaAppNarrowTileHideRating then nil else v8
    local v10 = if not FFlagLuaAppNarrowTileHidePlayerCount then nil else v8
    local u59, u60 = React.useState(nil)
    local v11 = React.useRef(u59)
    v11.current = u59
    local useMemo = React.useMemo
    local v12 = {a1.gridContainerRef}
    local v13 = useMemo(
        function() -- Line: 210; upvalues: composeRefs (upval), u60 (val), a1 (val)
            return (composeRefs(u60, a1.gridContainerRef))
        end,
        v12
    )
    local v14 = useGameSortData(a1.gameSortId, a1.pageContext, a1.searchParams and a1.searchParams.searchUuid)
    local useMemo_2 = React.useMemo
    local v15 = {a1.layoutOverrides, u7, a1.sideMargin}
    local u111 = useGameCollectionLayoutParams(
        v6,
        u59,
        false,
        (useMemo_2(
            function() -- Line: 221; upvalues: u7 (val), a1 (val), Cryo (upval)
                local sideMargin = if not u7 then a1.sideMargin else nil

                if not a1.layoutOverrides and not sideMargin then
                    return nil
                end

                return Cryo.Dictionary.join(
                    a1.layoutOverrides or {},
                    {
                        sideMargin = if not a1.layoutOverrides then
                            sideMargin
                        else
                            if not a1.layoutOverrides.sideMargin then
                                sideMargin
                            else
                                a1.layoutOverrides.sideMargin,
                    }
                )
            end,
            v15
        ))
    )
    local v16 = useCollectionLayout(if not appCompositionEnabled then nil else getGameTileCollectionItemSize(v6))
    local itemsPerRow = v16.itemsPerRow
    v15 = useSizeAdjustedEntries(a1.entries, if not appCompositionEnabled then u111.columnGap else v16.gutter, if not appCompositionEnabled then u111.verticalPadding else v16.verticalGap)
    local v17, v18 = useGameSortAnalytics(v14.sort, v14.isOmni, a1.sortIndex, a1.pageContext, nil, v15, if not appCompositionEnabled then u111.numColumns or 0 else itemsPerRow or 0, a1.startRow)
    local v19 = GameTile.useVideoAnalytics(v14.sort, v14.isOmni, a1.pageContext, a1.sortIndex, v15)
    local v20 = nil
    local v21 = nil

    if FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then
        v20 = usePersonalizedRecommendationsMenuItems(a1.personalizedRecommendationsSurfaceKey)
        v3 = false

        if a1.title ~= nil then
            v3 = a1.title ~= ""
        end

        v21 = v3
    end

    v3, v4 = useGameSortTooltipParams(v14.sort, v14.isOmni, a1.infoText)
    local v22, v23, v24 = useGameSortImpressionsParams(v14.sort, v14.isOmni, a1.sortIndex, a1.pageContext, a1.useGridTiles, a1.componentType, v14.gamesApiSortPageId, a1.gameSortId, a1.scrollViewPositionChangedSignal, v2, a1.startRow, v15, a1.searchParams)
    local searchUuid = if not a1.searchParams then nil else a1.searchParams.searchUuid
    local useMemo_3 = React.useMemo
    local v25 = {a1.pageContext, searchUuid, a1.gameSortId, a1.sortIndex}
    local v26 = useMemo_3(
        function() -- Line: 300; upvalues: a1 (val), searchUuid (val)
            local v1 = ("GameGrid_%*"):format(a1.pageContext)

            if searchUuid then
                v1 = v1 .. ("_%*"):format(searchUuid)
            end

            return v1 .. ("_%*_%*"):format(a1.gameSortId, a1.sortIndex)
        end,
        v25
    )
    local v27 = useIsHoldToPlayEnabledForGames()
    v25 = useHoldToPlayStateAndCallbacks()
    local u245 = useControllerBarFocusNavigationBindings(nil, if not v27 then nil else v25.holdToPlayEventHandler)
    local v28 = {u245, u59}

    React.useEffect(
        function() -- Line: 326; upvalues: u245 (val), u59 (val)
            if u245 then
                u245(u59)
            end
        end,
        v28
    )

    local v29 = a1.shouldHideTileTitle or false
    local v30 = a1.shouldHideTileMetadata or false
    v28 = a1.containedTile or false
    local v31 = useTextSizeOffset()
    local titleTextLines = GameTileConstants.TileTextLines[v6]
        and GameTileConstants.TileTextLines[v6].titleTextLines
    local v32 = useGetGameTileHeight(isHoverSupportEnabled, v6, v28, v30, v29, v31, nil, titleTextLines, if FFlagLuaAppNarrowTileHideRating then v9 or v10 else if not FFlagLuaAppNarrowTileHidePlayerCount then nil else v9 or v10)
    local v33 = getGameTileHiddenStore(a1.gameSortId)
    local v34 = SignalsReact.useSignalState(v33.getHiddenGames)
    local v35 = if not FFlagLuaAppNarrowTileHideRating then nil else v9
    local v36 = if not FFlagLuaAppNarrowTileHidePlayerCount then nil else v10
    local v37 = useRenderGameCollectionItem(if v6 ~= "Narrow" then a1.playerCountStyle else if a1.playerCountStyle then a1.playerCountStyle else GameTileConstants.PlayerCountStyleValues.Footer, a1.isSponsoredFooterAllowed, v6, a1.friendFooterEnabled, a1.pageContext == AppPage.Home, v26, isHoverSupportEnabled, v17, v18, if not a1.launchExperienceEventContextOverride then DiscoveryAnalytics.Constants.Context.ExperienceTile else a1.launchExperienceEventContextOverride, nil, nil, nil, if not v14.isOmni then nil else a1.gameSortId, nil, nil, a1.playButtonStyle, v28, v29, v30, if not v27 then nil else v25.onHoldableFocused, if not v27 then nil else v25.onHoldableUnfocused, if not v27 then nil else v25.shouldDisableHoldable, v31, titleTextLines, nil, nil, v19, nil, a1.selectionOrderBase, a1.enableExplicitFeedback, v34, v33.setGameHidden, a1.pageContext, a1.sponsoredUserCohort, a1.enableSponsoredFeedback, a1.enableReportAd, if not FFlagLuaAppEnableReportExperience then nil else a1.enableReportExperience, #v15, a1.isSponsoredRatingFooterAllowed, nil, nil, nil, v8, v35, v36, a1.videoPlaybackContext)

    if not FFlagLuaAppCompositionAlways then
        local u894 = React.useRef(0)
        local useEffect_2 = React.useEffect
        local v38 = {u111.numColumns, a1.onItemsPerRowChanged, u894, appCompositionEnabled}

        useEffect_2(
            function() -- Line: 425; upvalues: appCompositionEnabled (val), u111 (val), u894 (val), a1 (val)
                if not appCompositionEnabled and u111.numColumns ~= u894.current then
                    u894.current = u111.numColumns

                    if a1.onItemsPerRowChanged then
                        a1.onItemsPerRowChanged(u111.numColumns)
                    end
                end
            end,
            v38
        )
    end

    if not v14.gameSortDataFound then
        return nil
    end

    local createElement = React.createElement
    local v39 = {
        parentRef = v11,
        pageContext = a1.pageContext,
        impressionsTag = v26,
        scrollViewPositionChangedSignal = v23,
        sendGameImpressions = v22,
    }
    v39.dataUpdatedTimestamp = v14.gameSortContents and v14.gameSortContents.updatedTimestamp
        or nil
    local v40 = createElement(GameSortImpressionsDetector, v39)
    local createElement_2 = React.createElement
    local Fragment = React.Fragment
    local v41 = {}
    local createElement_3 = React.createElement
    local v42 = {
        hideHeaderButton = true,
        collectionItemSize = if not appCompositionEnabled then nil else v1,
    }
    v42.LayoutOrder = if not FFlagLuaAppRfyRevealRows then nil else a1.LayoutOrder
    v42.ZIndex = if not FFlagLuaAppRfyRevealRows then nil else a1.ZIndex
    v42.title = a1.title
    v42.headerMenuItems = if not FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then
        nil
    else
        if not v21 then nil else v20
    v42.subtitle = v14.sort and v14.sort.subtitle or nil
    v42.onViewableItemsChanged = v24
    v42.containerRef = v13
    v42.tooltipInfoText = v4
    v42.items = v15
    v42.onActivateInfoIcon = v3
    v42.verticalScrollingFrameRef = a1.verticalScrollingFrameRef
    v42.renderItem = v37
    v42.getItemHeight = v32
    v42.numColumns = if not appCompositionEnabled then u111.numColumns else nil
    v42.columnGap = if not appCompositionEnabled then u111.columnGap else nil
    v42.sideMargin = if not appCompositionEnabled then u111.sideMargin else nil
    v42.verticalPadding = if not appCompositionEnabled then u111.verticalPadding else nil
    v42.maxNumRows = a1.maxNumRows
    v42.bufferRowsBelowScreen = u155
    v42.bufferRowsAboveScreen = u161
    v42.headerComponent = a1.headerComponent
    v42.headerTag = if not FFlagLuaAppSortHeaderAnchorTag then nil else a1.headerTag
    v42.testId = if not a1.gameSortId then nil else ("--%*-game-collection-grid"):format(a1.gameSortId)
    v41.GameGrid = createElement_3(CollectionGrid, v42)
    v41.GameSortImpressionsDetector = React.createElement(
        WaitForPropWrapper,
        {
            waitForProp = a1.startRow,
            maxUpdatesToDelay = a1.numUpdatesToDelayImpressions,
            wrappedComponent = v40,
        }
    )
    v41.HoldToPlayLauncher = if not v27 or not v25.shouldRenderHoldToPlayLauncher then
        nil
    else
        React.createElement(
            HoldToPlayLauncher,
            {
                selectedIndex = v25.selectedIndex,
                selectedEntry = v25.selectedEntry,
                selectedNavigationUniverseId = v25.selectedNavigationUniverseId,
                holdState = v25.holdState,
                holdProgress = v25.holdProgress,
                cancelHold = v25.cancelHold,
                launchContext = DiscoveryAnalytics.Constants.Context.HoldToPlayLauncher,
                referralSource = a1.pageContext,
                reportExperienceLaunched = v18,
            }
        )

    return createElement_2(Fragment, nil, v41)
end)