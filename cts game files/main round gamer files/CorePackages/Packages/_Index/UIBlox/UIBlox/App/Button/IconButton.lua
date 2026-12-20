-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Button.IconButton
-- Decompile time: 9.03 ms

local App = script:FindFirstAncestor("App")
local Parent_2 = App.Parent
local Core = Parent_2.Core
local Parent = Parent_2.Parent
local t = require(Parent.t)
local Roact = require(Parent.Roact)
local Cryo = require(Parent.Cryo)
local Interactable = require(Core.Control.Interactable)
local ControlState = require(Core.Control.Enum.ControlState)
local getContentStyle = require(Core.Button.getContentStyle)
local getIconSize = require(App.ImageSet.getIconSize)
local bindingValidator = require(Core.Utility.bindingValidator)
local validateImage = require(Core.ImageSet.Validator.validateImage)
local validateColorInfo = require(Core.Style.Validator.validateColorInfo)
local withStyle = require(Core.Style.withStyle)
local HoverButtonBackground = require(Core.Button.HoverButtonBackground)
local ImageSetComponent = require(Core.ImageSet.ImageSetComponent)
local IconSize = require(App.ImageSet.Enum.IconSize)
local Focusable = (require(Parent.RoactGamepad)).Focusable
local isCallable = require(Parent_2.Utility.isCallable)
local useCursor = require(Parent_2.App.SelectionCursor.useCursor)
local u81 = UDim.new(0, 8)
local u86 = Roact.PureComponent:extend("IconButton")
local strictInterface = t.strictInterface
local v1 = {
    onStateChanged = t.optional(isCallable),
    isDisabled = t.optional(t.boolean),
    colorStyleDefault = t.optional(t.string),
    colorStyleHover = t.optional(t.string),
    colorDefault = t.optional(validateColorInfo),
    colorHover = t.optional(validateColorInfo),
    userInteractionEnabled = t.optional(t.boolean),
    onActivated = t.optional(isCallable),
    onAbsolutePositionChanged = t.optional(isCallable),
    anchorPoint = t.optional(t.Vector2),
    layoutOrder = t.optional(t.number),
    position = t.optional(t.union(t.UDim2, t.table)),
    size = t.optional(t.union(t.UDim2, t.table)),
    icon = t.optional(validateImage),
    iconSize = t.optional(IconSize.isEnumValue),
    iconColor3 = t.optional(t.Color3),
    iconTransparency = t.optional(t.union(t.number, bindingValidator(t.number))),
    showBackground = t.optional(t.boolean),
    backgroundColor = t.optional(validateColorInfo),
    backgroundTransparency = t.optional(t.union(t.number, bindingValidator(t.number))),
    cursor = t.optional(t.table),
}
v1[Roact.Children] = (t.optional(t.table))
v1.debugControlState = t.optional(ControlState.isEnumValue)
v1.NextSelectionLeft = t.optional(t.table)
v1.NextSelectionRight = t.optional(t.table)
v1.NextSelectionUp = t.optional(t.table)
v1.NextSelectionDown = t.optional(t.table)
v1.inputBindings = t.optional(t.table)
v1.buttonRef = t.optional(t.union(t.callback, t.table))
v1[Roact.Change.AbsoluteSize] = (t.optional(t.callback))
v1.isRoactGamepadEnabled = t.optional(t.boolean)
u86.validateProps = strictInterface(v1)
u86.defaultProps = {
    layoutOrder = 0,
    icon = "",
    colorStyleDefault = "IconEmphasis",
    colorStyleHover = "IconEmphasis",
    showBackground = false,
    isDisabled = false,
    userInteractionEnabled = true,
    isRoactGamepadEnabled = true,
    anchorPoint = Vector2.new(0, 0),
    position = UDim2.new(0, 0, 0, 0),
    iconSize = IconSize.Medium,
}

function u86.init(a1) -- Line: 133; upvalues: ControlState (val), IconSize (val)
    a1:setState({controlState = ControlState.Initialize})

    function a1.onStateChanged(a1_2, a2) -- Line: 138; upvalues: a1 (val)
        a1:setState({controlState = a2})

        if a1.props.onStateChanged then
            a1.props.onStateChanged(a1_2, a2)
        end
    end

    local u8 = {
        [IconSize.Small] = 1,
        [IconSize.Medium] = 2,
        [IconSize.Large] = 3,
        [IconSize.XLarge] = 4,
        [IconSize.XXLarge] = 5,
    }

    function a1.getSize(a1_2) -- Line: 154; upvalues: a1 (val), u8 (val)
        if a1.props.size then
            return a1.props.size
        end

        local v1 = a1_2 + 4 * u8[a1.props.iconSize]

        return UDim2.fromOffset(v1, v1)
    end
end

function u86.render(a1) -- Line: 165; upvalues: withStyle (val)
    return withStyle(function(a1_2) -- Line: 166; upvalues: a1 (val)
        return a1:renderWithProviders(a1_2, nil, nil)
    end)
end

function u86:renderWithProviders(a2, a3, a4)
    -- Line: 171
    -- upvalues: getIconSize (val), ControlState (val), getContentStyle (val), Roact (val), Focusable (val)
    -- upvalues: Interactable (val), ImageSetComponent (val), HoverButtonBackground (val), u81 (val)
    local v1 = getIconSize(self.props.iconSize, a2)
    local v2 = self.getSize(v1)
    local showBackground = self.props.showBackground
    local debugControlState = self.props.debugControlState or self.state.controlState
    local v3 = {}
    v3[ControlState.Default] = self.props.colorStyleDefault
    v3[ControlState.Hover] = self.props.colorStyleHover
    local v4 = getContentStyle(v3, debugControlState, a2)
    local UIMuted = if self.props.backgroundColor ~= nil then
        self.props.backgroundColor
    else
        a2.Theme.UIMuted
    local createElement = Roact.createElement
    local v5 = if not self.props.isRoactGamepadEnabled then
        Interactable
    else
        Focusable[Interactable]
    local v6 = {
        AnchorPoint = self.props.anchorPoint,
        LayoutOrder = self.props.layoutOrder,
        Position = self.props.position,
        Size = v2,
        isDisabled = self.props.isDisabled,
        onStateChanged = self.onStateChanged,
        userInteractionEnabled = self.props.userInteractionEnabled,
        BackgroundTransparency = 1,
        AutoButtonColor = false,
    }
    v6[Roact.Change.AbsoluteSize] = self.props[Roact.Change.AbsoluteSize]
    v6[Roact.Change.AbsolutePosition] = self.props.onAbsolutePositionChanged
    v6[Roact.Event.Activated] = self.props.onActivated
    v6[Roact.Ref] = self.props.buttonRef
    v6.NextSelectionLeft = self.props.NextSelectionLeft
    v6.NextSelectionRight = self.props.NextSelectionRight
    v6.NextSelectionUp = self.props.NextSelectionUp
    v6.NextSelectionDown = self.props.NextSelectionDown
    v6.inputBindings = if not self.props.isRoactGamepadEnabled then
        nil
    else
        self.props.inputBindings
    v6.SelectionImageObject = self.props.cursor
    local v7 = {
        sizeConstraint = Roact.createElement(
            "UISizeConstraint",
            {MinSize = Vector2.new(v1, v1)}
        ),
    }
    local createElement_3 = Roact.createElement
    local Label = ImageSetComponent.Label
    local v8 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(v1, v1),
        Image = self.props.icon,
    }
    local iconColor3 = self.props.iconColor3 or v4.Color
    v8.ImageColor3 = iconColor3
    local iconTransparency = self.props.iconTransparency or v4.Transparency
    v8.ImageTransparency = iconTransparency
    v7.imageLabel = createElement_3(Label, v8, self.props[Roact.Children])
    local v9 = not (debugControlState ~= ControlState.Hover)
        and Roact.createElement(HoverButtonBackground)
        or nil
    v7.hoverBackground = v9

    if not showBackground then
        v9 = nil
    else
        local createElement_4 = Roact.createElement
        v8 = {ZIndex = 0, Size = UDim2.fromScale(1, 1), BackgroundColor3 = UIMuted.Color}
        local backgroundTransparency = self.props.backgroundTransparency or UIMuted.Transparency
        v8.BackgroundTransparency = backgroundTransparency
        v9 = createElement_4(
            "Frame",
            v8,
            {
                corner = Roact.createElement(
                    "UICorner",
                    {CornerRadius = u81}
                ),
            }
        )
            or nil
    end

    v7.background = v9

    return createElement(v5, v6, v7)
end

local function IconButtonFunctionalWrapper(a1)
    -- Line: 239
    -- upvalues: useCursor (val), u81 (val), Roact (val), u86 (val), Cryo (val)
    return Roact.createElement(
        u86,
        Cryo.Dictionary.join(
            a1,
            {cursor = useCursor(u81)}
        )
    )
end

v1 = Roact.PureComponent:extend("IconButtonOuterWrapper")
v1.validateProps = u86.validateProps

function v1.render(a1) -- Line: 253; upvalues: Roact (val), IconButtonFunctionalWrapper (val)
    return Roact.createElement(IconButtonFunctionalWrapper, a1.props)
end

return v1