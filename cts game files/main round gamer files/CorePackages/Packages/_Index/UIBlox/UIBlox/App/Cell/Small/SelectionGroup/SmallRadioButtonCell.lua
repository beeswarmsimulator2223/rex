-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Cell.Small.SelectionGroup.SmallRadioButtonCell
-- Decompile time: 3.77 ms

local Parent = script.Parent.Parent.Parent.Parent.Parent.Parent
local Roact = require(Parent.Roact)
local Cryo = require(Parent.Cryo)
local t = require(Parent.t)
local Images = require(Parent.UIBlox.App.ImageSet.Images)
local GenericSelectionCell = require(Parent.UIBlox.Core.Cell.GenericSelectionCell)
local u28 = Images["component_assets/circle_24_stroke_1"]
local u29 = Images["component_assets/circle_16"]
local u34 = Roact.PureComponent:extend("SmallRadioButtonCell")
u34.validateProps = t.strictInterface({
    id = t.string,
    text = t.optional(t.string),
    onActivated = t.optional(t.callback),
    isSelected = t.optional(t.boolean),
    isDisabled = t.optional(t.boolean),
    useDefaultControlState = t.optional(t.boolean),
    layoutOrder = t.optional(t.number),
    controlRef = t.optional(t.table),
    NextSelectionLeft = t.optional(t.table),
    NextSelectionRight = t.optional(t.table),
    NextSelectionUp = t.optional(t.table),
    NextSelectionDown = t.optional(t.table),
    SelectionImageObject = t.optional(t.table),
})
u34.defaultProps = {text = "", isSelected = false}

function u34.init(a1) -- Line: 59
    function a1.onSetValue() -- Line: 60; upvalues: a1 (val)
        a1.props.onActivated(a1.props.id)
    end
end

function u34.render(a1) -- Line: 65; upvalues: Roact (val), GenericSelectionCell (val), u28 (val), u29 (val)
    assert((a1.validateProps(a1.props)))

    local createElement = Roact.createElement
    local v1 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 56),
        LayoutOrder = a1.props.layoutOrder,
    }
    local v2 = {}
    local createElement_2 = Roact.createElement
    local v3 = {
        isSelected = a1.props.isSelected,
        isDisabled = a1.props.isDisabled,
        defaultImage = u28,
        selectedImage = u29,
        defaultImageSize = 24,
        selectedImageSize = 16,
        text = a1.props.text,
        onActivated = a1.onSetValue,
        useDefaultControlState = a1.props.useDefaultControlState,
    }
    v3[Roact.Ref] = a1.props.controlRef
    v3.NextSelectionUp = a1.props.NextSelectionUp
    v3.NextSelectionDown = a1.props.NextSelectionDown
    v3.NextSelectionLeft = a1.props.NextSelectionLeft
    v3.NextSelectionRight = a1.props.NextSelectionRight
    v3.SelectionImageObject = a1.props.SelectionImageObject
    v2.GenericSelectionCell = createElement_2(GenericSelectionCell, v3)

    return createElement("Frame", v1, v2)
end

return Roact.forwardRef(function(a1, a2) -- Line: 95; upvalues: Roact (val), u34 (val), Cryo (val)
    return Roact.createElement(
        u34,
        Cryo.Dictionary.join(
            a1,
            {controlRef = a2}
        )
    )
end)