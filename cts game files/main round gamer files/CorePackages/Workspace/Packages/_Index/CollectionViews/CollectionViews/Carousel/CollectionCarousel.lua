-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.Carousel.CollectionCarousel
-- Decompile time: 17.64 ms

local CollectionViews = script:FindFirstAncestor("CollectionViews")
local Parent = CollectionViews.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local ArgCheck = require(Parent.ArgCheck)
local useDesignTokens = require(Parent.Style).useDesignTokens
local useTokens = require(Parent.Foundation).Hooks.useTokens
local FFlagSduiComponentsUseFoundationTokens = require(Parent.SharedFlags).FFlagSduiComponentsUseFoundationTokens
local Responsive = require(Parent.Responsive)
local useLastInput = Responsive.useLastInput
local usePreferredInput = Responsive.usePreferredInput
local useIsSpatial = Responsive.useIsSpatial
local t = require(Parent.t)
local validateProps = require(Parent.DiscoveryUtils).validateProps
local useCollectionSizeBindings = require(CollectionViews.useCollectionSizeBindings)
local useScrollButtonHandlers = require(CollectionViews.Carousel.useScrollButtonHandlers)
local useCarouselScrollingBinding = require(CollectionViews.Carousel.useCarouselScrollingBinding)
local CollectionBackgroundMural = require(CollectionViews.Carousel.CollectionBackgroundMural)
local CollectionHeader = require(CollectionViews.CollectionHeader)
local ScrollingRowOfCollectionItems = require(CollectionViews.Carousel.ScrollingRowOfCollectionItems)
local maybeForceDarkTheme = require(CollectionViews.maybeForceDarkTheme)
local CarouselScrollButtons = require(CollectionViews.Carousel.CarouselScrollButtons)

require(CollectionViews.CollectionViewTypes)

local useCollectionLayout = require(CollectionViews.CollectionLayoutStore.useCollectionLayout)
local CompositionTags = require(Parent.AppComposition).CompositionTags
local FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint = require(Parent.SharedFlags).FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint
local u220 = t.strictInterface({
    testId = t.optional(t.string),
    Position = t.optional(t.UDim2),
    LayoutOrder = t.optional(t.number),
    containerRef = t.optional(t.union(t.table, t.callback)),
    scrollingFrameRef = t.optional(t.table),
    onScrollingFrameRefCallback = t.optional(t.callback),
    numColumns = t.optional(t.number),
    fractionalItemAmount = t.optional(t.number),
    items = t.table,
    renderItem = t.callback,
    getItemHeight = t.callback,
    columnGap = t.optional(t.number),
    sideMargin = t.optional(t.number),
    backgroundMuralUrl = t.optional(t.string),
    title = t.optional(t.union(t.string, t.callback)),
    subtitle = t.optional(t.string),
    tooltipInfoText = t.optional(t.string),
    onActivateInfoIcon = t.optional(t.callback),
    tooltipSupportsVR = t.optional(t.boolean),
    tooltipSupportsTenFootUi = t.optional(t.boolean),
    onActivateHeader = t.optional(t.callback),
    onActivateSubtitle = t.optional(t.callback),
    headerButtonText = t.optional(t.string),
    onViewableItemsChanged = t.optional(t.callback),
    onContainerSizeChanged = t.optional(t.callback),
    onChangeCanvasPosition = t.optional(t.callback),
    onReachedThresholdFromEnd = t.optional(t.union(t.callback, t.table)),
    thresholdFromEnd = t.optional(t.number),
    scrollingEnabledOverride = t.optional(t.boolean),
    shouldShowScrollButtonsOverride = t.optional(t.boolean),
    hideHeaderButton = t.optional(t.boolean),
    maxItemsToShow = t.optional(t.number),
    numItemsToRenderOffScreen = t.optional(t.number),
    onScrollButtonEnter = t.optional(t.callback),
    onScrollButtonLeave = t.optional(t.callback),
    AutomaticSize = t.optional(t.enum(Enum.AutomaticSize)),
    headerComponent = t.optional(t.table),
    headerMenuItems = if not FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then
        nil
    else
        t.optional(t.table),
    collectionItemSize = t.optional(t.string),
    enableHoverOverflow = t.optional(t.boolean),
    hideSubtitleChevron = t.optional(t.boolean),
})
local u221 = {numColumns = 0, fractionalItemAmount = 0, columnGap = 0, sideMargin = 0}

local function isScrollingEnabled(a1, a2) -- Line: 224; types: a1: boolean?, a2: boolean?
    if a1 ~= nil then
        return a1
    end

    return true
end

local function areScrollButtonsEnabled(a1, a2, a3, a4, a5)
    -- Line: 233
    -- upvalues: Responsive (val)
    -- types: a1: string, a2: string, a3: boolean, a4: boolean?, a5: boolean
    if not a3 then
        return false
    end

    if a4 ~= nil then
        return a4
    end

    local v1 = true

    if a1 ~= Responsive.Input.Pointer then
        v1 = a5
    end

    return v1
end

return (React.memo(function(a1)
    -- Line: 253
    -- upvalues: validateProps (val), u220 (val), Cryo (val), u221 (val), useCollectionLayout (val), ArgCheck (val)
    -- upvalues: React (val), useLastInput (val), usePreferredInput (val), useIsSpatial (val), Responsive (val)
    -- upvalues: useCollectionSizeBindings (val), useScrollButtonHandlers (val), useCarouselScrollingBinding (val)
    -- upvalues: FFlagSduiComponentsUseFoundationTokens (val), useTokens (val), useDesignTokens (val)
    -- upvalues: ScrollingRowOfCollectionItems (val), CollectionBackgroundMural (val), maybeForceDarkTheme (val)
    -- upvalues: CollectionHeader (val), FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint (val)
    -- upvalues: CompositionTags (val), CarouselScrollButtons (val)
    -- types: a1: table
    local headerComponent, v1, v2
    validateProps(u220, a1)

    local u10 = Cryo.Dictionary.join(u221, a1)
    local sideMargin = u10.sideMargin
    local v3 = useCollectionLayout(a1.collectionItemSize)
    local numColumns = a1.numColumns or v3.itemsPerRow
    local columnGap = a1.columnGap or v3.gutter
    local v4 = if not a1.collectionItemSize then nil else v3.carouselPeek or 0

    ArgCheck.assert(numColumns >= 1)
    ArgCheck.assert(sideMargin >= 0)
    ArgCheck.assert(0 <= u10.fractionalItemAmount)
    ArgCheck.assert(columnGap >= 0)

    local u80 = React.useRef(nil)
    local useCallback = React.useCallback
    local v5 = {u10.onScrollingFrameRefCallback, u10.scrollingFrameRef}
    local v6 = useCallback(
        function(a1) -- Line: 271; upvalues: u80 (val), u10 (val); types: a1: userdata?
            u80.current = a1

            if u10.onScrollingFrameRefCallback then
                u10.onScrollingFrameRefCallback(a1)
            end

            if u10.scrollingFrameRef then
                u10.scrollingFrameRef.current = a1
            end
        end,
        v5
    )
    local v7 = useLastInput()
    v5 = usePreferredInput()
    local v8 = useIsSpatial()
    local hideHeaderButton = u10.hideHeaderButton or v5 == Responsive.Input.Directional
    local scrollingEnabledOverride = u10.scrollingEnabledOverride
    local v9 = if scrollingEnabledOverride == nil then true else scrollingEnabledOverride
    local v10 = math.min(u10.maxItemsToShow or #u10.items, #u10.items)

    if not v9 then
        v10 = math.min(numColumns, v10)
    end

    ArgCheck.assert(v10 >= 0)

    local u191, v11, v12, v13 = useCollectionSizeBindings(numColumns, columnGap, sideMargin, if not v9 then 0 else if not (numColumns < v10) then 0 else u10.fractionalItemAmount, u10.getItemHeight, u10.onContainerSizeChanged, v4)
    local shouldShowScrollButtonsOverride = u10.shouldShowScrollButtonsOverride

    if not v9 then
        v1 = false
    elseif shouldShowScrollButtonsOverride == nil then
        v1 = true

        if v7 ~= Responsive.Input.Pointer then
            v1 = v8
        end
    else
        v1 = shouldShowScrollButtonsOverride
    end

    local v14, v15, v16, v17 = useScrollButtonHandlers(u80, v10, v1, numColumns, u191, columnGap, nil)
    local u255 = useCarouselScrollingBinding(u80, u10.enableHoverOverflow == true)
    local u257 = columnGap * 0.5
    local useMemo = React.useMemo
    local v18 = {u191, u255, u257, u10.enableHoverOverflow}
    local v19 = useMemo(
        function() -- Line: 339; upvalues: u10 (val), React (upval), u191 (val), u255 (val), u257 (val)
            if not u10.enableHoverOverflow then
                return nil
            end

            return (React.joinBindings({u191, u255})):map(function(a1) -- Line: 343; upvalues: u257 (upval)
                return UDim2.new(1, if not a1[2] then -u257 * 2 else 0, 0, a1[1].Y)
            end)
        end,
        v18
    )
    local useMemo_2 = React.useMemo
    local v20 = {u255, u257, u10.enableHoverOverflow}
    local v21 = useMemo_2(
        function() -- Line: 349; upvalues: u10 (val), u255 (val), u257 (val)
            if not u10.enableHoverOverflow then
                return nil
            end

            return u255:map(function(a1) -- Line: 353; upvalues: u257 (upval)
                return UDim2.new(0, if not a1 then u257 else 0, 0, 500)
            end)
        end,
        v20
    )
    v18 = if not FFlagSduiComponentsUseFoundationTokens then useDesignTokens() else useTokens()
    local Size_400 = v18.Size.Size_400
    local Size_500 = v18.Size.Size_500
    local White_100 = v18.Color.Extended.White.White_100
    local v22 = u10.backgroundMuralUrl ~= nil
    local title = u10.title and u10.title ~= ""
    local v23 = React.createElement(
        ScrollingRowOfCollectionItems,
        {
            Position = v21,
            Size = v19,
            ScrollingEnabled = v9,
            onChangeCanvasPosition = u10.onChangeCanvasPosition,
            onScrollingFrameRefCallback = v6,
            itemSizeBinding = u191,
            items = u10.items,
            totalItemsOnCanvas = v10,
            numColumns = numColumns,
            columnGap = columnGap,
            renderItem = u10.renderItem,
            sideMargin = sideMargin,
            numItemsToRenderOffScreen = u10.numItemsToRenderOffScreen,
            onReachedThresholdFromEnd = u10.onReachedThresholdFromEnd,
            thresholdFromEnd = u10.thresholdFromEnd,
            onViewableItemsChanged = u10.onViewableItemsChanged,
            AutomaticSize = u10.AutomaticSize,
        }
    )
    local createElement_2 = React.createElement
    local v24 = {
        ref = u10.containerRef,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Position = u10.Position,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = u10.LayoutOrder,
    }
    local Tag = React.Tag
    v24[Tag] = if not u10.testId then nil else ("data-testid=%*"):format(u10.testId)
    local v25 = {}
    local v26 = u10.backgroundMuralUrl
        and React.createElement(
            CollectionBackgroundMural,
            {
                ZIndex = -1,
                backgroundMuralUrl = u10.backgroundMuralUrl,
                containerSizeBinding = v11,
            }
        )
        or nil
    v25.BackgroundMural = v26
    local createElement_4 = React.createElement
    local v27 = {
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        [React.Change.AbsoluteSize] = v12,
        ["ref"] = v13,
    }
    local v28 = {
        UIPadding = React.createElement(
            "UIPadding",
            {
                PaddingTop = if u10.backgroundMuralUrl == nil then nil else UDim.new(0, Size_500),
                PaddingLeft = if not (sideMargin > 0) then nil else UDim.new(0, sideMargin),
                PaddingRight = if not (sideMargin > 0) then nil else UDim.new(0, sideMargin),
            }
        ),
    }
    local createElement_6 = React.createElement
    local v29 = {
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
    }
    local new = UDim.new
    local v30 = 0
    v29.Padding = new(v30, if title then Size_400 else if not u10.headerComponent then 0 else Size_400)
    v28.UIListLayout = createElement_6("UIListLayout", v29)

    if not u10.headerComponent then
        local createElement_7 = React.createElement
        v2 = {
            LayoutOrder = 1,
            title = u10.title,
            subtitle = u10.subtitle,
            tooltipInfoText = u10.tooltipInfoText,
            onActivateInfoIcon = u10.onActivateInfoIcon,
            tooltipSupportsVR = u10.tooltipSupportsVR,
            tooltipSupportsTenFootUi = u10.tooltipSupportsTenFootUi,
        }
        v30 = true

        if not (#u10.items < 1) then
            v30 = hideHeaderButton or not title
        end

        v2.hideButton = v30
        v2.onActivate = u10.onActivateHeader
        v2.onActivateSubtitle = u10.onActivateSubtitle
        v2.buttonText = u10.headerButtonText
        v2.titleColor = if not v22 then nil else White_100
        v2.subtitleColor = if not v22 then nil else White_100
        v2.hideSubtitleChevron = u10.hideSubtitleChevron
        v2.menuItems = if not FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then
            nil
        else
            u10.headerMenuItems
        headerComponent = maybeForceDarkTheme(createElement_7(CollectionHeader, v2), v22)
    else
        headerComponent = u10.headerComponent
    end

    v28.CollectionHeader = headerComponent
    local createElement_8 = React.createElement
    v29 = {}
    v2 = if not u10.enableHoverOverflow then
        UDim2.new(1, 0, 0, 0)
    else
        u191:map(function(a1) -- Line: 449; types: a1: userdata
            return UDim2.new(1, 0, 0, a1.Y)
        end)
    v29.Size = v2
    v29.AutomaticSize = if u10.enableHoverOverflow then nil else Enum.AutomaticSize.Y
    v29.BackgroundTransparency = 1
    v29.BorderSizePixel = 0
    v29.LayoutOrder = 2
    local Tag_2 = React.Tag
    v29[Tag_2] = if not u10.collectionItemSize then
        nil
    else
        if u10.enableHoverOverflow then nil else CompositionTags.Utility.ClipAtMaxWidth
    v2 = {}

    if not u10.enableHoverOverflow then
        v30 = nil
    else
        local createElement_9 = React.createElement
        local v31 = {
            Size = u255:map(function(a1) -- Line: 463; upvalues: u257 (val)
                return UDim2.new(1, if not a1 then u257 * 2 else 0, 1, 1000)
            end),
            Position = u255:map(function(a1) -- Line: 471; upvalues: u257 (val)
                return UDim2.new(0, if not a1 then -u257 else 0, 0, -500)
            end),
            BackgroundTransparency = 1,
        }
        local Tag_3 = React.Tag
        v31[Tag_3] = if not u10.collectionItemSize then
            nil
        else
            CompositionTags.Utility.ClipAtMaxWidth
        v30 = createElement_9(
            "Frame",
            v31,
            {ScrollingItems = v23}
        )
    end

    v2.CarouselClip = v30
    v2.ScrollingItems = if u10.enableHoverOverflow then nil else v23
    v2.ScrollButtons = if not v1 then
        nil
    else
        React.createElement(
            CarouselScrollButtons,
            {
                ZIndex = 10,
                handleScrollLeft = v14,
                handleScrollRight = v15,
                leftScrollingEnabled = v16,
                rightScrollingEnabled = v17,
                Size = UDim2.new(1, 2 * sideMargin, 1, 0),
                Position = UDim2.new(0.5, 0, 0, 0),
                AnchorPoint = Vector2.new(0.5, 0),
                buttonOffsetFromEdge = v18.Size.Size_200,
                onScrollButtonEnter = u10.onScrollButtonEnter,
                onScrollButtonLeave = u10.onScrollButtonLeave,
            }
        )
    v28.Items = createElement_8("Frame", v29, v2)
    v25.CollectionContent = createElement_4("Frame", v27, v28)

    return createElement_2("Frame", v24, v25)
end))