-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Control.HorizontalNav.ScrollingListWithArrowsAndGradient
-- Decompile time: 3.97 ms

local Parent_3 = script.Parent.Parent
local Parent = Parent_3.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local IntroScroll = require(Parent_3.HorizontalNav.IntroScroll)
local GradientFrame = require(Parent_3.HorizontalNav.GradientFrame)
local ArrowFrame = require(Parent_3.HorizontalNav.ArrowFrame)
local Utils = require(Parent_3.HorizontalNav.Utils)
local useIsMouseAndKeyboard = require(Parent.Utility.useIsMouseAndKeyboard)

return function(a1)
    -- Line: 56
    -- upvalues: useIsMouseAndKeyboard (val), React (val), Utils (val), GradientFrame (val), ArrowFrame (val)
    -- upvalues: IntroScroll (val)
    -- types: a1: table
    local listHeight = a1.listHeight
    local childWidgetIndex = a1.childWidgetIndex
    local useIntroScroll = a1.useIntroScroll
    local v1 = a1.canvasWidth or 0
    local u7 = useIsMouseAndKeyboard()
    local u11 = React.useRef(nil)
    local v2, u16 = React.useBinding(false)
    local v3, u21 = React.useBinding(false)
    local v4, u29 = React.useBinding(Vector2.new(0, 0))
    local v5 = {u11, u16, u21}
    local u37 = React.useCallback(
        function(a1_2) -- Line: 70; upvalues: u11 (val), Utils (upval), a1 (val), u7 (val), u16 (val), u21 (val)
            local v1 = u11:getValue()

            if not v1 then
                return
            end

            local v2, v3, v4 = Utils.shouldShowGradientsForScrollingFrame(a1_2)
            v1.Visible = v2 and (not a1.hideGradient or u7)
            local Left = v1:FindFirstChild("Left")
            local Right = v1:FindFirstChild("Right")

            if Left and Right then
                Left.Visible = v3
                Right.Visible = v4
            end

            u16(v3)
            u21(v4)
        end,
        v5
    )
    local v6 = {u37, u29}
    local v7 = React.useCallback(
        function(a1) -- Line: 92; upvalues: u37 (val), u29 (val)
            u37(a1)
            u29(a1.CanvasPosition)
        end,
        v6
    )

    React.useEffect(function() -- Line: 99; upvalues: a1 (val), u37 (val)
        local v1 = a1.scrollingFrameRef:getValue()

        if v1 then
            u37(v1)
        end
    end)

    local createElement = React.createElement
    local Fragment = React.Fragment
    local v8 = {
        ScrollingList = React.createElement(
            "ScrollingFrame",
            {
                ClipsDescendants = a1.clipsDescendants,
                Size = UDim2.new(1, 0, 1, 0),
                CanvasSize = UDim2.new(0, v1, 1, 0),
                CanvasPosition = v4,
                ScrollBarThickness = 0,
                BackgroundTransparency = 1,
                ElasticBehavior = Enum.ElasticBehavior.Always,
                ScrollingDirection = Enum.ScrollingDirection.X,
                ZIndex = 2,
                [React.Change.AbsoluteSize] = u37,
                [React.Change.CanvasSize] = u37,
                [React.Change.CanvasPosition] = v7,
                ["ref"] = a1.scrollingFrameRef,
            },
            a1.getScollingListContent()
        ),
    }
    v8.GradientFrame = React.createElement(
        GradientFrame,
        {ZIndex = 3, height = listHeight, frameRef = u11}
    )
    local v9 = u7
        and React.createElement(
            ArrowFrame,
            {
                ZIndex = 4,
                isVisibleLeft = v2,
                isVisibleRight = v3,
                defaultUseProps = {
                    scrollingFrameRef = a1.scrollingFrameRef,
                    buttonRefs = a1.buttonRefs,
                    buttonWidth = a1.buttonWidth,
                    padOutsideEdges = a1.padOutsideEdges,
                    numButtons = a1.numButtons,
                    buttonPadding = a1.buttonPadding,
                    updateCanvasPosition = u29,
                },
            }
        )
    v8.ArrowFrame = v9
    v9 = useIntroScroll
        and React.createElement(
            IntroScroll,
            {
                childWidgetIndex = childWidgetIndex,
                scrollingFrameRef = a1.scrollingFrameRef,
                updateCanvasPosition = u29,
            }
        )
        or nil
    v8.IntroScroll = v9

    return createElement(
        Fragment,
        {},
        v8
    )
end