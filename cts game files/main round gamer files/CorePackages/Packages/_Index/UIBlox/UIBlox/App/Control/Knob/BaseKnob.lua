-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Control.Knob.BaseKnob
-- Decompile time: 5.93 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local t = require(Parent_3.t)
local RoactGamepad = require(Parent_3.RoactGamepad)
local Images = require(Parent.ImageSet.Images)
local ImageSetComponent = require(Parent_2.Core.ImageSet.ImageSetComponent)
local Interactable = require(Parent_2.Core.Control.Interactable)
local ControlState = require(Parent_2.Core.Control.Enum.ControlState)
local withStyle = require(Parent_2.Core.Style.withStyle)
local validateColorInfo = require(Parent_2.Core.Style.Validator.validateColorInfo)
local v1 = Roact.Component:extend("BaseKnob")
local u51 = {}
u51[ControlState.Default] = {Transparency = 0.7, Color = Color3.fromRGB(0, 0, 0)}
u51[ControlState.Hover] = {Transparency = 0.5, Color = Color3.fromRGB(0, 0, 0)}
local u66 = {}
u66[ControlState.Default] = (UDim2.fromOffset(48, 48))
u66[ControlState.Hover] = (UDim2.fromOffset(48, 48))
u66[ControlState.Pressed] = (UDim2.fromOffset(0, 0))
u66[ControlState.Disabled] = (UDim2.fromOffset(0, 0))
u66[ControlState.Selected] = (UDim2.fromOffset(52, 52))
u66[ControlState.SelectedPressed] = (UDim2.fromOffset(42, 42))
local u97 = {
    [ControlState.Default] = "component_assets/dropshadow_28",
    [ControlState.Hover] = "component_assets/dropshadow_28",
    [ControlState.Selected] = "component_assets/circle_52_stroke_3",
    [ControlState.SelectedPressed] = "component_assets/circle_42_stroke_3",
}
v1.validateProps = t.interface({
    onStateChanged = t.optional(t.callback),
    isDisabled = t.optional(t.boolean),
    userInteractionEnabled = t.optional(t.boolean),
    onActivated = t.optional(t.callback),
    anchorPoint = t.optional(t.Vector2),
    layoutOrder = t.optional(t.number),
    position = t.optional(t.UDim2),
    colorMap = t.strictInterface({
        [ControlState.Default] = validateColorInfo,
        [ControlState.Hover] = validateColorInfo,
        [ControlState.Pressed] = validateColorInfo,
        [ControlState.Disabled] = validateColorInfo,
        [ControlState.Selected] = validateColorInfo,
        [ControlState.SelectedPressed] = validateColorInfo,
    }),
    NextSelectionLeft = t.optional(t.table),
    NextSelectionRight = t.optional(t.table),
    NextSelectionUp = t.optional(t.table),
    NextSelectionDown = t.optional(t.table),
    controlRef = t.optional(t.table),
    isRoactGamepadEnabled = t.optional(t.boolean),
})
v1.defaultProps = {
    userInteractionEnabled = true,
    isDisabled = false,
    isRoactGamepadEnabled = true,
    anchorPoint = Vector2.new(0.5, 0.5),
}

function v1.init(a1) -- Line: 99; upvalues: ControlState (val)
    a1:setState({controlState = ControlState.Initialize})

    function a1.onStateChanged(a1_2, a2) -- Line: 104; upvalues: a1 (val)
        a1:setState({controlState = a2})

        if a1.props.onStateChanged then
            a1.props.onStateChanged(a1_2, a2)
        end
    end
end

function v1.render(a1)
    -- Line: 114
    -- upvalues: withStyle (val), ControlState (val), u66 (val), u97 (val), u51 (val), Roact (val)
    -- upvalues: ImageSetComponent (val), Images (val), RoactGamepad (val), Interactable (val)
    return withStyle(function(a1_2)
        -- Line: 115
        -- upvalues: a1 (val), ControlState (upval), u66 (upval), u97 (upval), u51 (upval), Roact (upval)
        -- upvalues: ImageSetComponent (upval), Images (upval), RoactGamepad (upval), Interactable (upval)
        local v1 = a1.props.colorMap[a1.state.controlState]
            or a1.props.colorMap[ControlState.Default]
        local v2 = u66[a1.state.controlState] or u66[ControlState.Default]
        local v3 = u97[a1.state.controlState] or u97[ControlState.Default]
        local v4 = true

        if a1.state.controlState ~= ControlState.Selected then
            v4 = a1.state.controlState == ControlState.SelectedPressed
        end

        local SelectionCursor = u51[a1.state.controlState] or u51[ControlState.Default]

        if v4 then
            SelectionCursor = a1_2.Theme.SelectionCursor
        end

        local createElement = Roact.createElement
        local v5 = {
            BackgroundTransparency = 1,
            AnchorPoint = a1.props.anchorPoint,
            LayoutOrder = a1.props.layoutOrder,
            Position = a1.props.position,
            Size = UDim2.fromOffset(28, 28),
        }
        local v6 = {
            KnobShadow = Roact.createElement(
                ImageSetComponent.Label,
                {
                    Active = true,
                    BackgroundTransparency = 1,
                    Size = v2,
                    Position = UDim2.new(0.5, 0, 0.5, if v4 then 0 else 2),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Image = Images[v3],
                    ImageColor3 = SelectionCursor.Color,
                    ImageTransparency = SelectionCursor.Transparency,
                }
            ),
        }
        local createElement_3 = Roact.createElement
        local v7 = if not a1.props.isRoactGamepadEnabled then
            Interactable
        else
            RoactGamepad.Focusable[Interactable]
        local v8 = {
            Size = UDim2.fromScale(1, 1),
            isDisabled = a1.props.isDisabled,
            onStateChanged = a1.onStateChanged,
            userInteractionEnabled = a1.props.userInteractionEnabled,
            BackgroundTransparency = 1,
            Image = Images["component_assets/circle_29"],
            ImageColor3 = v1.Color,
            ImageTransparency = v1.Transparency,
        }
        v8[Roact.Ref] = a1.props.forwardedRef
        v8[Roact.Event.Activated] = a1.props.onActivated
        v8.NextSelectionLeft = a1.props.NextSelectionLeft
        v8.NextSelectionRight = a1.props.NextSelectionRight
        v8.NextSelectionUp = a1.props.NextSelectionUp
        v8.NextSelectionDown = a1.props.NextSelectionDown
        v6.KnobButton = createElement_3(v7, v8)

        return createElement("Frame", v5, v6)
    end)
end

return v1