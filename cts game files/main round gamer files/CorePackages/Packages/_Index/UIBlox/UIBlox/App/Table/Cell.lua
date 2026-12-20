-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Table.Cell
-- Decompile time: 6.18 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Core = Parent_2.Core
local Parent_3 = Parent_2.Parent
local Cryo = require(Parent_3.Cryo)
local t = require(Parent_3.t)
local Roact = require(Parent_3.Roact)
local enumerate = require(Parent_3.enumerate)
local bindingValidator = require(Core.Utility.bindingValidator)
local withStyle = require(Core.Style.withStyle)
local withSelectionCursorProvider = require(Parent.SelectionImage.withSelectionCursorProvider)
local useCursorByType = require(Parent.SelectionCursor.useCursorByType)
local Interactable = require(Core.Control.Interactable)
local ControlState = require(Core.Control.Enum.ControlState)
local CursorType = require(Parent.SelectionCursor.CursorType)
local u51 = Roact.PureComponent:extend("Cell")
u51.debugProps = enumerate(
    "debugProps",
    {"controlState"}
)
local strictInterface = t.strictInterface
local v1 = {
    head = t.table,
    tail = t.optional(t.table),
    background = t.optional(t.table),
    layoutOrder = t.optional(t.union(t.integer, bindingValidator(t.number))),
    size = t.optional(t.UDim2),
    anchorPoint = t.optional(t.Vector2),
    position = t.optional(t.UDim2),
    horizontalPadding = t.optional(t.number),
    selectable = t.optional(t.boolean),
    layoutWraps = t.optional(t.boolean),
    isDisabled = t.optional(t.boolean),
    userInteractionEnabled = t.optional(t.boolean),
    onStateChanged = t.optional(t.callback),
    onActivated = t.optional(t.callback),
    onTouchTapped = t.optional(t.callback),
}
v1[u51.debugProps.controlState] = (t.optional(ControlState.isEnumValue))
v1[Roact.Change.AbsolutePosition] = (t.optional(t.callback))
v1[Roact.Ref] = (t.optional(t.union(t.callback, t.table)))
v1.forwardRef = t.optional(t.union(t.callback, t.table))
v1.selectionCursor = t.optional(t.any)
u51.validateProps = strictInterface(v1)
u51.defaultProps = {isDisabled = false, userInteractionEnabled = true, horizontalPadding = 24}

function u51.init(a1) -- Line: 79; upvalues: ControlState (val)
    a1:setState({controlState = ControlState.Initialize})

    a1.stateStyleMap = {
        [ControlState.Default] = "BackgroundDefault",
        [ControlState.Hover] = "BackgroundOnHover",
        [ControlState.Pressed] = "BackgroundOnPress",
    }

    function a1.getBackgroundStyle(a1_2, a2) -- Line: 90; upvalues: a1 (val), ControlState (upval)
        local v1 = a1.stateStyleMap[a1_2] or a1.stateStyleMap[ControlState.Default]
        local v2 = {
            Color = a2.Theme[v1].Color,
            Transparency = a2.Theme[v1].Transparency,
        }

        if a1_2 == ControlState.Disabled then
            v2.Transparency = 1
        end

        return v2
    end

    function a1.onStateChanged(a1_2, a2) -- Line: 106; upvalues: a1 (val)
        a1:setState({controlState = a2})

        if a1.props.onStateChanged then
            a1.props.onStateChanged(a1_2, a2)
        end
    end
end

function u51.render(a1) -- Line: 116; upvalues: withStyle (val), withSelectionCursorProvider (val)
    return withStyle(function(a1_2) -- Line: 117; upvalues: withSelectionCursorProvider (upval), a1 (val)
        return withSelectionCursorProvider(function(a1_3) -- Line: 118; upvalues: a1 (upval), a1_2 (val)
            return a1:renderWithProviders(a1_2, a1_3)
        end)
    end)
end

function u51:renderWithProviders(a2, a3)
    -- Line: 124
    -- upvalues: u51 (val), Roact (val), Interactable (val), ControlState (val)
    local anchorPoint = self.props.anchorPoint
    local layoutOrder = self.props.layoutOrder
    local position = self.props.position
    local size = self.props.size or UDim2.fromScale(1, 1)
    local head = self.props.head
    local tail = self.props.tail
    local background = self.props.background
    local isDisabled = self.props.isDisabled
    local onActivated = if not self.props.onActivated then
        self.props.onActivated
    else
        function(...) -- Line: 139; upvalues: self (val)
            local tail = self.props.tail and self.props.userInteractionEnabled

            if tail and self.props.onActivated then
                self.props.onActivated(...)
            end
        end
    local onTouchTapped = self.props.onTouchTapped
    local controlState = self.props[u51.debugProps.controlState]
        or self.state.controlState
    local v1 = self.getBackgroundStyle(controlState, a2)
    local createElement = Roact.createElement
    local v2 = {
        AnchorPoint = anchorPoint,
        LayoutOrder = layoutOrder,
        Position = position,
        Size = size,
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        Selectable = self.props.selectable,
        SelectionImageObject = self.props.selectionCursor,
        isDisabled = isDisabled,
        onStateChanged = self.onStateChanged,
        [Roact.Event.Activated] = onActivated,
        [Roact.Event.TouchTap] = onTouchTapped,
    }
    v2[Roact.Change.AbsolutePosition] = self.props[Roact.Change.AbsolutePosition]
    v2[Roact.Ref] = self.props.forwardRef
    local v3 = {}
    local createElement_2 = Roact.createElement
    local v4 = {
        BackgroundTransparency = 1,
        ZIndex = -1,
        Size = size,
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local v5 = {
        Background = background
            or Roact.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    Size = UDim2.fromScale(1, 1),
                    BackgroundColor3 = v1.Color,
                    BackgroundTransparency = v1.Transparency,
                }
            ),
    }
    local createElement_4 = Roact.createElement
    local v6 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 2,
        Size = UDim2.fromScale(1, 1),
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local v7 = {
        Layout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween,
                Wraps = self.props.layoutWraps,
            }
        ),
    }
    v7.Padding = Roact.createElement(
        "UIPadding",
        {
            PaddingLeft = UDim.new(0, self.props.horizontalPadding),
            PaddingRight = UDim.new(0, self.props.horizontalPadding),
        }
    )
    v7.CellHead = Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 1,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0, 0.5),
            AutomaticSize = Enum.AutomaticSize.XY,
        },
        {Head = head}
    )
    local v8 = tail
        and Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                LayoutOrder = 2,
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.fromScale(1, 0.5),
                AutomaticSize = Enum.AutomaticSize.XY,
            },
            {Tail = tail}
        )
        or nil
    v7.CellTail = v8
    v5.CellContent = createElement_4("Frame", v6, v7)
    v3.CellBackground = createElement_2("Frame", v4, v5)
    local v9 = controlState == ControlState.Disabled
        and Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                BackgroundTransparency = 0.5,
                ZIndex = 100,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = v1.Color,
            }
        )
        or nil
    v3.DisabledMask = v9

    return createElement(Interactable, v2, v3)
end

return Roact.forwardRef(function(a1, a2)
    -- Line: 233
    -- upvalues: useCursorByType (val), CursorType (val), Cryo (val), Roact (val), u51 (val)
    return Roact.createElement(
        u51,
        Cryo.Dictionary.join(
            Cryo.Dictionary.join(
                {selectionCursor = useCursorByType(CursorType.RoundedRectNoInset)},
                a1
            ),
            {forwardRef = a2}
        )
    )
end)