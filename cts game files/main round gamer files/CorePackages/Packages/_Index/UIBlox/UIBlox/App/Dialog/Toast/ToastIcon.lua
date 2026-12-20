-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Dialog.Toast.ToastIcon
-- Decompile time: 1.91 ms

local Parent = script.Parent.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local Cryo = require(Parent_2.Cryo)
local t = require(Parent_2.t)
local ImageSetComponent = require(Parent.Core.ImageSet.ImageSetComponent)
local validateColorInfo = require(Parent.Core.Style.Validator.validateColorInfo)
local withStyle = require(Parent.Core.Style.withStyle)
local v1 = Roact.PureComponent:extend("ToastIcon")
v1.validateProps = t.interface({
    Image = t.union(t.table, t.string, t.callback),
    Size = t.UDim2,
    AnchorPoint = t.optional(t.Vector2),
    colorStyle = t.optional(validateColorInfo),
    LayoutOrder = t.optional(t.integer),
    Position = t.optional(t.UDim2),
})
v1.defaultProps = {BackgroundTransparency = 1}

function v1.render(a1) -- Line: 34; upvalues: withStyle (val), Cryo (val), Roact (val), ImageSetComponent (val)
    return withStyle(function(a1_2)
        -- Line: 35
        -- upvalues: a1 (val), Cryo (upval), Roact (upval), ImageSetComponent (upval)
        local Theme = a1_2.Theme
        local colorStyle = a1.props.colorStyle

        if colorStyle == nil then
            colorStyle = Theme.IconEmphasis
        end

        return Roact.createElement(
            ImageSetComponent.Label,
            (Cryo.Dictionary.join(
                a1.props,
                {
                    colorStyle = Cryo.None,
                    ImageColor3 = colorStyle.Color,
                    ImageTransparency = colorStyle.Transparency,
                }
            ))
        )
    end)
end

return v1