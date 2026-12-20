-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCommon.MomentsCommon.Components.ScrollingGridView
-- Decompile time: 6.02 ms

local Parent = script:FindFirstAncestor("MomentsCommon").Parent
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Button = Foundation.Button
local ScrollBarVisibility = Foundation.Enums.ScrollBarVisibility
local ScrollView = Foundation.ScrollView
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local function GridItems(a1) -- Line: 24; upvalues: React (val), View (val); types: a1: table
    local createElement_3, v1, v2
    local v3 = {}

    for i, j in a1.items do
        createElement_3 = React.createElement
        v2 = {
            LayoutOrder = i,
            Size = UDim2.fromOffset(a1.itemSize.X, a1.itemSize.Y),
        }
        v1 = {Content = a1.renderItem(j, i)}
        v3[i] = (createElement_3(View, v2, v1))
    end

    return React.createElement(
        View,
        {
            tag = "auto-y size-full-0",
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = a1.LayoutOrder,
        },
        {
            UIGridLayout = React.createElement(
                "UIGridLayout",
                {
                    CellPadding = UDim2.fromOffset(a1.itemPadding.X, a1.itemPadding.Y),
                    CellSize = UDim2.fromOffset(a1.itemSize.X, a1.itemSize.Y),
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
            Children = React.createElement(React.Fragment, nil, v3),
        }
    )
end

return function(a1)
    -- Line: 79
    -- upvalues: React (val), useTokens (val), Dash (val), View (val), ScrollView (val), ScrollBarVisibility (val)
    -- upvalues: GridItems (val), Button (val), Foundation (val)
    -- types: a1: table
    local u7, u8 = React.useState(Vector2.new(0, 0))
    local u12, u13 = React.useState(0)
    local v1 = useTokens()
    local v2 = React.useCallback(
        function(a1) -- Line: 85; upvalues: u8 (val); types: a1: userdata
            u8(a1.AbsoluteSize)
        end,
        {}
    )
    local useMemo = React.useMemo
    local v3 = {u7, a1.itemConfig}
    local u27 = useMemo(
        function() -- Line: 89; upvalues: u7 (val), a1 (val)
            return (math.clamp(math.floor(u7.X / a1.itemConfig.minItemWidth), 1, a1.itemConfig.maxItemsPerRow))
        end,
        v3
    )
    local useMemo_2 = React.useMemo
    local v4 = {u7, u27, a1.aspectRatio, a1.itemConfig}
    local u36 = useMemo_2(
        function() -- Line: 97; upvalues: u7 (val), a1 (val), u27 (val)
            local v1 = u7.X - a1.itemConfig.padding * (u27 - 1)
            local v2 = math.min(v1 / u27, v1)

            return Vector2.new(math.floor(v2), (math.floor(v2 * a1.aspectRatio)))
        end,
        v4
    )
    local useMemo_3 = React.useMemo
    local v5 = {u7, u36, u27, a1.itemConfig}
    local u45 = useMemo_3(
        function() -- Line: 107; upvalues: u7 (val), u36 (val), u27 (val), a1 (val)
            if u7.Y <= 0 then
                return 0
            end

            return (math.max((math.floor(u7.Y / u36.Y)) * u27, a1.itemConfig.minItemsPerPage))
        end,
        v5
    )
    v4 = false

    if 0 < u7.X then
        v4 = 0 < u7.Y
    end

    local shouldShowShowMoreButton = a1.shouldShowShowMoreButton

    if not shouldShowShowMoreButton then
        shouldShowShowMoreButton = u12 < #a1.items
    end

    local v6 = {u7, u45, u12}
    React.useEffect(
        function() -- Line: 121; upvalues: u12 (val), u45 (val), u13 (val)
            if u12 < u45 then
                u13(u45)
            end
        end,
        v6
    )

    local useCallback_2 = React.useCallback
    v6 = {u12, u45, a1.items, a1.onShowMoreCallback}
    local v7 = useCallback_2(
        function() -- Line: 127; upvalues: u12 (val), u45 (val), a1 (val), u13 (val)
            local v1 = u12 + u45

            if #a1.items < v1 and a1.shouldShowShowMoreButton then
                a1.onShowMoreCallback()
            end

            u13(u12 + u45)
        end,
        v6
    )
    local useMemo_4 = React.useMemo
    local v8 = {a1.items, shouldShowShowMoreButton, u12}
    local v9 = useMemo_4(
        function() -- Line: 136; upvalues: shouldShowShowMoreButton (val), a1 (val), u12 (val), Dash (upval)
            if shouldShowShowMoreButton then
                return Dash.slice(a1.items, 1, (math.min(#a1.items, u12)))
            end

            return a1.items
        end,
        v8
    )

    if a1.items ~= nil and #a1.items ~= 0 then
        local createElement = React.createElement
        local v10 = {}
        local createElement_2 = React.createElement
        local v11 = {}
        local createElement_3 = React.createElement
        local v12 = {
            BorderSizePixel = 0,
            tag = "size-full",
            layout = {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, v1.Padding.Large),
            },
        }
        v12.LayoutOrder = if not a1.layoutOrder then 1 else a1.layoutOrder
        v12.scroll = {
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.fromScale(1, 0),
            ScrollingDirection = Enum.ScrollingDirection.Y,
            scrollBarVisibility = ScrollBarVisibility.None,
        }
        local v13 = {
            UIPadding = if not a1.padding then
                nil
            else
                React.createElement(
                    "UIPadding",
                    {
                        PaddingBottom = a1.padding.bottom,
                        PaddingTop = a1.padding.top,
                        PaddingLeft = a1.padding.left,
                        PaddingRight = a1.padding.right,
                    }
                ),
        }
        v13.GridView = if not (#a1.items > 0) or not v4 then
            nil
        else
            React.createElement(
                GridItems,
                {
                    LayoutOrder = 1,
                    itemPadding = Vector2.new(a1.itemConfig.padding, a1.itemConfig.padding),
                    items = v9,
                    itemsPerRow = u27,
                    itemSize = u36,
                    renderItem = a1.renderItem,
                }
            )
        v13.ShowMore = if not shouldShowShowMoreButton then
            nil
        else
            React.createElement(
                Button,
                {
                    LayoutOrder = 2,
                    onActivated = v7,
                    size = Foundation.Enums.InputSize.Small,
                    text = a1.showMoreButtonText,
                }
            )
        v11.ScrollView = createElement_3(ScrollView, v12, v13)
        v10.GridViewContainer = createElement_2(
            View,
            {tag = "size-full"},
            v11
        )

        return createElement(
            View,
            {tag = "shrink size-full", onAbsoluteSizeChanged = v2},
            v10
        )
    end

    return React.createElement(
        View,
        {tag = "shrink size-full", onAbsoluteSizeChanged = v2},
        {EmptyState = a1.renderEmptyState()}
    )
end