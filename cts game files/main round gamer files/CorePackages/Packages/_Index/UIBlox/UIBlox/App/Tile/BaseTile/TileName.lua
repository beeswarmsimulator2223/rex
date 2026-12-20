-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.BaseTile.TileName
-- Decompile time: 4.88 ms

local Parent = script.Parent.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local Foundation = require(Parent_2.Foundation)
local withStyle = require(Parent.Core.Style.withStyle)
local Images = require(Parent.App.ImageSet.Images)
local Skeleton = Foundation.Skeleton
local ImageTextLabel = require(Parent.Core.Text.ImageTextLabel.ImageTextLabel)
local EmojiTextLabel = require(Parent.Core.Text.EmojiTextLabel.EmojiTextLabel)
local Emoji = require(Parent.Core.Emoji.Enum.Emoji)
local validateFontInfo = require(Parent.Core.Style.Validator.validateFontInfo)
local validateTypographyInfo = require(Parent.Core.Style.Validator.validateTypographyInfo)
local v1 = Roact.PureComponent:extend("ItemTileName")
v1.validateProps = t.strictInterface({
    LayoutOrder = t.optional(t.integer),
    maxHeight = t.intersection(t.number, t.numberMin(0)),
    maxWidth = t.intersection(t.number, t.numberMin(0)),
    name = t.optional(t.string),
    titleIcon = t.optional(t.table),
    nameTextColor = t.optional(t.Color3),
    nameTextTransparency = t.optional(t.number),
    richText = t.optional(t.boolean),
    hasVerifiedBadge = t.optional(t.boolean),
    useMaxHeight = t.optional(t.boolean),
    fluidSizing = t.optional(t.boolean),
    titleFontStyle = t.optional(t.union(validateFontInfo, validateTypographyInfo)),
    horizontalAlignment = t.optional(t.enum(Enum.HorizontalAlignment)),
})

function v1.render(a1)
    -- Line: 63
    -- upvalues: withStyle (val), Roact (val), EmojiTextLabel (val), Emoji (val), Images (val), ImageTextLabel (val)
    -- upvalues: Skeleton (val)
    local LayoutOrder = a1.props.LayoutOrder
    local maxHeight = a1.props.maxHeight
    local maxWidth = a1.props.maxWidth
    local name = a1.props.name
    local titleIcon = a1.props.titleIcon
    local useMaxHeight = a1.props.useMaxHeight
    local fluidSizing = a1.props.fluidSizing
    local hasVerifiedBadge = a1.props.hasVerifiedBadge
    local richText = a1.props.richText
    local Center = if a1.props.horizontalAlignment ~= Enum.HorizontalAlignment.Center then
        nil
    else
        Enum.TextXAlignment.Center

    return withStyle(function(a1_2)
        -- Line: 77
        -- upvalues: a1 (val), name (val), maxWidth (val), maxHeight (val), hasVerifiedBadge (val), Roact (upval)
        -- upvalues: EmojiTextLabel (upval), richText (val), fluidSizing (val), Emoji (upval), LayoutOrder (val)
        -- upvalues: titleIcon (val), Images (upval), ImageTextLabel (upval), Center (val), useMaxHeight (val)
        -- upvalues: Skeleton (upval)
        local Theme = a1_2.Theme
        local Font = a1_2.Font
        local titleFontStyle = a1.props.titleFontStyle or Font.Header2
        local FontSize = if not titleFontStyle.RelativeSize then
            titleFontStyle.FontSize
        else
            Font.BaseSize * titleFontStyle.RelativeSize

        if name == nil then
            return Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = LayoutOrder,
                    Size = UDim2.new(0, maxWidth, 0, maxHeight),
                },
                {
                    FirstLine = Roact.createElement(
                        Skeleton,
                        {Size = UDim2.new(1, 0, 0, FontSize)}
                    ),
                    SecondLine = Roact.createElement(
                        Skeleton,
                        {
                            Position = UDim2.fromOffset(0, FontSize + 4),
                            Size = UDim2.new(0.4, 0, 0, FontSize),
                        }
                    ),
                }
            )
        end

        local v1 = Vector2.new(maxWidth, maxHeight)
        local v2 = {}
        local nameTextColor = a1.props.nameTextColor or Theme.TextEmphasis.Color
        v2.Color = nameTextColor
        local nameTextTransparency = a1.props.nameTextTransparency
            or Theme.TextEmphasis.Transparency
        v2.Transparency = nameTextTransparency

        if hasVerifiedBadge then
            return Roact.createElement(
                EmojiTextLabel,
                {
                    RichText = richText,
                    maxSize = v1,
                    fluidSizing = fluidSizing,
                    emoji = Emoji.Verified,
                    fontStyle = titleFontStyle,
                    colorStyle = v2,
                    Text = name,
                    TextTruncate = Enum.TextTruncate.SplitWord,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    LayoutOrder = LayoutOrder,
                }
            )
        end

        local v3 = titleIcon and titleIcon.ImageRectSize / Images.ImagesResolutionScale
            or Vector2.new(0, 0)

        return Roact.createElement(
            ImageTextLabel,
            {
                padding = 4,
                imageProps = titleIcon
                    and {
                        BackgroundTransparency = 1,
                        Image = titleIcon,
                        ImageColor3 = Theme.IconEmphasis.Color,
                        ImageTransparency = Theme.IconEmphasis.Transparency,
                        Size = UDim2.new(0, v3.X, 0, v3.Y),
                        AnchorPoint = Vector2.new(0, 0),
                        Position = UDim2.new(0, 0, 0, 0),
                    }
                    or nil,
                genericTextLabelProps = {
                    fluidSizing = fluidSizing,
                    fontStyle = titleFontStyle,
                    colorStyle = v2,
                    Text = name,
                    TextTruncate = Enum.TextTruncate.SplitWord,
                    RichText = richText,
                    TextXAlignment = Center,
                },
                frameProps = {BackgroundTransparency = 1, LayoutOrder = LayoutOrder},
                maxSize = v1,
                useMaxHeight = useMaxHeight,
            }
        )
    end)
end

return v1