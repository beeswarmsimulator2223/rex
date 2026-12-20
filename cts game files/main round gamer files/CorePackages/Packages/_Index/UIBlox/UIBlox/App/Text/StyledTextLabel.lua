-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Text.StyledTextLabel
-- Decompile time: 2.56 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local GenericTextLabel = require(Parent.Core.Text.GenericTextLabel.GenericTextLabel)
local validateFontInfo = require(Parent.Core.Style.Validator.validateFontInfo)
local validateColorInfo = require(Parent.Core.Style.Validator.validateColorInfo)
local validateColorToken = require(Parent.Core.Style.Validator.validateColorToken)
local validateTypographyInfo = require(Parent.Core.Style.Validator.validateTypographyInfo)
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local v1 = Roact.PureComponent:extend("StyledTextLabel")
v1.validateProps = t.strictInterface({
    text = t.string,
    fontStyle = t.union(validateFontInfo, validateTypographyInfo),
    colorStyle = t.union(validateColorInfo, validateColorToken),
    textTruncate = t.optional(t.EnumItem),
    textWrapped = t.optional(t.boolean),
    textXAlignment = t.optional(t.EnumItem),
    textYAlignment = t.optional(t.EnumItem),
    size = t.optional(t.UDim2),
    maxSize = t.optional(t.Vector2),
    richText = t.optional(t.boolean),
    layoutOrder = t.optional(t.number),
    fluidSizing = t.optional(t.boolean),
    automaticSize = t.optional(t.EnumItem),
    lineHeight = t.optional(t.number),
    clipsDescendants = t.optional(t.boolean),
    onAbsoluteSizeChange = t.optional(t.callback),
    openTypeFeatures = t.optional(t.string),
})
v1.defaultProps = {
    richText = true,
    fluidSizing = true,
    lineHeight = 1.4,
    clipsDescendants = false,
    textXAlignment = Enum.TextXAlignment.Left,
    textYAlignment = Enum.TextYAlignment.Center,
    automaticSize = Enum.AutomaticSize.None,
}

function v1.render(a1) -- Line: 64; upvalues: Roact (val), GenericTextLabel (val)
    local createElement = Roact.createElement
    local v1 = {
        maxSize = a1.props.maxSize,
        fontStyle = a1.props.fontStyle,
        colorStyle = a1.props.colorStyle,
        fluidSizing = a1.props.fluidSizing,
        Size = a1.props.size,
        Text = a1.props.text,
        TextXAlignment = a1.props.textXAlignment,
        TextYAlignment = a1.props.textYAlignment,
        TextTruncate = a1.props.textTruncate,
        TextWrapped = a1.props.textWrapped,
        LayoutOrder = a1.props.layoutOrder,
        RichText = a1.props.richText,
        AutomaticSize = a1.props.automaticSize,
        LineHeight = a1.props.lineHeight,
        ClipsDescendants = a1.props.clipsDescendants,
        openTypeFeatures = a1.props.openTypeFeatures,
    }
    v1[Roact.Change.AbsoluteSize] = a1.props.onAbsoluteSizeChange

    return createElement(GenericTextLabel, v1)
end

return v1