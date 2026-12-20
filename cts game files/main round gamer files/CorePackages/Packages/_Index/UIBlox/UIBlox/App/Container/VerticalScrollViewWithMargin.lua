-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Container.VerticalScrollViewWithMargin
-- Decompile time: 8.43 ms

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Parent_2 = script.Parent.Parent
local Parent_3 = Parent_2.Parent
local Parent = Parent_3.Parent
local Cryo = require(Parent.Cryo)
local Otter = require(Parent.Otter)
local Roact = require(Parent.Roact)
local t = require(Parent.t)
local Focusable = (require(Parent.RoactGamepad)).Focusable
local withStyle = require(Parent.UIBlox.Core.Style.withStyle)
local useCursorByType = require(Parent_2.SelectionCursor.useCursorByType)
local CursorType = require(Parent_2.SelectionCursor.CursorType)
local getPageMargin = require(Parent_3.App.Container.getPageMargin)
local u53 = UDim.new(0, 0)
local u54 = {frequency = 3, dampingRatio = 1.5}
local u59 = Roact.Component:extend("VerticalScrollView")
local strictInterface = t.strictInterface
local v1 = {
    size = t.optional(t.UDim2),
    position = t.optional(t.UDim2),
    elasticBehavior = t.optional(t.EnumItem),
    canvasSizeY = t.optional(t.UDim),
    useAutomaticCanvasSize = t.optional(t.boolean),
    paddingHorizontal = t.optional(t.number),
    paddingTop = t.optional(t.number),
    isGamepadFocusable = t.optional(t.boolean),
    Selectable = t.optional(t.boolean),
}
v1[Roact.Change.CanvasPosition] = (t.optional(t.callback))
v1[Roact.Change.CanvasSize] = (t.optional(t.callback))
v1.scrollingFrameRef = t.optional(t.table)
v1.onSelectionChanged = t.optional(t.callback)
v1.CanvasPosition = t.optional(t.union(t.table, t.Vector2))
v1.ScrollingEnabled = t.optional(t.boolean)
v1.NextSelectionLeft = t.optional(t.table)
v1.NextSelectionRight = t.optional(t.table)
v1.NextSelectionUp = t.optional(t.table)
v1.NextSelectionDown = t.optional(t.table)
v1.cursor = t.table
v1[Roact.Children] = (t.optional(t.table))
u59.validateProps = strictInterface(v1)
u59.defaultProps = {
    useAutomaticCanvasSize = false,
    isGamepadFocusable = false,
    Selectable = true,
    size = UDim2.new(1, 0, 1, 0),
    canvasSizeY = UDim.new(2, 0),
}

function u59.init(a1)
    -- Line: 92
    -- upvalues: Roact (val), Otter (val), u54 (val), UserInputService (val), RunService (val), getPageMargin (val)
    a1:setState({scrollBarThickness = 0, scrollingWithTouch = false})

    local v1, v2 = Roact.createBinding(0)
    a1.scrollBarImageTransparency = v1
    a1.updateScrollBarImageTransparency = v2
    a1.scrollBarImageTransparencyMotor = Otter.createSingleMotor(0)

    a1.scrollBarImageTransparencyMotor:onStep(a1.updateScrollBarImageTransparency)

    a1.lastTimeCanvasPositionChanged = tick()
    a1.waitToHideSidebarConnection = nil

    function a1.waitToHideSidebar() -- Line: 105; upvalues: a1 (val), Otter (upval), u54 (upval)
        if 0.7 < tick() - a1.lastTimeCanvasPositionChanged then
            local v1 = u54
            a1.scrollBarImageTransparencyMotor:setGoal((Otter.spring(1, v1)))
            a1.disconnectWaitToHideSidebar()
        end
    end

    function a1.disconnectWaitToHideSidebar() -- Line: 113; upvalues: a1 (val)
        if a1.waitToHideSidebarConnection then
            a1.waitToHideSidebarConnection:Disconnect()

            a1.waitToHideSidebarConnection = nil
        end
    end

    function a1.inputBegan(a1_2, a2) -- Line: 119; upvalues: a1 (val), Otter (upval)
        if a2.UserInputType == Enum.UserInputType.MouseMovement then
            a1.disconnectWaitToHideSidebar()
            a1:setState({scrollBarThickness = 8})
            a1.scrollBarImageTransparencyMotor:setGoal((Otter.instant(0)))
        end
    end

    function a1.inputEnded(a1_2, a2) -- Line: 128; upvalues: a1 (val), Otter (upval)
        if a2.UserInputType == Enum.UserInputType.MouseMovement then
            a1.disconnectWaitToHideSidebar()
            a1.scrollBarImageTransparencyMotor:setGoal((Otter.instant(1)))
        end
    end

    function a1.canvasPosition(a1_2)
        -- Line: 134
        -- upvalues: a1 (val), UserInputService (upval), Otter (upval), RunService (upval), Roact (upval)
        a1.lastTimeCanvasPositionChanged = tick()

        if not a1.waitToHideSidebarConnection
            and (UserInputService:GetLastInputType()) == Enum.UserInputType.Touch then
            a1.scrollBarImageTransparencyMotor:setGoal((Otter.instant(0)))
            a1:setState({scrollBarThickness = 2})

            a1.waitToHideSidebarConnection = RunService.Heartbeat:Connect(a1.waitToHideSidebar)
        end

        if a1.props[Roact.Change.CanvasPosition] then
            a1.props[Roact.Change.CanvasPosition](a1_2)
        end
    end

    function a1.onGamepadFocused() -- Line: 149; upvalues: a1 (val), Otter (upval)
        a1.scrollBarImageTransparencyMotor:setGoal((Otter.instant(0)))
        a1:setState({scrollBarThickness = 2})
    end

    function a1.onGamepadFocusLost() -- Line: 156; upvalues: a1 (val), Otter (upval)
        a1.scrollBarImageTransparencyMotor:setGoal((Otter.instant(1)))
    end

    a1.parentFrameRef = Roact.createRef()
    v1, v2 = Roact.createBinding(0)
    a1.paddingBinding = v1
    a1.updatePaddingBinding = v2

    function a1.getPadding(a1_2) -- Line: 163; upvalues: a1 (val), getPageMargin (upval)
        local u1 = a1_2 or 0

        if a1.props.paddingHorizontal then
            return (UDim.new(0, (math.max(0, a1.props.paddingHorizontal - u1))))
        end

        return (a1.paddingBinding:map(function(a1) -- Line: 169; upvalues: getPageMargin (upval), u1 (ref)
            return UDim.new(0, (getPageMargin(a1)) - u1)
        end))
    end
end

function u59:renderWithProviders(a2, a3, a4)
    -- Line: 176
    -- upvalues: Roact (val), Cryo (val), Focusable (val), u53 (val)
    local Theme = a2.Theme
    local canvasSizeY = self.props.canvasSizeY
    local v1 = self.props[Roact.Children] or {}
    local position = self.props.position
    local size = self.props.size
    local isGamepadFocusable = self.props.isGamepadFocusable
    local scrollBarThickness = self.state.scrollBarThickness
    local v2 = Cryo.Dictionary.join(
        {
            scrollingFrameInnerMargin = Roact.createElement(
                "UIPadding",
                {
                    PaddingTop = if self.props.paddingTop == nil then
                        nil
                    else
                        UDim.new(0, self.props.paddingTop),
                    PaddingLeft = self.getPadding(),
                    PaddingRight = self.getPadding(4),
                }
            ),
        },
        v1
    )
    local createElement_2 = Roact.createElement
    local v3 = {BackgroundTransparency = 1, Position = position, Size = size}

    v3[Roact.Change.AbsoluteSize] = function(a1) -- Line: 200; upvalues: self (val)
        self.updatePaddingBinding(a1.AbsoluteSize.X)
    end

    v3[Roact.Ref] = self.parentFrameRef
    local v4 = {
        scrollingFrameOuterMargins = Roact.createElement(
            "UIPadding",
            {PaddingRight = UDim.new(0, 4)}
        ),
    }
    local createElement_4 = Roact.createElement
    local ScrollingFrame = isGamepadFocusable and Focusable.ScrollingFrame or "ScrollingFrame"
    local v5 = {
        Active = true,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        ElasticBehavior = self.props.elasticBehavior,
        CanvasSize = UDim2.new(u53, canvasSizeY),
    }
    v5.AutomaticCanvasSize = self.props.useAutomaticCanvasSize and Enum.AutomaticSize.Y
        or nil
    v5.ScrollBarImageColor3 = Theme.UIEmphasis.Color
    v5.ScrollBarImageTransparency = self.scrollBarImageTransparency
    v5.ScrollBarThickness = scrollBarThickness
    v5.ScrollingDirection = Enum.ScrollingDirection.Y
    v5.ScrollingEnabled = self.props.ScrollingEnabled
    v5.CanvasPosition = self.props.CanvasPosition
    v5.SelectionImageObject = a4
    v5.onFocusGained = isGamepadFocusable and self.onGamepadFocused or nil
    v5.onFocusLost = isGamepadFocusable and self.onGamepadFocusLost or nil
    v5.Selectable = self.props.Selectable
    v5.NextSelectionLeft = self.props.NextSelectionLeft
    v5.NextSelectionRight = self.props.NextSelectionRight
    v5.NextSelectionUp = self.props.NextSelectionUp
    v5.NextSelectionDown = self.props.NextSelectionDown
    v5[Roact.Event.InputBegan] = self.inputBegan
    v5[Roact.Event.InputEnded] = self.inputEnded
    v5[Roact.Change.CanvasPosition] = self.canvasPosition
    v5[Roact.Change.CanvasSize] = self.props[Roact.Change.CanvasSize]
    v5[Roact.Event.SelectionChanged] = self.props.onSelectionChanged
    v5[Roact.Ref] = self.props.scrollingFrameRef
    v4.scrollingFrame = createElement_4(ScrollingFrame, v5, v2)

    return createElement_2("Frame", v3, v4)
end

function u59.render(a1) -- Line: 251; upvalues: withStyle (val)
    return withStyle(function(a1_2) -- Line: 252; upvalues: a1 (val)
        return a1:renderWithProviders(a1_2, nil, a1.props.cursor)
    end)
end

function u59.didMount(a1) -- Line: 257
    local v1 = a1.parentFrameRef:getValue()

    if v1 then
        a1.updatePaddingBinding(v1.AbsoluteSize.X)
    end
end

function u59.willUnmount(a1) -- Line: 264
    a1.disconnectWaitToHideSidebar()
end

return Roact.forwardRef(function(a1, a2)
    -- Line: 268
    -- upvalues: useCursorByType (val), CursorType (val), Roact (val), u59 (val), Cryo (val)
    return Roact.createElement(
        u59,
        Cryo.Dictionary.join(
            a1,
            {scrollingFrameRef = a2, cursor = useCursorByType(CursorType.RoundedRect)}
        )
    )
end)