-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.MomentSearch.MomentSearchRecommendationsSwimlane
-- Decompile time: 7.58 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local CollectionViews = require(Parent.CollectionViews)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local usePreferredInput = require(Moments.Hooks.usePreferredInput)
local ScrollView = Foundation.ScrollView
local View = Foundation.View
local Enums = Foundation.Enums
local CarouselScrollButtons = CollectionViews.CarouselScrollButtons

local function updateScrollAvailability(a1) -- Line: 28; types: a1: userdata
    local v1 = math.max(0, a1.AbsoluteCanvasSize.X - a1.AbsoluteWindowSize.X)
    local v2 = 1 < a1.CanvasPosition.X
    local v3 = false

    if v1 > 1 then
        v3 = a1.CanvasPosition.X < v1 - 1
    end

    return v2, v3
end

return function(a1)
    -- Line: 35
    -- upvalues: Foundation (val), usePreferredInput (val), React (val), View (val), ScrollView (val), Enums (val)
    -- upvalues: CarouselScrollButtons (val)
    -- types: a1: table
    local v1 = Foundation.Hooks.useTokens()
    local u9 = usePreferredInput() == Enum.PreferredInput.KeyboardAndMouse
    local u13 = React.useRef(nil)
    local v2, u18 = React.useState(false)
    local v3, u23 = React.useState(false)
    local v4 = {u9}
    local u30 = React.useCallback(
        function() -- Line: 43; upvalues: u13 (val), u9 (val), u18 (val), u23 (val)
            local current = u13.current

            if u9 and current ~= nil then
                local v1 = math.max(0, current.AbsoluteCanvasSize.X - current.AbsoluteWindowSize.X)
                local v2 = 1 < current.CanvasPosition.X
                local v3 = false

                if v1 > 1 then
                    v3 = current.CanvasPosition.X < v1 - 1
                end

                u18(v2)
                u23(v3)

                return
            end

            u18(false)
            u23(false)
        end,
        v4
    )
    local v5 = {u30}
    local v6 = React.useCallback(
        function() -- Line: 55; upvalues: u13 (val), u30 (val)
            local current = u13.current

            if current == nil then
                return
            end

            current.CanvasPosition = Vector2.new(math.max(0, current.CanvasPosition.X - (math.max(1, current.AbsoluteWindowSize.X * 0.85))), current.CanvasPosition.Y)
            u30()
        end,
        v5
    )
    local v7 = {u30}
    v4 = React.useCallback(
        function() -- Line: 66; upvalues: u13 (val), u30 (val)
            local current = u13.current

            if current == nil then
                return
            end

            local v1 = math.max(1, current.AbsoluteWindowSize.X * 0.85)
            current.CanvasPosition = Vector2.new(math.min(math.max(0, current.AbsoluteCanvasSize.X - current.AbsoluteWindowSize.X), current.CanvasPosition.X + v1), current.CanvasPosition.Y)

            u30()
        end,
        v7
    )
    local useEffect = React.useEffect
    local v8 = {u30, a1.children}

    useEffect(
        function() -- Line: 80; upvalues: u30 (val)
            u30()
        end,
        v8
    )

    return React.createElement(
        View,
        {
            testId = "--moments-search-recommended-swimlane",
            LayoutOrder = a1.LayoutOrder,
            Size = UDim2.new(1, 0, 0, 200),
        },
        {
            Scroll = React.createElement(
                ScrollView,
                {
                    tag = "size-full",
                    scrollingFrameRef = u13,
                    onAbsoluteSizeChanged = function(a1) -- Line: 93; upvalues: u30 (val); types: a1: userdata
                        u30()
                    end,
                    onAbsoluteCanvasSizeChanged = function(a1) -- Line: 96; upvalues: u30 (val); types: a1: userdata
                        u30()
                    end,
                    onCanvasPositionChanged = function(a1) -- Line: 99; upvalues: u30 (val); types: a1: userdata
                        u30()
                    end,
                    layout = {
                        FillDirection = Enum.FillDirection.Horizontal,
                        Padding = a1.gap,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    },
                    scroll = {
                        AutomaticCanvasSize = Enum.AutomaticSize.X,
                        CanvasSize = UDim2.new(),
                        ScrollingDirection = Enum.ScrollingDirection.X,
                        scrollBarVisibility = Enums.Visibility.None,
                    },
                },
                a1.children
            ),
            ScrollButtons = if not u9 then
                nil
            else
                React.createElement(
                    CarouselScrollButtons,
                    {
                        ZIndex = 10,
                        handleScrollLeft = v6,
                        handleScrollRight = v4,
                        leftScrollingEnabled = v2,
                        rightScrollingEnabled = v3,
                        Size = UDim2.fromScale(1, 1),
                        buttonOffsetFromEdge = v1.Size.Size_200,
                    }
                ),
        }
    )
end