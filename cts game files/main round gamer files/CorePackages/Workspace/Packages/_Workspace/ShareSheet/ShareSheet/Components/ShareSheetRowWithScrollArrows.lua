-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.ShareSheetRowWithScrollArrows
-- Decompile time: 21.12 ms

local Parent = script:FindFirstAncestor("ShareSheet").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local IconVariant = Foundation.Enums.IconVariant
local ScrollView = Foundation.ScrollView
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local Visibility = Foundation.Enums.Visibility
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 24
    -- upvalues: useTokens (val), React (val), View (val), ScrollView (val), Visibility (val)
    -- upvalues: StateLayerAffordance (val), Icon (val), IconName (val), IconSize (val), IconVariant (val)
    -- types: a1: table
    local v1 = useTokens()
    local u6 = React.useRef(nil)
    local v2, u11 = React.useState(false)
    local v3, u16 = React.useState(false)
    local v4, u21 = React.useState(false)
    local u26 = React.useCallback(
        function(a1) -- Line: 31; upvalues: u16 (val), u21 (val); types: a1: userdata
            local v1 = math.max(0, a1.AbsoluteCanvasSize.X - a1.AbsoluteWindowSize.X)
            local X_3 = a1.CanvasPosition.X

            u16(X_3 > 1)
            u21(X_3 < v1 - 1)
        end,
        {}
    )
    local v5 = {u26}
    local u32 = React.useCallback(
        function(a1) -- Line: 38; upvalues: u6 (val), u26 (val); types: a1: number
            local current = u6.current

            if current == nil then
                return
            end

            local v1 = math.max(0, current.AbsoluteCanvasSize.X - current.AbsoluteWindowSize.X)
            current.CanvasPosition = Vector2.new(math.clamp(current.CanvasPosition.X + a1 * current.AbsoluteWindowSize.X, 0, v1), current.CanvasPosition.Y)

            u26(current)
        end,
        v5
    )
    local createElement = React.createElement
    local v6 = {tag = "size-full-0 auto-y", testId = "share-sheet-row", LayoutOrder = a1.LayoutOrder}
    local v7 = {
        ScrollView = React.createElement(
            ScrollView,
            {
                tag = "size-full-0 auto-y",
                testId = "share-sheet-row-scroll-view",
                padding = {
                    left = UDim.new(0, v1.Padding.XLarge),
                    right = UDim.new(0, v1.Padding.XLarge),
                },
                scrollingFrameRef = u6,
                onCanvasPositionChanged = u26,
                onAbsoluteCanvasSizeChanged = u26,
                onAbsoluteWindowSizeChanged = u26,
                scroll = {
                    AutomaticSize = Enum.AutomaticSize.Y,
                    AutomaticCanvasSize = Enum.AutomaticSize.X,
                    CanvasSize = UDim2.fromScale(0, 0),
                    ScrollingDirection = Enum.ScrollingDirection.X,
                    scrollBarVisibility = Visibility.None,
                },
                layout = {
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                    Padding = UDim.new(0, v1.Padding.Medium),
                },
            },
            a1.children
        ),
    }
    local createElement_3 = React.createElement
    local v8 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 10,
    }

    v8[React.Event.MouseEnter] = function() -- Line: 88; upvalues: u11 (val)
        u11(true)
    end

    v8[React.Event.MouseLeave] = function() -- Line: 91; upvalues: u11 (val)
        u11(false)
    end

    v8[React.Tag] = "data-testid=share-sheet-row-scroll-controls"
    v7.ScrollControls = createElement_3(
        "Frame",
        v8,
        {
            Left = React.createElement(
                View,
                {
                    ZIndex = 11,
                    tag = "anchor-center-left size-1000 radius-circle",
                    testId = "share-sheet-row-scroll-left",
                    Position = UDim2.new(0, v1.Padding.Medium, 0.5, 0),
                    Visible = v2 and v3,
                    backgroundStyle = v1.DarkMode.OverMedia.OverMedia_100,
                    onActivated = function() -- Line: 101; upvalues: u32 (val)
                        u32(-1)
                    end,
                    stateLayer = {affordance = StateLayerAffordance.Background},
                },
                {
                    Icon = React.createElement(
                        Icon,
                        {
                            testId = "share-sheet-row-scroll-left--icon",
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5),
                            name = IconName.ChevronLargeLeft,
                            size = IconSize.Large,
                            style = v1.Color.Extended.White.White_100,
                            variant = IconVariant.Regular,
                        }
                    ),
                }
            ),
            Right = React.createElement(
                View,
                {
                    ZIndex = 11,
                    tag = "anchor-center-right size-1000 radius-circle",
                    testId = "share-sheet-row-scroll-right",
                    Position = UDim2.new(1, -v1.Padding.Medium, 0.5, 0),
                    Visible = v2 and v4,
                    backgroundStyle = v1.DarkMode.OverMedia.OverMedia_100,
                    onActivated = function() -- Line: 125; upvalues: u32 (val)
                        u32(1)
                    end,
                    stateLayer = {affordance = StateLayerAffordance.Background},
                },
                {
                    Icon = React.createElement(
                        Icon,
                        {
                            testId = "share-sheet-row-scroll-right--icon",
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5),
                            name = IconName.ChevronLargeRight,
                            size = IconSize.Large,
                            style = v1.Color.Extended.White.White_100,
                            variant = IconVariant.Regular,
                        }
                    ),
                }
            ),
        }
    )

    return createElement(View, v6, v7)
end