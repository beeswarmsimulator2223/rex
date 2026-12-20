-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.VirtualizedGrid.VirtualizedGrid
-- Decompile time: 10.24 ms

local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FlatList = (require(Parent.VirtualizedList)).FlatList
local useTokens = Foundation.Hooks.useTokens

local function getItemMetrics(a1, a2, a3) -- Line: 68; types: a1: number, a2: number, a3: table
    local v1 = math.max(a3.minimumItemsPerRow, (math.floor((a1 + a2) / (a3.minimumItemWidth + a2))))
    return {itemsPerRow = v1, itemWidth = math.floor((a1 - (v1 - 1) * a2) / v1)}
end

local function chunkIntoRows(a1, a2) -- Line: 80; types: a1: table, a2: number
    local v1 = table.create((math.ceil((math.max(#a1, 1)) / a2)))
    local v2 = #a1

    for i = 1, v2, a2 do
        table.insert(
            v1,
            {(unpack(a1, i, (math.min(i + a2 - 1, #a1))))}
        )
    end

    return v1
end

return function(a1)
    -- Line: 88
    -- upvalues: useTokens (val), React (val), chunkIntoRows (val), Foundation (val), FlatList (val)
    -- types: a1: table
    local itemsPerRow, v1
    local v2 = useTokens()
    local minItemWidth = a1.minItemWidth
    local v3 = a1.minColumns or 1
    local v4 = a1.fallbackNumColumns or 3
    local columnGap = a1.columnGap

    if not columnGap then
        columnGap = v2.Gap.Small
    end

    local rowGap = a1.rowGap

    if not rowGap then
        rowGap = v2.Gap.Small
    end

    local contentPaddingTop = a1.contentPaddingTop

    if not contentPaddingTop then
        contentPaddingTop = v2.Padding.XSmall
    end

    local contentPaddingBottom = a1.contentPaddingBottom
    local u25 = a1.ListFooterSlot ~= nil
    local v5 = v2.Padding.XSmall * 2
    local keyExtractor = a1.keyExtractor
    local v6, u38 = React.useState(a1.lastMeasuredGridWidth or 0)
    local useCallback = React.useCallback
    local v7 = {a1.onGridWidthChanged}
    local v8 = useCallback(
        function(a1_2) -- Line: 108; upvalues: u38 (val), a1 (val); types: a1_2: userdata
            local X = a1_2.AbsoluteSize.X

            if X == 0 then
                return
            end

            u38(X)

            if a1.onGridWidthChanged then
                a1.onGridWidthChanged(X)
            end
        end,
        v7
    )
    local v9 = false

    if minItemWidth ~= nil then
        v9 = v6 == 0
    end

    if minItemWidth == nil or not (v6 > 0) then
        itemsPerRow = v4
    else
        local v10 = v6 - v5
        local v11 = {minimumItemWidth = minItemWidth, minimumItemsPerRow = v3}
        v1 = math.max(v11.minimumItemsPerRow, (math.floor((v10 + columnGap) / (v11.minimumItemWidth + columnGap))))
        v7 = {
            itemsPerRow = v1,
            itemWidth = math.floor((v10 - (v1 - 1) * columnGap) / v1),
        }
        itemsPerRow = v7.itemsPerRow
    end

    local useMemo = React.useMemo
    v1 = {a1.data, itemsPerRow}
    local u104 = useMemo(
        function() -- Line: 133; upvalues: chunkIntoRows (upval), a1 (val), itemsPerRow (val)
            return (chunkIntoRows(a1.data, itemsPerRow))
        end,
        v1
    )

    return React.createElement(
        Foundation.View,
        {tag = "size-full clip", onAbsoluteSizeChanged = v8},
        {
            List = if not v9 then
                React.createElement(
                    FlatList,
                    {
                        data = u104,
                        renderItem = React.useCallback(
                            function(a1_2)
                                -- Line: 138
                                -- upvalues: itemsPerRow (val), u104 (val), keyExtractor (val), React (upval)
                                -- upvalues: Foundation (upval), a1 (val), columnGap (val), contentPaddingTop (val)
                                -- upvalues: u25 (val), contentPaddingBottom (val), rowGap (val)
                                local View_3, createElement_3, v1, v2, v3, v4
                                local item = a1_2.item
                                local index = a1_2.index
                                local v5 = (index - 1) * itemsPerRow
                                local v6 = index == #u104
                                local v7 = {}
                                local v8 = nil
                                local v9 = nil

                                for i, j in item, v8, v9 do
                                    v1 = v5 + i
                                    v2 = if not keyExtractor then
                                        ("Item%*"):format(v1)
                                    else
                                        keyExtractor(j, v1)
                                    createElement_3 = React.createElement
                                    View_3 = Foundation.View
                                    v3 = {Cell = a1.renderItem(j, v1)}
                                    v7[v2] = (createElement_3(
                                        View_3,
                                        {tag = "size-full-0 auto-y", LayoutOrder = i},
                                        v3
                                    ))
                                end

                                for k = #item + 1, itemsPerRow do
                                    v4 = ("Filler%*"):format(k)
                                    v7[v4] = (React.createElement(
                                        Foundation.View,
                                        {tag = "size-full-0", LayoutOrder = k}
                                    ))
                                end

                                local createElement_2 = React.createElement
                                local View_2 = Foundation.View
                                v9 = {
                                    tag = "row flex-x-fill size-full-0 auto-y padding-x-xsmall",
                                    layout = {
                                        FillDirection = Enum.FillDirection.Horizontal,
                                        SortOrder = Enum.SortOrder.LayoutOrder,
                                        Padding = UDim.new(0, columnGap),
                                    },
                                }
                                v4 = {}
                                local v10 = if index ~= 1 then
                                    UDim.new(0, 0)
                                else
                                    UDim.new(0, contentPaddingTop)
                                v4.top = v10
                                v10 = if not v6 then
                                    UDim.new(0, rowGap)
                                else
                                    if u25 then
                                        UDim.new(0, rowGap)
                                    else
                                        if contentPaddingBottom == nil then
                                            UDim.new(0, rowGap)
                                        else
                                            UDim.new(0, contentPaddingBottom)
                                v4.bottom = v10
                                v9.padding = v4
                                v9.LayoutOrder = index

                                return createElement_2(View_2, v9, v7)
                            end,
                            {
                                u104,
                                itemsPerRow,
                                columnGap,
                                rowGap,
                                contentPaddingTop,
                                contentPaddingBottom,
                                u25,
                                a1.renderItem,
                                keyExtractor,
                            }
                        ),
                        keyExtractor = React.useCallback(
                            function(a1, a2)
                                -- Line: 199
                                -- upvalues: keyExtractor (val), itemsPerRow (val)
                                -- types: a1: table, a2: number
                                local v1 = a1[1]

                                if v1 ~= nil and keyExtractor then
                                    return keyExtractor(v1, (a2 - 1) * itemsPerRow + 1)
                                end

                                return (("Row%*"):format(a2))
                            end,
                            {keyExtractor, itemsPerRow}
                        ),
                        ListEmptyComponent = a1.ListEmptySlot,
                        ListHeaderComponent = a1.ListHeaderSlot,
                        ListFooterComponent = if not a1.ListFooterSlot then
                            nil
                        else
                            React.createElement(
                                Foundation.View,
                                {
                                    tag = "size-full-0 auto-y",
                                    padding = {
                                        bottom = UDim.new(0, contentPaddingBottom or v2.Padding.Medium),
                                    },
                                },
                                {Footer = a1.ListFooterSlot}
                            ),
                        onEndReached = a1.onEndReached,
                        onScroll = a1.onScroll,
                        scrollEventThrottle = if not a1.onScroll then nil else 0,
                        onEndReachedThreshold = a1.onEndReachedThreshold or 2,
                        windowSize = a1.windowSize or 10,
                        initialNumToRender = a1.initialNumToRender or 8,
                        maxToRenderPerBatch = a1.maxToRenderPerBatch or 1,
                        updateCellsBatchingPeriod = a1.updateCellsBatchingPeriod or 30,
                        contentContainerStyle = {BackgroundTransparency = 1, BorderSizePixel = 0},
                        style = {
                            BackgroundTransparency = 1,
                            ScrollBarThickness = 0,
                            BorderSizePixel = 0,
                            ClipsDescendants = false,
                        },
                    }
                )
            else
                nil,
        }
    )
end