-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.Grid.GridOfCollectionItems
-- Decompile time: 21.14 ms

local CollectionViews = script:FindFirstAncestor("CollectionViews")
local Parent = CollectionViews.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local ArgCheck = require(Parent.ArgCheck)
local calculateRelativeColumnGap = require(CollectionViews.Grid.calculateRelativeColumnGap)
local u24 = game:DefineFastFlag("LuaAppFixCollectionGridWindowAbsoluteCanvasSize", false)
local u30 = game:DefineFastFlag("LuaAppGridReuseUnchangedTileElements2", false)
local FFlagLuaAppCollectionGridRemeasureOnMove = require(Parent.SharedFlags).FFlagLuaAppCollectionGridRemeasureOnMove
local u40 = game:DefineFastInt("LuaAppCollectionGridScrollSettleMs", 150)
local u41 = {
    maxNumRows = (1 / 0),
    numColumns = 1,
    bufferRowsBelowScreen = 4,
    bufferRowsAboveScreen = 4,
    columnGap = 0,
    sideMargin = 0,
    verticalPadding = 0,
    thresholdRowsFromBottom = 0,
}

return React.memo(function(a1)
    -- Line: 85
    -- upvalues: Cryo (val), u41 (val), React (val), u24 (val), FFlagLuaAppCollectionGridRemeasureOnMove (val)
    -- upvalues: u40 (val), u30 (val), ArgCheck (val), calculateRelativeColumnGap (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u41, a1)
    local u10 = React.useRef(nil)
    local u19 = math.min(math.ceil(#u6.items / u6.numColumns), u6.maxNumRows)
    local v1 = u6.itemSizeBinding:map(function(a1) -- Line: 93; upvalues: u19 (val), u6 (val); types: a1: userdata
        return u19 * (a1.Y + u6.verticalPadding) - u6.verticalPadding
    end)
    local u28, u29 = React.useState(-1)
    local v2, u34 = React.useState(-1)
    local u40_2, u41_2 = React.useState(u6.bufferRowsBelowScreen + u6.bufferRowsAboveScreen)
    local useEffect = React.useEffect
    local v3 = {
        u10,
        u19,
        u6.itemSizeBinding,
        u6.verticalScrollingFrameRef,
        u6.verticalPadding,
        u6.bufferRowsAboveScreen,
        u6.bufferRowsBelowScreen,
        u6.onViewableItemsChanged,
    }

    useEffect(
        function()
            -- Line: 106
            -- upvalues: u6 (val), u10 (val), u19 (val), u29 (val), u34 (val), u41_2 (val), u24 (upval)
            -- upvalues: FFlagLuaAppCollectionGridRemeasureOnMove (upval), u40 (upval)
            local u0 = {}
            local u1 = nil

            if not u6.verticalScrollingFrameRef
                or not u6.verticalScrollingFrameRef.current
                or not u10.current then
                u29(1)
                u34(u19)
                u41_2(u19)
            else
                local current = u10.current
                local current_2 = u6.verticalScrollingFrameRef.current
                local Y_3 = (u6.itemSizeBinding:getValue()).Y
                local Y = current_2.AbsolutePosition.Y
                local Y_2 = current_2.AbsoluteWindowSize.Y
                local v1 = math.max(1, Y_3 + u6.verticalPadding)
                local u33 = math.ceil(Y_2 / v1) + 1

                local function calculateOffsetOfGrid() -- Line: 124; upvalues: current (val), current_2 (val), Y (ref)
                    return current.AbsolutePosition.Y + current_2.CanvasPosition.Y - Y
                end

                local u40_2 = current.AbsolutePosition.Y + current_2.CanvasPosition.Y - Y

                local function updateRowsToRender()
                    -- Line: 131
                    -- upvalues: current_2 (val), u6 (upval), u19 (upval), u40_2 (ref), Y_2 (ref), u33 (ref)
                    -- upvalues: u29 (upval), u34 (upval)
                    local v1, v2
                    local Y = current_2.CanvasPosition.Y
                    local Y_3 = u6.itemSizeBinding:getValue().Y
                    local v3 = math.max(1, Y_3 + u6.verticalPadding)
                    local v4 = u19 * (Y_3 + u6.verticalPadding) - u6.verticalPadding
                    local v5 = u40_2 - Y
                    local v6 = u6.bufferRowsAboveScreen * v3
                    local v7 = u6.bufferRowsBelowScreen * v3

                    if Y_2 + v7 < v5 then
                        v1 = -1
                        v2 = -1
                    elseif not (v5 + v4 < -v6) then
                        local v8 = math.floor(-v5 / v3)
                        v1 = math.max(1, v8 + 1 - u6.bufferRowsAboveScreen)
                        local v9 = u33 + u6.bufferRowsBelowScreen
                        v9 = if not (v8 <= 0) then
                            v9 + math.min(v8, u6.bufferRowsAboveScreen)
                        else
                            v9 + v8
                        local v10 = math.max(1, v9)
                        v2 = math.min(u19, v1 + v10 - 1)
                    else
                        v1 = -1
                        v2 = -1
                    end

                    u29(v1)
                    u34(v2)
                end

                local function updateWindowParams()
                    -- Line: 176
                    -- upvalues: u6 (upval), Y (ref), current_2 (val), Y_2 (ref), u40_2 (ref), current (val), u33 (ref)
                    -- upvalues: u41_2 (upval), u19 (upval), updateRowsToRender (val)
                    local v1 = math.max(1, (u6.itemSizeBinding:getValue()).Y + u6.verticalPadding)
                    Y = current_2.AbsolutePosition.Y
                    Y_2 = current_2.AbsoluteWindowSize.Y
                    u40_2 = current.AbsolutePosition.Y + current_2.CanvasPosition.Y - Y
                    u33 = math.ceil(Y_2 / v1) + 1

                    u41_2((math.min(u19, u33 + u6.bufferRowsBelowScreen + u6.bufferRowsAboveScreen)))
                    updateRowsToRender()
                end

                table.insert(u0, ((current_2:GetPropertyChangedSignal("AbsolutePosition")):Connect(updateWindowParams)))
                table.insert(u0, ((current_2:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(updateWindowParams)))
                table.insert(u0, ((current_2:GetPropertyChangedSignal(if not u24 then "CanvasSize" else "AbsoluteCanvasSize")):Connect(updateWindowParams)))

                if not FFlagLuaAppCollectionGridRemeasureOnMove then
                    table.insert(u0, ((current_2:GetPropertyChangedSignal("CanvasPosition")):Connect(updateRowsToRender)))
                else
                    local onSettleTimer
                    local u84 = u40 / 1000
                    local u85 = 0

                    function onSettleTimer()
                        -- Line: 217
                        -- upvalues: u84 (val), u85 (ref), u1 (ref), onSettleTimer (val), current (val), current_2 (val)
                        -- upvalues: updateWindowParams (val)
                        local v1 = u84 - (os.clock() - u85)

                        if v1 > 0 then
                            u1 = task.delay(v1, onSettleTimer)
                            return
                        end

                        u1 = nil

                        if current.Parent and current_2.Parent then
                            updateWindowParams()
                        end
                    end

                    table.insert(
                        u0,
                        ((current_2:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
                            -- Line: 231
                            -- upvalues: u85 (ref), u1 (ref), u84 (val), onSettleTimer (val), updateRowsToRender (val)
                            u85 = os.clock()

                            if not u1 then
                                u1 = task.delay(u84, onSettleTimer)
                            end

                            updateRowsToRender()
                        end))
                    )
                end

                updateWindowParams()
            end

            return function()
                -- Line: 254
                -- upvalues: FFlagLuaAppCollectionGridRemeasureOnMove (upval), u1 (ref), u0 (val)
                if FFlagLuaAppCollectionGridRemeasureOnMove and u1 then
                    task.cancel(u1)

                    u1 = nil
                end

                for i, j in u0 do
                    j:Disconnect()
                end
            end
        end,
        v3
    )

    local u59 = math.min(v2, u19)
    local u66 = math.max(-1, (u28 - 1) * u6.numColumns + 1)
    local v4 = #u6.items
    local numColumns_3 = u6.numColumns
    local u75 = math.max(-1, (math.min(v4, u59 * numColumns_3)))
    local useEffect_2 = React.useEffect
    v4 = {u66, u75, u6.onViewableItemsChanged}

    useEffect_2(
        function() -- Line: 284; upvalues: u6 (val), u66 (val), u75 (val)
            if u6.onViewableItemsChanged then
                u6.onViewableItemsChanged(u66, u75)
            end
        end,
        v4
    )

    local u87 = React.useRef(nil)
    local useEffect_3 = React.useEffect
    local v5 = {
        u59,
        u19,
        u6.thresholdRowsFromBottom,
        u6.onReachedThresholdFromEnd,
        u6.items,
    }

    useEffect_3(
        function() -- Line: 292; upvalues: u59 (ref), u19 (val), u6 (val), u87 (val)
            local v1 = u59
            v1 = u19 - u6.thresholdRowsFromBottom <= v1 and u87.current ~= u6.items

            if v1 and u6.onReachedThresholdFromEnd then
                u6.onReachedThresholdFromEnd()

                u87.current = u6.items
            end
        end,
        v5
    )

    local u103 = if not u30 then nil else React.useRef({})

    return (React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            ref = u10,
            Size = v1:map(function(a1) -- Line: 448
                return UDim2.new(1, 0, 0, a1)
            end),
            LayoutOrder = u6.LayoutOrder,
            Position = u6.Position,
        },
        (React.useMemo(
            function()
                -- Line: 315
                -- upvalues: u28 (val), u59 (ref), u66 (val), u75 (val), u6 (val), u19 (val), u30 (upval), u103 (val)
                -- upvalues: ArgCheck (upval), React (upval), calculateRelativeColumnGap (upval), u40_2 (val)
                local v1 = {}

                if not (u28 <= 0)
                    and not (u59 < u28)
                    and not (u66 <= 0)
                    and not (u75 < u66)
                    and not (u6.numColumns <= 0) then
                    local v2 = u19 - u28

                    if not (v2 < 0) then
                        local element, keyPrefix, numColumns, renderItem, v3, v4, v5, v6, v7, v8, v9
                        ArgCheck.assert(u28 >= 1)

                        local assert_2 = ArgCheck.assert
                        local v10 = false

                        if u28 <= u59 then
                            v10 = u59 <= u19
                        end

                        assert_2(v10)

                        if u28 > 1 then
                            local u40 = u28 - 1
                            v1.Padding = React.createElement(
                                "UIPadding",
                                {
                                    PaddingTop = u6.itemSizeBinding:map(function(a1)
                                        -- Line: 337
                                        -- upvalues: u40 (val), u6 (upval)
                                        -- types: a1: userdata
                                        return UDim.new(0, u40 * (a1.Y + u6.verticalPadding))
                                    end),
                                }
                            )
                        end

                        v2 = u19 - u28 + 1
                        ArgCheck.assert(v2 >= 1)
                        ArgCheck.assert(1 <= u6.numColumns)

                        v10 = u6.numColumns - 1
                        local v11 = v2 - 1
                        local v12 = UDim2.new(1 / u6.numColumns, math.floor(-(v10 / u6.numColumns) * u6.columnGap), 1 / v2, (math.floor(-(v11 / v2) * u6.verticalPadding)))
                        local v13 = math.floor(v10 / u6.numColumns * u6.columnGap)
                            * u6.numColumns
                            - u6.columnGap * v10
                        local v14 = u6.columnGap + v13 / v10
                        local v15 = if not u6.disableRelativeGap then
                            u6.itemSizeBinding:map(function(a1)
                                -- Line: 361
                                -- upvalues: calculateRelativeColumnGap (upval), u6 (upval)
                                -- types: a1: userdata
                                return UDim2.new(calculateRelativeColumnGap(u6.numColumns, u6.columnGap, a1.X, u6.sideMargin), 0, 0, u6.verticalPadding)
                            end)
                        else
                            UDim2.new(0, v14, 0, u6.verticalPadding)
                        v1.Layout = React.createElement(
                            "UIGridLayout",
                            {
                                FillDirectionMaxCells = u6.numColumns,
                                CellPadding = v15,
                                CellSize = v12,
                                FillDirection = Enum.FillDirection.Horizontal,
                                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                VerticalAlignment = Enum.VerticalAlignment.Top,
                                SortOrder = Enum.SortOrder.LayoutOrder,
                            }
                        )

                        ArgCheck.assert(u66 >= 1)

                        local assert_6 = ArgCheck.assert
                        local v16 = false

                        if u66 <= u75 then
                            v16 = u75 <= #u6.items
                        end

                        assert_6(v16)

                        if not u30 then
                            local numColumns_2, renderItem_2, v17, v18, v19, v20, v21

                            for i = u66, u75 do
                                if i <= #u6.items then
                                    numColumns_2 = u6.numColumns
                                    v17 = math.ceil(i / numColumns_2)
                                    v18 = u6.items[i]
                                    renderItem_2 = u6.renderItem
                                    v5 = UDim2.fromScale(1, 1)
                                    v19, v3 = renderItem_2(v18, i, v5, v17)
                                    v21 = u40_2 * u6.numColumns
                                    v20 = i % v21
                                    v1[("%*%*"):format(v3, v20)] = v19
                                end
                            end

                            return v1
                        end

                        local current = u103.current
                        v16 = {}
                        local v22 = u40_2 * u6.numColumns

                        for j = u66, u75 do
                            if j <= #u6.items then
                                numColumns = u6.numColumns
                                v3 = math.ceil(j / numColumns)
                                v4 = u6.items[j]
                                v5 = j % v22
                                v6 = current[j]

                                if not v6
                                    or v6.entry ~= v4
                                    or v6.renderItem ~= u6.renderItem
                                    or v6.rowNum ~= v3
                                    or v6.keySlot ~= v5 then
                                    renderItem = u6.renderItem
                                    v9 = UDim2.fromScale(1, 1)
                                    v7, v8 = renderItem(v4, j, v9, v3)
                                    element = v7
                                    keyPrefix = v8
                                else
                                    element = v6.element
                                    keyPrefix = v6.keyPrefix
                                end

                                v7 = {
                                    entry = v4,
                                    renderItem = u6.renderItem,
                                    rowNum = v3,
                                    keySlot = v5,
                                    element = element,
                                    keyPrefix = keyPrefix,
                                }
                                v16[j] = v7
                                v1[("%*%*"):format(keyPrefix, v5)] = element
                            end
                        end

                        u103.current = v16

                        return v1
                    end
                end

                if u30 then
                    u103.current = {}
                end

                return nil
            end,
            {
                u6.columnGap,
                u6.numColumns,
                u6.itemSizeBinding,
                u28,
                u59,
                u6.items,
                u6.renderItem,
                u6.verticalPadding,
                u40_2,
                u19,
                u6.sideMargin,
                u66,
                u75,
                u6.disableRelativeGap,
            }
        ))
    ))
end)