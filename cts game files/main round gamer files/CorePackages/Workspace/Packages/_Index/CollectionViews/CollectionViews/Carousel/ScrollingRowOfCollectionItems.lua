-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.Carousel.ScrollingRowOfCollectionItems
-- Decompile time: 5.90 ms

local CollectionViews = script:FindFirstAncestor("CollectionViews")
local Parent = CollectionViews.Parent
local React = require(Parent.React)
local ArgCheck = require(Parent.ArgCheck)
local useHorizontalScrolledToEndThreshold = require(CollectionViews.Carousel.useHorizontalScrolledToEndThreshold)
local useHorizontalWindowStartIndex = require(CollectionViews.Carousel.useHorizontalWindowStartIndex)
local RowOfCollectionItems = require(CollectionViews.Carousel.RowOfCollectionItems)

local function getNumToRenderWithVirtualization(a1, a2, a3) -- Line: 65; types: a1: number, a2: number, a3: number?
    if a2 == 0 then
        return 0
    end

    return (math.min(a2 + (a3 or 6), a1))
end

return React.memo(function(a1)
    -- Line: 82
    -- upvalues: React (val), useHorizontalScrolledToEndThreshold (val), ArgCheck (val)
    -- upvalues: useHorizontalWindowStartIndex (val), RowOfCollectionItems (val)
    -- types: a1: table
    local u4 = React.useRef(nil)
    local useCallback = React.useCallback
    local v1 = {a1.onScrollingFrameRefCallback}
    local v2 = useCallback(
        function(a1_2) -- Line: 85; upvalues: u4 (val), a1 (val); types: a1_2: userdata?
            u4.current = a1_2

            if a1.onScrollingFrameRefCallback then
                a1.onScrollingFrameRefCallback(a1_2)
            end
        end,
        v1
    )

    useHorizontalScrolledToEndThreshold(u4, a1.thresholdFromEnd, a1.onReachedThresholdFromEnd, a1.ScrollingEnabled)
    ArgCheck.assert(0 <= a1.totalItemsOnCanvas)
    ArgCheck.assert(1 <= a1.numColumns)
    ArgCheck.assert(0 <= a1.columnGap)

    local ScrollingEnabled = false

    if a1.numItemsToRenderOffScreen ~= -1 then
        ScrollingEnabled = a1.ScrollingEnabled

        if ScrollingEnabled then
            local totalItemsOnCanvas = a1.totalItemsOnCanvas
            ScrollingEnabled = a1.numColumns * 2 < totalItemsOnCanvas
        end
    end

    if not ScrollingEnabled then
        v1 = math.min(a1.totalItemsOnCanvas, #a1.items)
    else
        local totalItemsOnCanvas_2 = a1.totalItemsOnCanvas
        local numColumns = a1.numColumns
        local numItemsToRenderOffScreen = a1.numItemsToRenderOffScreen
        v1 = if numColumns ~= 0 then
            math.min(numColumns + (numItemsToRenderOffScreen or 6), totalItemsOnCanvas_2)
        else
            0
    end

    local u76 = math.max(a1.numColumns, a1.totalItemsOnCanvas)
    ArgCheck.assert(v1 >= 0)

    local u104 = math.min(useHorizontalWindowStartIndex(u4, a1.itemSizeBinding, a1.columnGap, ScrollingEnabled), #a1.items)
    local u113 = math.max(0, (math.min(a1.totalItemsOnCanvas, u104 + v1 - 1)))
    local assert_5 = ArgCheck.assert
    local v3 = false

    if u104 >= 0 then
        v3 = u104 <= #a1.items
    end

    assert_5(v3, (("startingIndex: %* failed check >= 0 and <= %*"):format(u104, #a1.items)))

    local assert_6 = ArgCheck.assert
    v3 = false

    if u104 <= u113 then
        v3 = u113 <= #a1.items
    end

    assert_6(v3, (("endingIndex: %* failed check >= %* and <= %*"):format(u113, u104, #a1.items)))

    local useEffect = React.useEffect
    local v4 = {u104, u113, a1.onViewableItemsChanged}

    useEffect(
        function() -- Line: 147; upvalues: a1 (val), u104 (val), u113 (val)
            if a1.onViewableItemsChanged then
                a1.onViewableItemsChanged(u104, u113)
            end
        end,
        v4
    )

    local createElement = React.createElement
    v4 = {}
    local Size = if not a1.Size then
        a1.itemSizeBinding:map(function(a1) -- Line: 156; types: a1: userdata
            return UDim2.new(1, 0, 0, a1.Y)
        end)
    else
        a1.Size
    v4.Size = Size
    v4.Position = a1.Position
    v4.LayoutOrder = a1.LayoutOrder
    v4.ScrollBarThickness = 0
    v4.BackgroundTransparency = 1
    v4.ClipsDescendants = false
    v4.CanvasSize = a1.itemSizeBinding:map(function(a1_2)
        -- Line: 164
        -- upvalues: u76 (val), a1 (val)
        -- types: a1_2: userdata
        return UDim2.new(0, math.max(0, u76 * (a1_2.X + a1.columnGap) - a1.columnGap), 0, a1_2.Y)
    end)
    local ScrollingEnabled_2 = a1.ScrollingEnabled and a1.numColumns < a1.totalItemsOnCanvas
    v4.ScrollingEnabled = ScrollingEnabled_2
    v4.ScrollingDirection = Enum.ScrollingDirection.X
    v4.ElasticBehavior = Enum.ElasticBehavior.Always
    v4.Selectable = false
    v4[React.Change.CanvasPosition] = a1.onChangeCanvasPosition
    v4.ref = v2
    v4.AutomaticSize = a1.AutomaticSize

    return createElement(
        "ScrollingFrame",
        v4,
        {
            RowOfCollectionItems = React.createElement(
                RowOfCollectionItems,
                {
                    startingIndex = u104,
                    endingIndex = u113,
                    numToRender = v1,
                    items = a1.items,
                    totalItemsOnCanvas = a1.totalItemsOnCanvas,
                    columnGap = a1.columnGap,
                    renderItem = a1.renderItem,
                    sideMargin = a1.sideMargin,
                    numItemsForSizing = u76,
                }
            ),
        }
    )
end)