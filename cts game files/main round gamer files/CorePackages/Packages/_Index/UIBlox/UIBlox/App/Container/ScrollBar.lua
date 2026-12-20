-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Container.ScrollBar
-- Decompile time: 11.28 ms

local UserInputService = game:GetService("UserInputService")
local Parent_3 = script.Parent.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)

require(Parent_3.Style.StyleTypes)

local ImageSetComponent = require(Parent.Core.ImageSet.ImageSetComponent)
require(Parent_3.ImageSet.ImagesTypes)

return function(a1)
    -- Line: 55
    -- upvalues: React (val), UserInputService (val), ImageSetComponent (val)
    -- types: a1: table
    local userInteractionEnabled = a1.userInteractionEnabled
    local width = a1.width
    local anchorPoint = a1.anchorPoint
    local position = a1.position
    local zIndex = a1.zIndex
    local transparency = a1.transparency
    local backgroundColor = a1.backgroundColor
    local paddingStartEnd = a1.paddingStartEnd
    local handleWidth = a1.handleWidth
    local handleColor = a1.handleColor
    local handleCornerRadius = a1.handleCornerRadius
    local handleIcon = a1.handleIcon
    local handleIconSize = a1.handleIconSize
    local handleIconColor = a1.handleIconColor
    local onDragging = a1.onDragging
    local viewSize = a1.viewSize
    local canvasSize = a1.canvasSize
    local canvasPosition = a1.canvasPosition
    local u22, u23 = React.useState(false)
    local u27, u28 = React.useBinding(0)
    local u32, u33 = React.useState(false)
    local u37 = React.useRef(0)
    local u41 = React.useRef(0)
    local v1 = {u28}
    local v2 = React.useCallback(
        function(a1) -- Line: 83; upvalues: u28 (val); types: a1: userdata
            u28(a1.AbsoluteSize.Y)
        end,
        v1
    )
    local v3 = {u23}
    local v4 = React.useCallback(
        function(a1) -- Line: 87; upvalues: u23 (val); types: a1: userdata
            local Parent = a1.Parent

            if Parent ~= nil
                and (math.ceil(a1.AbsoluteSize.Y)) < Parent.AbsoluteSize.Y then
                u23(true)
                return
            end

            u23(false)
        end,
        v3
    )
    local v5 = {handleWidth, viewSize, canvasSize}
    v1 = React.useMemo(
        function() -- Line: 96; upvalues: React (upval), viewSize (val), canvasSize (val), handleWidth (val)
            return (React.joinBindings({viewSize = viewSize, canvasSize = canvasSize})):map(function(a1)
                -- Line: 100
                -- upvalues: handleWidth (upval)
                return UDim2.new(0, handleWidth, math.clamp(a1.viewSize.Y / a1.canvasSize.Y, 0, 1), 0)
            end)
        end,
        v5
    )
    local v6 = {canvasSize, canvasPosition}
    v3 = React.useMemo(
        function() -- Line: 108; upvalues: React (upval), canvasPosition (val), canvasSize (val)
            return React.joinBindings({canvasPosition = canvasPosition, canvasSize = canvasSize}):map(function(a1)
                -- Line: 112
                return UDim2.fromScale(0.5, a1.canvasPosition.Y / a1.canvasSize.Y)
            end)
        end,
        v6
    )
    local v7 = {u22, userInteractionEnabled, u32, u37, u41, canvasPosition, u33}
    v5 = React.useCallback(
        function(a1, a2)
            -- Line: 120
            -- upvalues: u22 (val), userInteractionEnabled (val), u32 (val), u37 (val), u41 (val), canvasPosition (val)
            -- upvalues: u33 (val)
            -- types: a1: userdata, a2: userdata?
            if u22 and userInteractionEnabled and not u32 then
                if a2 and a2.UserInputType == Enum.UserInputType.MouseButton1 then
                    u37.current = a2.Position.Y
                    u41.current = canvasPosition:getValue().Y

                    u33(true)
                end
            end
        end,
        v7
    )
    local v8 = {
        userInteractionEnabled,
        u32,
        u37,
        u27,
        paddingStartEnd,
        viewSize,
        u41,
        canvasSize,
        onDragging,
    }
    local u94 = React.useCallback(
        function(a1)
            -- Line: 141
            -- upvalues: userInteractionEnabled (val), u32 (val), u37 (val), u27 (val), paddingStartEnd (val)
            -- upvalues: viewSize (val), u41 (val), canvasSize (val), onDragging (val)
            if userInteractionEnabled and u32 then
                if a1.UserInputType ~= Enum.UserInputType.MouseMovement then
                    return
                end

                local v1 = (a1.Position.Y - u37.current) / ((u27:getValue()) - paddingStartEnd)
                local Y = (viewSize:getValue()).Y
                local current = u41.current
                local Y_2 = canvasSize:getValue().Y

                onDragging((math.clamp(current + v1 * Y_2, 0, Y_2 - Y)))
            end
        end,
        v8
    )
    local v9 = {userInteractionEnabled, u32, u33}
    local u102 = React.useCallback(
        function(a1)
            -- Line: 172
            -- upvalues: userInteractionEnabled (val), u32 (val), u33 (val)
            -- types: a1: userdata?
            if userInteractionEnabled and u32 then
                if a1 and a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
                    return
                end

                u33(false)
            end
        end,
        v9
    )
    local v10 = {u22, u32, u94, u102}

    React.useEffect(
        function() -- Line: 184; upvalues: u22 (val), u32 (val), UserInputService (upval), u94 (val), u102 (val)
            if u22 and u32 then
                local u7 = UserInputService.InputChanged:Connect(u94)
                local u13 = UserInputService.InputEnded:Connect(u102)
                local u19 = UserInputService.WindowFocusReleased:Connect(u102)

                return function() -- Line: 193; upvalues: u7 (val), u13 (val), u19 (val)
                    u7:Disconnect()
                    u13:Disconnect()
                    u19:Disconnect()
                end
            end

            return function() -- Line: 186
            end
        end,
        v10
    )

    v8 = transparency

    if not u22 then
        v8 = 1
    elseif u32 then
        v8 = 0
    end

    local createElement = React.createElement
    local v11 = {
        Selectable = false,
        BorderSizePixel = 0,
        Size = UDim2.new(0, width, 1, 0),
        AnchorPoint = anchorPoint,
        Position = position,
        GroupTransparency = v8,
    }
    v11.BackgroundColor3 = if not backgroundColor then nil else backgroundColor.Color
    v11.BackgroundTransparency = if not backgroundColor then 1 else backgroundColor.Transparency
    v11.ZIndex = zIndex
    local v12 = {
        Padding = if not paddingStartEnd then
            nil
        else
            React.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, paddingStartEnd),
                    PaddingBottom = UDim.new(0, paddingStartEnd),
                }
            ),
    }
    local createElement_3 = React.createElement
    local v13 = {
        Selectable = false,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        [React.Change.AbsoluteSize] = v2,
    }
    local v14 = {
        TrackUICorner = if not handleCornerRadius then
            nil
        else
            React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, handleCornerRadius)}
            ),
    }
    local createElement_5 = React.createElement
    local v15 = {
        Active = u22 and userInteractionEnabled,
        Selectable = false,
        Size = v1,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = v3,
    }
    v15.BackgroundColor3 = if not handleColor then nil else handleColor.Color
    v15.BackgroundTransparency = if not handleColor then 0 else handleColor.Transparency
    v15.BorderSizePixel = 0
    v15[React.Change.AbsoluteSize] = v4
    v15[React.Event.InputBegan] = v5
    local v16 = {
        HandleUICorner = if not handleCornerRadius then
            nil
        else
            React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, handleCornerRadius)}
            ),
    }
    v16.Icon = if not handleIcon then
        nil
    else
        React.createElement(
            ImageSetComponent.Label,
            {
                Selectable = false,
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(handleIconSize, handleIconSize),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Image = handleIcon,
                ImageColor3 = if not handleIconColor then nil else handleIconColor.Color,
                ImageTransparency = if not handleIconColor then nil else handleIconColor.Transparency,
            }
        )
    v14.Handle = createElement_5("Frame", v15, v16)
    v12.Track = createElement_3("Frame", v13, v14)

    return createElement("CanvasGroup", v11, v12)
end