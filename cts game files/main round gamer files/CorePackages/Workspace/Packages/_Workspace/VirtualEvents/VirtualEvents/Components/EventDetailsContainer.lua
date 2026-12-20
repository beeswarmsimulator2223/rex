-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.EventDetailsContainer
-- Decompile time: 14.39 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local React = require(VirtualEvents.Parent.React)
local Foundation = require(VirtualEvents.Parent.Foundation)

require(VirtualEvents.Parent.GraphQLServer)

local useScreenSize = require(VirtualEvents.Parent.RobloxAppHooks).useScreenSize
local EventDetailsBody = require(VirtualEvents.Components.EventDetailsBody)
local EventActionBar = require(VirtualEvents.Components.EventActionBar)

require(VirtualEvents.Parent.VirtualEventsState)

local constants = require(VirtualEvents.constants)
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 31
    -- upvalues: useTokens (val), useScreenSize (val), React (val), EventDetailsBody (val), constants (val)
    -- upvalues: EventActionBar (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useScreenSize()
    local experienceDetails = a1.virtualEvent.experienceDetails
    local v3, u11 = React.useState(false)
    local v4, u16 = React.useState(0.99)
    local u20 = React.useRef(0)
    local useCallback = React.useCallback
    local v5 = {a1.bottomHeight}
    local u26 = useCallback(
        function() -- Line: 40; upvalues: u20 (val), a1 (val), u16 (val)
            if u20.current and a1.bottomHeight then
                if 0 < a1.bottomHeight and a1.bottomHeight < u20.current then
                    u16(1 - a1.bottomHeight / u20.current)
                end
            end
        end,
        v5
    )
    local v6 = {u26}
    local v7 = React.useCallback(
        function(a1) -- Line: 49; upvalues: u20 (val), u26 (val); types: a1: userdata
            if u20.current and u20.current ~= a1.AbsoluteSize.Y then
                u20.current = a1.AbsoluteSize.Y
                u26()
            end
        end,
        v6
    )
    local useEffect = React.useEffect
    local v8 = {a1.bottomHeight, u26}

    useEffect(
        function() -- Line: 56; upvalues: u26 (val)
            u26()
        end,
        v8
    )

    local createElement = React.createElement
    v8 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
    }

    v8[React.Event.TouchTap] = function() -- Line: 66; upvalues: u11 (val)
        u11(false)
    end

    v8[React.Event.Activated] = function() -- Line: 69; upvalues: u11 (val)
        u11(false)
    end

    local v9 = {
        Scrim = React.createElement(
            "Frame",
            {
                ZIndex = 1,
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundTransparency = if not v3 then 1 else v1.Color.Extended.Black.Black_50.Transparency,
                BackgroundColor3 = v1.Color.Extended.Black.Black_50.Color3,
            }
        ),
    }
    local createElement_3 = React.createElement
    local v10 = {
        ZIndex = 2,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 0, 1, 0),
        BackgroundTransparency = v1.Color.Extended.White.White_100.Transparency,
        BackgroundColor3 = v1.Color.Extended.White.White_100.Color3,
        BorderSizePixel = 0,
        [React.Change.AbsoluteSize] = v7,
    }
    local v11 = {
        Gradient = React.createElement(
            "UIGradient",
            {
                Rotation = 90,
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, v1.Color.Surface.Surface_100.Color3),
                    (ColorSequenceKeypoint.new(1, v1.Color.Surface.Surface_100.Color3)),
                }),
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(v4, 0),
                    (NumberSequenceKeypoint.new(1, 0)),
                }),
            }
        ),
    }
    local createElement_5 = React.createElement
    local v12 = {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        [React.Change.AbsoluteSize] = v7,
    }
    local v13 = {
        Padding = React.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, 80),
                PaddingLeft = UDim.new(0, 20),
                PaddingRight = UDim.new(0, 20),
                PaddingBottom = UDim.new(0, 20),
            }
        ),
    }
    v13.Layout = React.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Bottom,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 16),
        }
    )
    local createElement_8 = React.createElement
    local v14 = {virtualEvent = a1.virtualEvent, eventStatus = a1.eventStatus}
    v14.containerSize = Vector2.new((a1.isWideMode and constants.CONTAINER_WIDTH or v2.X) - 40, v2.Y)
    v14.isExpanded = v3
    v14.setIsExpanded = u11
    v13.EventDetailsBody = createElement_8(EventDetailsBody, v14)
    v13.Divider = React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 1),
            BackgroundColor3 = v1.Color.Common.Shimmer.Color3,
            BackgroundTransparency = v1.Color.Common.Shimmer.Transparency,
        }
    )
    v13.EventActionBar = React.createElement(
        EventActionBar,
        {
            universeId = a1.virtualEvent.universeId,
            experienceName = if not experienceDetails then "" else experienceDetails.name,
            onExperienceTileActivated = a1.onExperienceTileActivated,
            ctaProps = a1.ctaProps,
        }
    )
    v11.ContentContainer = createElement_5("Frame", v12, v13)
    v9.EventsWithGradientContainer = createElement_3("Frame", v10, v11)

    return createElement("TextButton", v8, v9)
end