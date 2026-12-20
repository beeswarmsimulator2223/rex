-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Text.GenericTextLabel.GenericTextLabel
-- Decompile time: 6.08 ms

local Parent = script.Parent.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local normalizeFontFace = require(Parent_2.Foundation).Utility.normalizeFontFace
local Roact = require(Parent_2.Roact)
local Cryo = require(Parent_2.Cryo)
local t = require(Parent_2.t)
local GetTextSize = require(Parent.Core.Text.GetTextSize)
local GetFontFromFontStyle = require(Parent.Core.Text.GetFontFromFontStyle)
local validateFontInfo = require(Parent.Core.Style.Validator.validateFontInfo)
local validateTypographyInfo = require(Parent.Core.Style.Validator.validateTypographyInfo)
local validateColorInfo = require(Parent.Core.Style.Validator.validateColorInfo)
local validateColorToken = require(Parent.Core.Style.Validator.validateColorToken)
local withStyle = require(Parent.Core.Style.withStyle)
local UIBloxConfig = require(Parent.UIBloxConfig)
local v1 = Roact.PureComponent:extend("GenericTextLabel")
v1.validateProps = t.interface({
    maxSize = t.optional(t.Vector2),
    fontStyle = t.union(validateFontInfo, validateTypographyInfo),
    colorStyle = t.union(validateColorInfo, validateColorToken),
    fluidSizing = t.optional(t.boolean),
    openTypeFeatures = t.optional(t.string),
})
v1.defaultProps = {fluidSizing = false, maxSize = Vector2.new(10000, 10000)}

function v1.render(a1)
    -- Line: 51
    -- upvalues: withStyle (val), GetFontFromFontStyle (val), GetTextSize (val), Cryo (val), Roact (val)
    -- upvalues: normalizeFontFace (val), UIBloxConfig (val)
    local Text = a1.props.Text
    local fluidSizing = a1.props.fluidSizing

    return withStyle(function(a1_2)
        -- Line: 55
        -- upvalues: a1 (val), GetFontFromFontStyle (upval), Text (val), GetTextSize (upval), Cryo (upval)
        -- upvalues: Roact (upval), normalizeFontFace (upval), fluidSizing (val), UIBloxConfig (upval)
        local v1, v2, v3
        local fontStyle = a1.props.fontStyle
        local colorStyle = a1.props.colorStyle
        local Color = colorStyle.Color or colorStyle.Color3
        local Transparency = colorStyle.Transparency
        local RichText = a1.props.RichText
        local BaseSize = a1_2.Font.BaseSize
        local FontSize = if not fontStyle.RelativeMinSize then
            fontStyle.FontSize
        else
            BaseSize * fontStyle.RelativeMinSize
        local FontSize_2 = if not fontStyle.RelativeSize then
            fontStyle.FontSize
        else
            BaseSize * fontStyle.RelativeSize
        local v4 = GetFontFromFontStyle(fontStyle)
        local Size = a1.props.Size

        if Size == nil then
            v1 = Text

            if a1.props.TextTruncate == Enum.TextTruncate.AtEnd then
                v1 = v1 .. "..."
            end

            local maxSize = a1.props.maxSize
            v2 = if not a1.props.LineHeight then
                FontSize_2
            else
                FontSize_2 * a1.props.LineHeight
            v3 = GetTextSize(v1, v2, v4, maxSize)
            Size = UDim2.new(0, v3.X, 0, v3.Y)
        end

        v1 = if a1.props.AutomaticSize == nil then
            Size
        else
            if a1.props.AutomaticSize ~= Enum.AutomaticSize.None then nil else Size
        local v5 = a1.props.TextSize or FontSize_2
        v2 = a1.props.AutomaticSize or nil
        local join = Cryo.Dictionary.join
        local props = a1.props
        local v6 = {}
        v6[Roact.Children] = Cryo.None
        v6.fluidSizing = Cryo.None
        v6.fontStyle = Cryo.None
        v6.openTypeFeatures = Cryo.None
        v6.colorStyle = Cryo.None
        v6.maxSize = Cryo.None
        v6.Size = v1
        v6.Text = Text
        v6.Font = Cryo.None
        v6.FontFace = normalizeFontFace(v4)
        v6.TextSize = v5
        v6.AutomaticSize = v2
        v6.TextColor3 = Color
        v6.TextTransparency = Transparency
        v6.TextWrapped = if a1.props.TextWrapped ~= nil then a1.props.TextWrapped else true
        v6.TextScaled = fluidSizing
        v6.BackgroundTransparency = 1
        v6.RichText = RichText
        v3 = join(props, v6)

        if UIBloxConfig.enableOpenTypeSupport and a1.props.openTypeFeatures then
            v3 = Cryo.Dictionary.join(
                v3,
                {OpenTypeFeatures = a1.props.openTypeFeatures}
            )
        end

        return Roact.createElement(
            "TextLabel",
            v3,
            Cryo.Dictionary.join(
                {
                    UITextSizeConstraint = fluidSizing
                        and Roact.createElement(
                            "UITextSizeConstraint",
                            {MaxTextSize = FontSize_2, MinTextSize = FontSize} or nil
                        ),
                },
                a1.props[Roact.Children] or {}
            )
        )
    end)
end

return v1