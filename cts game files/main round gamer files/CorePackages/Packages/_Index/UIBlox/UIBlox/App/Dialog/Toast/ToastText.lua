-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Dialog.Toast.ToastText
-- Decompile time: 2.25 ms

local Parent = script.Parent.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local validateFontInfo = require(Parent.Core.Style.Validator.validateFontInfo)
local validateColorInfo = require(Parent.Core.Style.Validator.validateColorInfo)
local GenericTextLabel = require(Parent.Core.Text.GenericTextLabel.GenericTextLabel)
local v1 = Roact.PureComponent:extend("ToastText")
v1.validateProps = t.interface({
    colorStyle = validateColorInfo,
    fontStyle = validateFontInfo,
    Size = t.UDim2,
    Text = t.string,
    AnchorPoint = t.optional(t.Vector2),
    fluidSizing = t.optional(t.boolean),
    LayoutOrder = t.optional(t.integer),
    maxSize = t.optional(t.Vector2),
    Position = t.optional(t.UDim2),
    TextTruncate = t.optional(t.EnumItem),
    TextXAlignment = t.optional(t.EnumItem),
    TextYAlignment = t.optional(t.EnumItem),
})
v1.defaultProps = {
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Center,
}

function v1.render(a1) -- Line: 39; upvalues: Roact (val), GenericTextLabel (val)
    return Roact.createElement(GenericTextLabel, a1.props)
end

return v1