-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Text.ImageTextLabel.ImageTextLabel
-- Decompile time: 5.11 ms

local Parent = script.Parent.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local Cryo = require(Parent_2.Cryo)
local t = require(Parent_2.t)
local ImageSetComponent = require(Parent.Core.ImageSet.ImageSetComponent)
local GenericTextLabel = require(Parent.Core.Text.GenericTextLabel.GenericTextLabel)
local GetTextSize = require(Parent.Core.Text.GetTextSize)
local GetFontFromFontStyle = require(Parent.Core.Text.GetFontFromFontStyle)
local GetWrappedTextWithIcon = require(Parent.Core.Text.GetWrappedTextWithIcon)
local validateFontInfo = require(Parent.Core.Style.Validator.validateFontInfo)
local validateTypographyInfo = require(Parent.Core.Style.Validator.validateTypographyInfo)
local validateColorInfo = require(Parent.Core.Style.Validator.validateColorInfo)
local withStyle = require(Parent.Core.Style.withStyle)
local v1 = Roact.PureComponent:extend("ImageTextLabel")
v1.validateProps = t.interface({
    imageProps = t.optional(
        t.interface({Size = t.UDim2})
    ),
    genericTextLabelProps = t.interface({
        Text = t.string,
        fontStyle = t.union(validateFontInfo, validateTypographyInfo),
        colorStyle = validateColorInfo,
        fluidSizing = t.optional(t.boolean),
        AnchorPoint = t.None,
        Position = t.None,
        Size = t.None,
        TextXAlignment = t.None,
        TextYAlignment = t.None,
        TextScaled = t.None,
        maxSize = t.None,
        richText = t.optional(t.boolean),
    }),
    frameProps = t.optional(
        t.interface({Size = t.None})
    ),
    maxSize = t.optional(t.Vector2),
    padding = t.optional(t.number),
})
v1.defaultProps = {padding = 0, maxSize = Vector2.new(10000, 10000), frameProps = {}}

function v1.render(a1)
    -- Line: 69
    -- upvalues: withStyle (val), GetFontFromFontStyle (val), GetWrappedTextWithIcon (val), GetTextSize (val)
    -- upvalues: Roact (val), Cryo (val), ImageSetComponent (val), GenericTextLabel (val)
    local genericTextLabelProps = a1.props.genericTextLabelProps
    local imageProps = a1.props.imageProps
    local frameProps = a1.props.frameProps
    local padding = a1.props.padding
    local Text = a1.props.genericTextLabelProps.Text
    local maxSize = a1.props.maxSize
    local useMaxHeight = a1.props.useMaxHeight
    local richText = a1.props.richText

    return (withStyle(function(a1_2)
        -- Line: 79
        -- upvalues: genericTextLabelProps (val), GetFontFromFontStyle (upval), imageProps (val), Text (ref)
        -- upvalues: GetWrappedTextWithIcon (upval), padding (val), GetTextSize (upval), maxSize (val)
        -- upvalues: useMaxHeight (val), Roact (upval), Cryo (upval), frameProps (val), ImageSetComponent (upval)
        -- upvalues: GenericTextLabel (upval), a1 (val), richText (val)
        local fontStyle = genericTextLabelProps.fontStyle
        local BaseSize = a1_2.Font.BaseSize
        local FontSize = if not fontStyle.RelativeSize then
            fontStyle.FontSize
        else
            BaseSize * fontStyle.RelativeSize
        local v1 = GetFontFromFontStyle(fontStyle)

        if imageProps then
            Text = GetWrappedTextWithIcon(Text, FontSize, v1, imageProps.Size.X.Offset, padding)
        end

        local v2 = GetTextSize(Text, FontSize, v1, Vector2.new(maxSize.X, maxSize.Y))
        local Y = useMaxHeight and maxSize.Y or v2.Y
        local createElement = Roact.createElement
        local v3 = Cryo.Dictionary.join(
            frameProps,
            {Size = UDim2.new(0, v2.X, 0, Y)}
        )
        local v4 = {
            Icon = if not imageProps then
                nil
            else
                Roact.createElement(ImageSetComponent.Label, imageProps),
        }
        local createElement_2 = Roact.createElement
        local join_2 = Cryo.Dictionary.join
        local v5 = {
            Text = Text,
            AnchorPoint = Vector2.new(0, 0),
            Position = UDim2.new(0, 0, 0, 0),
            Size = UDim2.new(1, 0, 1, 0),
        }
        local TextXAlignment = genericTextLabelProps.TextXAlignment or Enum.TextXAlignment.Left
        v5.TextXAlignment = TextXAlignment
        v5.TextYAlignment = Enum.TextYAlignment.Top
        v5.fluidSizing = if not imageProps then a1.props.fluidSizing else false
        v5.maxSize = maxSize
        v5.RichText = richText
        v4.Name = createElement_2(GenericTextLabel, join_2(genericTextLabelProps, v5))

        return createElement("Frame", v3, v4)
    end))
end

return v1