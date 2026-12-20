-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Container.VerticalScrollView
-- Decompile time: 10.63 ms

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Parent_2 = script.Parent
local Parent_3 = script.Parent.Parent
local Parent = Parent_3.Parent.Parent
local Cryo = require(Parent.Cryo)
local Otter = require(Parent.Otter)
local Roact = require(Parent.Roact)
local t = require(Parent.t)
local Focusable = (require(Parent.RoactGamepad)).Focusable
local withStyle = require(Parent.UIBlox.Core.Style.withStyle)
local useCursorByType = require(Parent_3.SelectionCursor.useCursorByType)
local CursorType = require(Parent_3.SelectionCursor.CursorType)
local Images = require(Parent.UIBlox.App.ImageSet.Images)
local ScrollBarType = require(Parent_2.Enum.ScrollBarType)
local ScrollBar = require(script.Parent.ScrollBar)
local u62 = {frequency = 3, dampingRatio = 1.5}
local u67 = Roact.Component:extend("VerticalScrollView")
local strictInterface = t.strictInterface
local v1 = {
    size = t.optional(t.UDim2),
    position = t.optional(t.UDim2),
    layoutOrder = t.optional(t.number),
    elasticBehavior = t.optional(t.EnumItem),
    canvasSizeY = t.optional(t.UDim),
    automaticSize = t.optional(t.enum(Enum.AutomaticSize)),
    useAutomaticCanvasSize = t.optional(t.boolean),
    isGamepadFocusable = t.optional(t.boolean),
    scrollingEnabled = t.optional(t.boolean),
    selectable = t.optional(t.boolean),
}
v1[Roact.Change.CanvasPosition] = (t.optional(t.callback))
v1[Roact.Change.CanvasSize] = (t.optional(t.callback))
v1.scrollingFrameRef = t.optional(t.table)
v1.NextSelectionLeft = t.optional(t.table)
v1.NextSelectionRight = t.optional(t.table)
v1.NextSelectionUp = t.optional(t.table)
v1.NextSelectionDown = t.optional(t.table)
v1[Roact.Children] = (t.optional(t.table))
v1.scrollBarType = t.optional(t.string)
v1.cursor = t.table
u67.validateProps = strictInterface(v1)
u67.defaultProps = {
    useAutomaticCanvasSize = false,
    isGamepadFocusable = false,
    scrollingEnabled = true,
    size = UDim2.new(1, 0, 1, 0),
    canvasSizeY = UDim.new(2, 0),
    automaticSize = Enum.AutomaticSize.None,
    scrollBarType = ScrollBarType.Compact,
}

function u67.init(a1)
    -- Line: 90
    -- upvalues: Roact (val), Otter (val), u62 (val), UserInputService (val), RunService (val)
    a1.parentFrameRef = Roact.createRef()
    a1.mainCanvasRef = Roact.createRef()
    local v1, v2 = Roact.createBinding(0)
    a1.scrollPosition = v1
    a1.updateScroll = v2
    v1, v2 = Roact.createBinding(Vector2.new(0, 0))
    a1.mainCanvasSize = v1
    a1.updateCanvasSize = v2

    a1:setState({scrollingWithTouch = false})

    v1, v2 = Roact.createBinding(1)
    a1.scrollBarImageTransparency = v1
    a1.updateScrollBarImageTransparency = v2
    a1.scrollBarImageTransparencyMotor = Otter.createSingleMotor(0)

    a1.scrollBarImageTransparencyMotor:onStep(a1.updateScrollBarImageTransparency)

    a1.lastTimeCanvasPositionChanged = tick()
    a1.waitToHideSidebarConnection = nil

    function a1.waitToHideSidebar() -- Line: 108; upvalues: a1 (val), Otter (upval), u62 (upval)
        if 0.7 < tick() - a1.lastTimeCanvasPositionChanged then
            local v1 = u62
            a1.scrollBarImageTransparencyMotor:setGoal((Otter.spring(1, v1)))
            a1.disconnectWaitToHideSidebar()
        end
    end

    function a1.disconnectWaitToHideSidebar() -- Line: 116; upvalues: a1 (val)
        if a1.waitToHideSidebarConnection then
            a1.waitToHideSidebarConnection:Disconnect()

            a1.waitToHideSidebarConnection = nil
        end
    end

    function a1.inputBegan(a1_2, a2) -- Line: 122; upvalues: a1 (val), Otter (upval)
        if not a1.props.scrollingEnabled then
            return
        end

        if a2.UserInputType == Enum.UserInputType.MouseMovement then
            a1.disconnectWaitToHideSidebar()
            a1.scrollBarImageTransparencyMotor:setGoal((Otter.instant(0)))
        end
    end

    function a1.inputEnded(a1_2, a2) -- Line: 132; upvalues: a1 (val), Otter (upval)
        if not a1.props.scrollingEnabled then
            return
        end

        if a2.UserInputType == Enum.UserInputType.MouseMovement then
            a1.disconnectWaitToHideSidebar()
            a1.scrollBarImageTransparencyMotor:setGoal((Otter.instant(1)))
        end
    end

    function a1.canvasPosition(a1_2)
        -- Line: 142
        -- upvalues: a1 (val), UserInputService (upval), Otter (upval), RunService (upval), Roact (upval)
        a1.lastTimeCanvasPositionChanged = tick()

        if not a1.waitToHideSidebarConnection
            and (UserInputService:GetLastInputType()) == Enum.UserInputType.Touch then
            a1.scrollBarImageTransparencyMotor:setGoal((Otter.instant(0)))

            a1.waitToHideSidebarConnection = RunService.Heartbeat:Connect(a1.waitToHideSidebar)
        end

        a1.updateScroll(a1_2.CanvasPosition.Y)

        if a1.props[Roact.Change.CanvasPosition] then
            a1.props[Roact.Change.CanvasPosition](a1_2)
        end
    end

    function a1.onGamepadFocused() -- Line: 156; upvalues: a1 (val), Otter (upval)
        a1.scrollBarImageTransparencyMotor:setGoal((Otter.instant(0)))
    end

    function a1.onGamepadFocusLost() -- Line: 160; upvalues: a1 (val), Otter (upval)
        a1.scrollBarImageTransparencyMotor:setGoal((Otter.instant(1)))
    end

    function a1.getMainCanvasPosition() -- Line: 164; upvalues: a1 (val)
        return a1.scrollPosition:map(function(a1) -- Line: 165
            return Vector2.new(0, a1)
        end)
    end

    function a1.onMainCanvasSizeChange(a1_2) -- Line: 170; upvalues: a1 (val)
        a1.updateCanvasSize(a1_2.AbsoluteCanvasSize)
    end

    function a1.getMainCanvasSize() -- Line: 174; upvalues: a1 (val)
        return a1.mainCanvasSize:map(function(a1) -- Line: 175
            return UDim2.new(0, 2, 0, a1.Y)
        end)
    end

    v1, v2 = Roact.createBinding(Vector2.new(0, 0))
    a1.viewSize = v1
    a1.updateViewSize = v2
    v1, v2 = Roact.createBinding(Vector2.new(0, 0))
    a1.mainCanvasPosition = v1
    a1.updateMainCanvasPosition = v2

    function a1.onScrollBarDragging(a1_2) -- Line: 183; upvalues: a1 (val)
        a1.updateMainCanvasPosition(Vector2.new(0, a1_2))
    end

    function a1.onViewSizeChange(a1_2) -- Line: 187; upvalues: a1 (val)
        a1.updateViewSize(a1_2.AbsoluteSize)
    end

    function a1.onSelectionChanged(a1_2, a2, a3, a4) -- Line: 191; upvalues: a1 (val)
        if not a2 and a4 == nil then
            a1.onGamepadFocusLost()
            return
        end

        if not a2 and not a4:IsDescendantOf(a1_2) then
            a1.onGamepadFocusLost()
            return
        end

        a1.onGamepadFocused()
    end
end

function u67.getScrollBarStyleProps(a1, a2, a3) -- Line: 205; upvalues: ScrollBarType (val), Images (val)
    local Tokens = a2.Tokens

    if a3 == ScrollBarType.Wide then
        return {
            userInteractionEnabled = true,
            marginRight = 0,
            width = Tokens.Size.Size_400,
            handleWidth = Tokens.Size.Size_200,
            paddingStartEnd = Tokens.Size.Size_100,
        }
    end

    if a3 == ScrollBarType.Gamepad then
        return {
            userInteractionEnabled = false,
            width = Tokens.Size.Size_400,
            handleWidth = Tokens.Size.Size_200,
            handleIcon = Images["icons/controls/keys/xboxRSVertical"],
            handleIconSize = Tokens.Size.Size_900,
            handleIconColor = {
                Color = Tokens.Color.Content.Emphasis.Color3,
                Transparency = Tokens.Color.Content.Emphasis.Transparency,
            },
            paddingStartEnd = Tokens.Size.Size_600,
            marginRight = Tokens.Size.Size_600,
        }
    end

    return {
        userInteractionEnabled = false,
        marginRight = 0,
        width = Tokens.Size.Size_300,
        handleWidth = Tokens.Size.Size_50,
        paddingStartEnd = Tokens.Size.Size_100,
    }
end

function u67:renderScrollBar(a2) -- Line: 242; upvalues: Roact (val), ScrollBar (val)
    local Tokens = a2.Tokens
    local v1 = self:getScrollBarStyleProps(a2, self.props.scrollBarType)

    return Roact.createElement(
        ScrollBar,
        {
            zIndex = 2,
            userInteractionEnabled = v1.userInteractionEnabled,
            width = v1.width,
            anchorPoint = Vector2.new(1, 0),
            position = UDim2.new(1, -v1.marginRight, 0, 0),
            transparency = self.scrollBarImageTransparency,
            backgroundColor = v1.backgroundColor,
            paddingStartEnd = v1.paddingStartEnd,
            handleWidth = v1.handleWidth,
            handleColor = {
                Color = Tokens.Color.Shift.Shift_400.Color3,
                Transparency = Tokens.Color.Shift.Shift_400.Transparency,
            },
            handleCornerRadius = Tokens.Radius.Circle,
            handleIcon = v1.handleIcon,
            handleIconColor = v1.handleIconColor,
            handleIconSize = v1.handleIconSize,
            onDragging = self.onScrollBarDragging,
            viewSize = self.viewSize,
            canvasSize = self.mainCanvasSize,
            canvasPosition = self.getMainCanvasPosition(),
        }
    )
end

function u67:renderWithProviders(a2, a3, a4) -- Line: 274; upvalues: Roact (val), Focusable (val)
    local position = self.props.position
    local size = self.props.size
    local layoutOrder = self.props.layoutOrder
    local canvasSizeY = self.props.canvasSizeY
    local automaticSize = self.props.automaticSize
    local Y = self.props.useAutomaticCanvasSize and Enum.AutomaticSize.Y or nil
    local isGamepadFocusable = self.props.isGamepadFocusable
    local scrollingEnabled = self.props.scrollingEnabled
    local createElement = Roact.createElement
    local v1 = {
        BackgroundTransparency = 1,
        Position = position,
        Size = size,
        AutomaticSize = automaticSize,
        LayoutOrder = layoutOrder,
        ClipsDescendants = true,
    }
    v1[Roact.Ref] = self.parentFrameRef
    local v2 = {}
    local createElement_2 = Roact.createElement
    local ScrollingFrame = isGamepadFocusable and Focusable.ScrollingFrame or "ScrollingFrame"
    local v3 = {
        Active = false,
        AutomaticSize = automaticSize,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        ElasticBehavior = self.props.elasticBehavior,
    }
    v3.CanvasSize = UDim2.new(UDim.new(1, 0), canvasSizeY)
    v3.AutomaticCanvasSize = Y
    v3.CanvasPosition = self.mainCanvasPosition
    v3.ScrollingEnabled = scrollingEnabled
    v3.ScrollingDirection = Enum.ScrollingDirection.Y
    v3.ScrollBarImageTransparency = 1
    v3.ScrollBarThickness = 0
    v3.Selectable = self.props.selectable
    v3.SelectionImageObject = a4
    v3.onFocusGained = isGamepadFocusable and self.onGamepadFocused or nil
    v3.onFocusLost = isGamepadFocusable and self.onGamepadFocusLost or nil
    v3.NextSelectionLeft = self.props.NextSelectionLeft
    v3.NextSelectionRight = self.props.NextSelectionRight
    v3.NextSelectionUp = self.props.NextSelectionUp
    v3.NextSelectionDown = self.props.NextSelectionDown
    v3[Roact.Event.InputBegan] = self.inputBegan
    v3[Roact.Event.InputEnded] = self.inputEnded
    v3[Roact.Change.CanvasPosition] = self.canvasPosition
    v3[Roact.Change.AbsoluteCanvasSize] = self.onMainCanvasSizeChange
    v3[Roact.Change.CanvasSize] = self.props[Roact.Change.CanvasSize]
    v3[Roact.Ref] = self.props.scrollingFrameRef
    v3[Roact.Change.AbsoluteSize] = self.onViewSizeChange
    local SelectionChanged = Roact.Event.SelectionChanged
    v3[SelectionChanged] = if not isGamepadFocusable then nil else self.onSelectionChanged
    v2.MainCanvas = createElement_2(ScrollingFrame, v3, self.props[Roact.Children])
    v2.ScrollBar = self:renderScrollBar(a2)

    return createElement("Frame", v1, v2)
end

function u67.render(a1) -- Line: 345; upvalues: withStyle (val)
    return withStyle(function(a1_2) -- Line: 346; upvalues: a1 (val)
        return a1:renderWithProviders(a1_2, nil, a1.props.cursor)
    end)
end

function u67.willUnmount(a1) -- Line: 351
    a1.disconnectWaitToHideSidebar()
end

return Roact.forwardRef(function(a1, a2)
    -- Line: 355
    -- upvalues: useCursorByType (val), CursorType (val), Roact (val), u67 (val), Cryo (val)
    return Roact.createElement(
        u67,
        Cryo.Dictionary.join(
            a1,
            {scrollingFrameRef = a2, cursor = useCursorByType(CursorType.RoundedRect)}
        )
    )
end)