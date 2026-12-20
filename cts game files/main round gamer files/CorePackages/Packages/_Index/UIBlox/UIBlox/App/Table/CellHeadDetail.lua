-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Table.CellHeadDetail
-- Decompile time: 3.20 ms

local Parent = script.Parent.Parent.Parent
local Core = Parent.Core
local Parent_2 = Parent.Parent
local t = require(Parent_2.t)
local validateColorInfo = require(Core.Style.Validator.validateColorInfo)
local validateFontInfo = require(Core.Style.Validator.validateFontInfo)
local validateTypographyInfo = require(Core.Style.Validator.validateTypographyInfo)
local Roact = require(Parent_2.Roact)
local withStyle = require(Core.Style.withStyle)
local GenericTextLabel = require(Parent.Core.Text.GenericTextLabel.GenericTextLabel)
local v1 = Roact.PureComponent:extend("CellHeadDetail")
v1.validateProps = t.strictInterface({
    labelText = t.string,
    labelTextColor = t.optional(validateColorInfo),
    labelTextFont = t.optional(t.union(validateFontInfo, validateTypographyInfo)),
    subLabelText = t.optional(t.string),
    subLabelTextColor = t.optional(validateColorInfo),
    subLabelTextFont = t.optional(t.union(validateFontInfo, validateTypographyInfo)),
    openTypeFeatures = t.optional(t.string),
})

function v1.render(a1) -- Line: 30; upvalues: withStyle (val), Roact (val), GenericTextLabel (val)
    return withStyle(function(a1_2) -- Line: 31; upvalues: a1 (val), Roact (upval), GenericTextLabel (upval)
        local labelText = a1.props.labelText
        local labelTextColor = a1.props.labelTextColor or a1_2.Theme.TextEmphasis
        local labelTextFont = a1.props.labelTextFont or a1_2.Font.Header2
        local subLabelText = a1.props.subLabelText
        local subLabelTextColor = a1.props.subLabelTextColor or a1_2.Theme.TextDefault
        local subLabelTextFont = a1.props.subLabelTextFont or a1_2.Font.CaptionBody
        local createElement = Roact.createElement
        local v1 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.XY,
        }
        local v2 = {
            ListLayout = Roact.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                }
            ),
        }
        v2.Label = Roact.createElement(
            GenericTextLabel,
            {
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.XY,
                Text = labelText,
                colorStyle = labelTextColor,
                fontStyle = labelTextFont,
                TextXAlignment = Enum.TextXAlignment.Left,
            }
        )
        local v3 = subLabelText
            and Roact.createElement(
                GenericTextLabel,
                {
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    Text = subLabelText,
                    colorStyle = subLabelTextColor,
                    fontStyle = subLabelTextFont,
                    openTypeFeatures = a1.props.openTypeFeatures,
                    TextXAlignment = Enum.TextXAlignment.Left,
                }
            )
            or nil
        v2.SubLabel = v3

        return createElement("Frame", v1, v2)
    end)
end

return v1