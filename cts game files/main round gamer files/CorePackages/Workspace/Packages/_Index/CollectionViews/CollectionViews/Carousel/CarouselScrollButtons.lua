-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.Carousel.CarouselScrollButtons
-- Decompile time: 2.84 ms

local Parent = script:FindFirstAncestor("CollectionViews").Parent
local React = require(Parent.React)
local ReactIs = require(Parent.ReactIs)
local Foundation = require(Parent.Foundation)
local ControlState = Foundation.Enums.ControlState
local IconSize = Foundation.Enums.IconSize
local Icon = Foundation.Icon
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local function ScrollButton(a1)
    -- Line: 41
    -- upvalues: useTokens (val), React (val), ControlState (val), View (val), Icon (val), IconSize (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "size-1000 radius-circle bg-over-media-100",
            AnchorPoint = a1.AnchorPoint,
            Position = a1.Position,
            Visible = a1.Visible,
            onStateChanged = React.useCallback(
                function(a1_2) -- Line: 43; upvalues: ControlState (upval), a1 (val)
                    if a1_2 ~= ControlState.Hover and a1_2 ~= ControlState.Pressed then
                        if a1.onScrollButtonLeave then
                            a1.onScrollButtonLeave()
                        end

                        return
                    end

                    if not a1.onScrollButtonEnter then
                        return
                    end

                    a1.onScrollButtonEnter()
                end,
                {a1.onScrollButtonEnter, a1.onScrollButtonLeave}
            ),
            onActivated = a1.onActivated,
        },
        {
            Icon = React.createElement(
                Icon,
                {
                    name = a1.icon,
                    size = IconSize.Large,
                    style = (useTokens()).Color.Content.Emphasis,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                }
            ),
        }
    )
end

return function(a1) -- Line: 73; upvalues: React (val), ReactIs (val), ScrollButton (val); types: a1: table
    local v1 = a1.buttonOffsetFromEdge or 0
    local u6, u7 = React.useState(false)

    return React.createElement(
        "Frame",
        {
            AnchorPoint = a1.AnchorPoint,
            Position = a1.Position,
            Size = a1.Size,
            ZIndex = a1.ZIndex or 10,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            [React.Event.MouseEnter] = React.useCallback(
                function() -- Line: 100; upvalues: u7 (val)
                    u7(true)
                end,
                {}
            ),
            [React.Event.MouseLeave] = React.useCallback(
                function() -- Line: 103; upvalues: u7 (val)
                    u7(false)
                end,
                {}
            ),
        },
        {
            LeftScrollButton = React.createElement(
                ScrollButton,
                {
                    icon = "chevron-large-left",
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, v1, 0.5, 0),
                    Visible = if not ReactIs.isBinding(a1.leftScrollingEnabled) then
                        u6 and a1.leftScrollingEnabled
                    else
                        a1.leftScrollingEnabled:map(function(a1) -- Line: 81; upvalues: u6 (val); types: a1: boolean
                            return u6 and a1
                        end),
                    onScrollButtonEnter = a1.onScrollButtonEnter,
                    onScrollButtonLeave = a1.onScrollButtonLeave,
                    onActivated = a1.handleScrollLeft,
                }
            ),
            RightScrollButton = React.createElement(
                ScrollButton,
                {
                    icon = "chevron-large-right",
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, -v1, 0.5, 0),
                    Visible = if not ReactIs.isBinding(a1.rightScrollingEnabled) then
                        u6 and a1.rightScrollingEnabled
                    else
                        a1.rightScrollingEnabled:map(function(a1)
                            -- Line: 92
                            -- upvalues: u6 (val)
                            -- types: a1: boolean
                            return u6 and a1
                        end),
                    onScrollButtonEnter = a1.onScrollButtonEnter,
                    onScrollButtonLeave = a1.onScrollButtonLeave,
                    onActivated = a1.handleScrollRight,
                }
            ),
        }
    )
end