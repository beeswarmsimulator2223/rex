-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CapturesCommon.CapturesCommon.Components.CaptureGridView
-- Decompile time: 7.01 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local GridView = require(Parent.UIBlox).App.Grid.GridView
local ScrollBarVisibility = Foundation.Enums.ScrollBarVisibility
local ScrollView = Foundation.ScrollView
local View = Foundation.View
local MenuButton = require(Parent_2.Components.MenuButton)

require(Parent_2.Types)

local useScreenSize = require(Parent_2.Hooks.useScreenSize)

local function getItemsPerRow(a1) -- Line: 41; types: a1: number
    return (math.clamp(math.floor(a1 / 120), 1, 4))
end

local function getGalleryItemSize(a1, a2) -- Line: 45; types: a1: number, a2: number
    local v1 = math.clamp(math.floor(a2 / 120), 1, 4)
    local v2 = a2 - 4 * (v1 - 1)
    local v3 = math.min(v2 / v1, v2)

    return Vector2.new(math.floor(v3), (math.floor(v3 * a1)))
end

local function getItemsPerPage(a1, a2, a3) -- Line: 55; types: a1: number, a2: number, a3: userdata
    if a1 <= 0 then
        return 0
    end

    local v1 = math.floor(a1 / a3.Y)

    if a1 < a3.Y * v1 + (v1 - 1) * 4 then
        v1 = v1 - 1
    end

    return (math.max(v1 * (math.clamp(math.floor(a2 / 120), 1, 4)), 8))
end

return function(a1)
    -- Line: 70
    -- upvalues: React (val), useScreenSize (val), getGalleryItemSize (val), Dash (val), View (val), ScrollView (val)
    -- upvalues: ScrollBarVisibility (val), GridView (val), MenuButton (val)
    -- types: a1: table
    local v1, u8 = React.useState(Vector2.new(0, 0))
    local u12, u13 = React.useState(0)
    local v2 = useScreenSize()
    local v3 = React.useCallback(
        function(a1) -- Line: 75; upvalues: u8 (val); types: a1: userdata
            u8(a1.AbsoluteSize)
        end,
        {}
    )
    local v4 = false

    if 0 < v1.X then
        v4 = 0 < v1.Y
    end

    local shouldShowShowMoreButton = a1.shouldShowShowMoreButton

    if shouldShowShowMoreButton then
        shouldShowShowMoreButton = u12 < #a1.captures
    end

    local u45 = math.clamp(v2.Y / v2.X, 0.42857142857142855, 1)
    local u51 = v1.Y - 12 - 40 - 36
    local u54 = v1.X - 12 - 8
    local v5 = {u45, u54}
    local u61 = React.useMemo(
        function() -- Line: 89; upvalues: getGalleryItemSize (upval), u45 (ref), u54 (val)
            return getGalleryItemSize(u45, u54)
        end,
        v5
    )
    local v6 = {u51, u54, u61}
    local u69 = React.useMemo(
        function() -- Line: 93; upvalues: u51 (val), u54 (val), u61 (val)
            if u51 <= 0 then
                return 0
            end

            local v1 = math.floor(u51 / u61.Y)

            if u51 < u61.Y * v1 + (v1 - 1) * 4 then
                v1 = v1 - 1
            end

            return (math.max(v1 * (math.clamp(math.floor(u54 / 120), 1, 4)), 8))
        end,
        v6
    )
    local v7 = {v1, u69, u12}

    React.useEffect(
        function() -- Line: 97; upvalues: u12 (val), u69 (val), u13 (val)
            if u12 < u69 then
                u13(u69)
            end
        end,
        v7
    )

    v7 = {u12, u69}
    v5 = React.useCallback(
        function() -- Line: 103; upvalues: u13 (val), u12 (val), u69 (val)
            u13(u12 + u69)
        end,
        v7
    )
    local useMemo_3 = React.useMemo
    local v8 = {a1.captures, shouldShowShowMoreButton, u12}
    v6 = useMemo_3(
        function() -- Line: 107; upvalues: shouldShowShowMoreButton (val), a1 (val), u12 (val), Dash (upval)
            if shouldShowShowMoreButton then
                return Dash.slice(a1.captures, 1, (math.min(#a1.captures, u12)))
            end

            return a1.captures
        end,
        v8
    )
    local createElement = React.createElement
    local v9 = {BorderSizePixel = 0, tag = "bg-surface-0", onAbsoluteSizeChanged = v3}
    local position = if not a1.position then UDim2.fromOffset(0, 0) else a1.position
    v9.Position = position
    local size = if not a1.size then UDim2.fromScale(1, 1) else a1.size
    v9.Size = size

    return (createElement(
        View,
        v9,
        {
            CaptureGridViewContainer = React.createElement(
                View,
                {tag = "bg-action-subtle size-full gap-xsmall col align-x-center align-y-top shrink"},
                {
                    Header = a1.header,
                    ScrollView = React.createElement(
                        ScrollView,
                        {
                            BorderSizePixel = 0,
                            tag = "auto-y size-full-0 gap-xsmall col align-x-center align-y-top shrink padding-x-xsmall",
                            LayoutOrder = if not a1.layoutOrder then 1 else a1.layoutOrder,
                            scroll = {
                                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                                CanvasSize = UDim2.fromScale(1, 0),
                                ScrollingDirection = Enum.ScrollingDirection.Y,
                                scrollBarVisibility = ScrollBarVisibility.Auto,
                            },
                        },
                        {
                            GridView = if not v4 then
                                nil
                            else
                                React.createElement(
                                    GridView,
                                    {
                                        LayoutOrder = 1,
                                        itemPadding = Vector2.new(4, 4),
                                        items = v6,
                                        itemSize = u61,
                                        renderItem = a1.renderItem,
                                    }
                                ),
                            ShowMore = if not shouldShowShowMoreButton then
                                nil
                            else
                                React.createElement(
                                    MenuButton,
                                    {
                                        buttonHeight = 40,
                                        LayoutOrder = 2,
                                        text = "Show More",
                                        onActivated = v5,
                                    }
                                ),
                        }
                    ),
                }
            ),
        }
    ))
end