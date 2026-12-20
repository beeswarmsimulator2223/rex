-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Dialog.Toast.InformativeToast
-- Decompile time: 2.05 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local withStyle = require(Parent.Core.Style.withStyle)
local ToastFrame = require(Parent_3.ToastFrame)
local ToastIcon = require(Parent_3.ToastIcon)
local ToastText = require(Parent_3.ToastText)
local v1 = Roact.PureComponent:extend("InformativeToast")
v1.validateProps = t.strictInterface({
    anchorPoint = t.optional(t.Vector2),
    iconProps = t.optional(ToastIcon.validateProps),
    iconChildren = t.optional(t.table),
    layoutOrder = t.optional(t.integer),
    padding = t.optional(t.numberMin(0)),
    position = t.optional(t.UDim2),
    size = t.UDim2,
    subtitleTextProps = t.optional(ToastText.validateProps),
    textFrameSize = t.optional(t.UDim2),
    titleTextProps = ToastText.validateProps,
})
v1.defaultProps = {
    layoutOrder = 1,
    anchorPoint = Vector2.new(0.5, 0.5),
    position = UDim2.new(0.5, 0, 0.5, 0),
    size = UDim2.new(1, 0, 1, 0),
}

function v1.render(a1) -- Line: 44; upvalues: withStyle (val), Roact (val), ToastFrame (val)
    return withStyle(function(a1_2) -- Line: 45; upvalues: Roact (upval), a1 (val), ToastFrame (upval)
        local Theme = a1_2.Theme
        return Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                ClipsDescendants = true,
                AnchorPoint = a1.props.anchorPoint,
                BackgroundColor3 = Theme.BackgroundUIContrast.Color,
                BackgroundTransparency = Theme.BackgroundUIContrast.Transparency * a1_2.Settings.PreferredTransparency,
                LayoutOrder = a1.props.layoutOrder,
                Position = a1.props.position,
                Size = a1.props.size,
            },
            {
                ToastFrame = Roact.createElement(
                    ToastFrame,
                    {
                        iconProps = a1.props.iconProps,
                        iconChildren = a1.props.iconChildren,
                        padding = a1.props.padding,
                        subtitleTextProps = a1.props.subtitleTextProps,
                        textFrameSize = a1.props.textFrameSize,
                        titleTextProps = a1.props.titleTextProps,
                    }
                ),
            }
        )
    end)
end

return v1