-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Components.ScrollingGridView
-- Decompile time: 10.01 ms

local Parent = script:FindFirstAncestor("MomentsCommon").Parent
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Button = Foundation.Button
local ScrollBarVisibility = Foundation.Enums.ScrollBarVisibility
local ScrollView = Foundation.ScrollView
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local function GridItems(a1) -- Line: 33; upvalues: React (val), View (val); types: a1: table
    local createElement_3, v1, v2
    local v3 = {}

    for i, j in a1.items do
        createElement_3 = React.createElement
        v2 = {
            key = i,
            LayoutOrder = i,
            Size = UDim2.fromOffset(a1.itemSize.X, a1.itemSize.Y),
        }
        v1 = {Content = a1.renderItem(j, i)}
        v3[i] = (createElement_3(View, v2, v1))
    end

    return React.createElement(
        View,
        {
            tag = "size-full-0 auto-y",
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
    -- Line: 93
    -- upvalues: React (val), useTokens (val), Dash (val), View (val), ScrollView (val), ScrollBarVisibility (val)
    -- upvalues: GridItems (val), Button (val), Foundation (val)
    -- types: a1: table
    local u7, u8 = React.useState(Vector2.new(0, 0))
    local u12, u13 = React.useState(0)
    local v1 = useTokens()
    local v2 = React.useCallback(
        function(a1) -- Line: 99; upvalues: u8 (val); types: a1: userdata
            u8(a1.AbsoluteSize)
        end,
        {}
    )
    local useMemo = React.useMemo
    local v3 = {u7, a1.itemConfig}
    local u27 = useMemo(
        function() -- Line: 103; upvalues: u7 (val), a1 (val)
            return (math.clamp(math.floor(u7.X / a1.itemConfig.minItemWidth), 1, a1.itemConfig.maxItemsPerRow))
        end,
        v3
    )
    local useMemo_2 = React.useMemo
    local v4 = {u7, u27, a1.aspectRatio, a1.itemConfig}
    local u36 = useMemo_2(
        function() -- Line: 111; upvalues: u7 (val), a1 (val), u27 (val)
            local v1 = u7.X - a1.itemConfig.padding * (u27 - 1)
            local v2 = math.min(v1 / u27, v1)

            return Vector2.new(math.floor(v2), (math.floor(v2 * a1.aspectRatio)))
        end,
        v4
    )
    local useMemo_3 = React.useMemo
    local v5 = {u7, u36, u27, a1.itemConfig}
    local u45 = useMemo_3(
        function() -- Line: 121; upvalues: u7 (val), u36 (val), u27 (val), a1 (val)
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
        function() -- Line: 135; upvalues: u12 (val), u45 (val), u13 (val)
            if u12 < u45 then
                u13(u45)
            end
        end,
        v6
    )

    local useCallback_2 = React.useCallback
    v6 = {u12, u45, a1.items, a1.onShowMoreCallback, a1.shouldShowShowMoreButton}
    local u85 = useCallback_2(
        function() -- Line: 142; upvalues: u12 (val), u45 (val), a1 (val), u13 (val)
            local v1 = u12 + u45

            if #a1.items < v1 and a1.shouldShowShowMoreButton then
                a1.onShowMoreCallback()
            end

            u13(u12 + u45)
        end,
        v6
    )
    local useMemo_4 = React.useMemo
    local v7 = {a1.items, shouldShowShowMoreButton, u12}
    local u94 = useMemo_4(
        function() -- Line: 153; upvalues: shouldShowShowMoreButton (val), a1 (val), u12 (val), Dash (upval)
            if shouldShowShowMoreButton then
                return Dash.slice(a1.items, 1, (math.min(#a1.items, u12)))
            end

            return a1.items
        end,
        v7
    )
    local useEffect_2 = React.useEffect
    local v8 = {
        u7,
        u94,
        shouldShowShowMoreButton,
        a1.enableInfiniteScroll,
        a1.items,
        u27,
        u36,
        u85,
    }

    useEffect_2(
        function()
            -- Line: 162
            -- upvalues: a1 (val), shouldShowShowMoreButton (val), u7 (val), u36 (val), u27 (val), u12 (val), u94 (val)
            -- upvalues: u85 (val)
            if a1.enableInfiniteScroll and shouldShowShowMoreButton then
                if not (u7.Y <= 0) and not (u36.Y <= 0) and not (u27 <= 0) then
                    if #a1.items < u12 then
                        return
                    end

                    if (math.ceil(#u94 / u27)) * u36.Y <= u7.Y then
                        u85()
                    end
                end
            end
        end,
        v8
    )

    v8 = {shouldShowShowMoreButton, u85, u36}
    v6 = React.useCallback(
        function(a1)
            -- Line: 193
            -- upvalues: shouldShowShowMoreButton (val), u36 (val), u85 (val)
            -- types: a1: userdata
            if not shouldShowShowMoreButton then
                return
            end

            local v1 = a1.CanvasPosition.Y + a1.AbsoluteSize.Y

            if a1.AbsoluteCanvasSize.Y - u36.Y <= v1 then
                u85()
            end
        end,
        v8
    )

    if a1.items ~= nil and #a1.items ~= 0 then
        local createElement = React.createElement
        local v9 = {}
        local createElement_2 = React.createElement
        local v10 = {}
        local createElement_3 = React.createElement
        local v11 = {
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
        v11.LayoutOrder = if not a1.layoutOrder then 1 else a1.layoutOrder
        v11.onCanvasPositionChanged = if not a1.enableInfiniteScroll then nil else v6
        v11.scroll = {
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.fromScale(1, 0),
            ScrollingDirection = Enum.ScrollingDirection.Y,
            scrollBarVisibility = ScrollBarVisibility.None,
        }
        v11.padding = a1.padding
        local v12 = {
            GridView = if not (#a1.items > 0) or not v4 then
                nil
            else
                React.createElement(
                    GridItems,
                    {
                        LayoutOrder = 1,
                        itemPadding = Vector2.new(a1.itemConfig.padding, a1.itemConfig.padding),
                        items = u94,
                        itemsPerRow = u27,
                        itemSize = u36,
                        renderItem = a1.renderItem,
                    }
                ),
        }
        v12.ShowMore = if not shouldShowShowMoreButton or a1.enableInfiniteScroll then
            nil
        else
            React.createElement(
                Button,
                {
                    LayoutOrder = 2,
                    onActivated = u85,
                    size = Foundation.Enums.InputSize.Small,
                    text = a1.showMoreButtonText,
                }
            )
        v12.Footer = if shouldShowShowMoreButton
            or a1.footer == nil or not (u45 < #a1.items) then
            nil
        else
            React.createElement(
                View,
                {LayoutOrder = 3, tag = "size-full-0 auto-y align-x-center align-y-center"},
                {Content = a1.footer}
            )
        v10.ScrollView = createElement_3(ScrollView, v11, v12)
        v9.GridViewContainer = createElement_2(
            View,
            {tag = "size-full"},
            v10
        )

        return createElement(
            View,
            {tag = "shrink size-full", onAbsoluteSizeChanged = v2},
            v9
        )
    end

    return React.createElement(
        View,
        {tag = "shrink size-full", onAbsoluteSizeChanged = v2},
        {EmptyState = a1.renderEmptyState()}
    )
end