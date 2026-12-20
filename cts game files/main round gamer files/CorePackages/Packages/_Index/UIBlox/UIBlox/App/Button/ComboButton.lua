-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Button.ComboButton
-- Decompile time: 4.10 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Core = Parent_2.Core
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local React = require(Parent_3.React)
local t = require(Parent_3.t)
local Cryo = require(Parent_3.Cryo)
local Images = require(Parent.ImageSet.Images)
local useCursor = require(Parent.SelectionCursor.useCursor)
local ControlState = require(Core.Control.Enum.ControlState)
local GenericButton = require(Core.Button.GenericButton)
local validateImage = require(Core.ImageSet.Validator.validateImage)
local withStyle = require(Core.Style.withStyle)
local u48 = Roact.PureComponent:extend("ComboButton")
local u52 = UDim.new(0, 8)
local u53 = {
    [ControlState.Default] = "ContextualPrimaryDefault",
    [ControlState.Hover] = "ContextualPrimaryOnHover",
}
local u58 = {[ControlState.Default] = "ContextualPrimaryContent"}
u48.validateProps = t.strictInterface({
    button = t.strictInterface({
        icon = t.optional(validateImage),
        text = t.optional(t.string),
        isDisabled = t.optional(t.boolean),
        onActivated = t.callback,
    }),
    overflow = t.strictInterface({
        icon = t.optional(validateImage),
        isDisabled = t.optional(t.boolean),
        onActivated = t.callback,
    }),
    position = t.optional(t.UDim2),
    size = t.optional(t.UDim2),
    layoutOrder = t.optional(t.number),
    cursor = t.optional(t.table),
    testId = t.optional(t.string),
})
u48.defaultProps = {testId = "--uiblox-combo-button", size = UDim2.fromScale(1, 1)}

function u48.init(a1) -- Line: 77; upvalues: ControlState (val)
    a1:setState({
        buttonControlState = ControlState.Initialize,
        overflowControlState = ControlState.Initialize,
    })

    function a1.onButtonStateChanged(a1_2, a2) -- Line: 80; upvalues: a1 (val)
        a1:setState({buttonControlState = a2})
    end

    function a1.onOverflowStateChanged(a1_2, a2) -- Line: 84; upvalues: a1 (val)
        a1:setState({overflowControlState = a2})
    end
end

function u48.render(a1) -- Line: 89; upvalues: withStyle (val)
    return withStyle(function(a1_2) -- Line: 90; upvalues: a1 (val)
        return a1:renderWithProviders(a1_2, nil, nil)
    end)
end

function u48:renderWithProviders(a2, a3, a4)
    -- Line: 95
    -- upvalues: Roact (val), React (val), GenericButton (val), Images (val), u53 (val), u58 (val)
    local size = self.props.size
    local v1 = UDim2.new(1, -40, 1, 0)
    local v2 = UDim2.new(0, 39, 1, 0)
    local createElement = Roact.createElement
    local v3 = {
        LayoutOrder = self.props.layoutOrder,
        Position = self.props.position,
        Size = size,
        BackgroundTransparency = 1,
    }
    local Tag = React.Tag
    v3[Tag] = if not self.props.testId then
        nil
    else
        ("data-testid=%*"):format(self.props.testId)
    local v4 = {
        Button = Roact.createElement(
            GenericButton,
            {
                isHoverBackgroundEnabled = true,
                ZIndex = 0,
                Position = UDim2.fromScale(0, 0),
                Size = v1,
                buttonImage = Images["component_assets/bulletLeft_17"],
                buttonStateColorMap = u53,
                contentStateColorMap = u58,
                hoverImage = Images["component_assets/bulletLeft_17"],
                icon = self.props.button.icon,
                isDisabled = self.props.button.isDisabled,
                onActivated = self.props.button.onActivated,
                onStateChanged = self.onButtonStateChanged,
                SelectionImageObject = self.props.cursor,
                text = self.props.button.text,
            }
        ),
    }
    local createElement_3 = Roact.createElement
    local v5 = {
        ZIndex = 0,
        isHoverBackgroundEnabled = true,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        Size = v2,
        buttonImage = Images["component_assets/bulletRight_17"],
        buttonStateColorMap = u53,
        contentStateColorMap = u58,
        hoverImage = Images["component_assets/bulletRight_17"],
    }
    local icon = self.props.overflow.icon or Images["icons/actions/truncationExpand"]
    v5.icon = icon
    v5.isDisabled = self.props.overflow.isDisabled
    v5.onActivated = self.props.overflow.onActivated
    v5.onStateChanged = self.onOverflowStateChanged
    v5.SelectionImageObject = self.props.cursor
    v4.Overflow = createElement_3(GenericButton, v5)

    return createElement("Frame", v3, v4)
end

function ComboButtonFunctionalWrapper(a1)
    -- Line: 142
    -- upvalues: useCursor (val), u52 (val), Roact (val), u48 (val), Cryo (val)
    return Roact.createElement(
        u48,
        Cryo.Dictionary.join(
            a1,
            {cursor = useCursor(u52)}
        )
    )
end

local v1 = Roact.PureComponent:extend("ComboButtonOuterWrapper")
v1.validateProps = u48.validateProps

function v1.render(a1) -- Line: 156; upvalues: Roact (val)
    return Roact.createElement(ComboButtonFunctionalWrapper, a1.props)
end

return v1