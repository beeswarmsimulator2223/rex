-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.ItemSplitTile.ItemSplitTileFooter
-- Decompile time: 4.42 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local t = require(Parent_3.t)
local Foundation = require(Parent_3.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local withStyle = require(Parent_2.Core.Style.withStyle)
local Images = require(Parent_2.App.ImageSet.Images)
local Skeleton = Foundation.Skeleton
local ImageSetComponent = require(Parent_2.Core.ImageSet.ImageSetComponent)
local IconSize = require(Parent.ImageSet.Enum.IconSize)
local getIconSizeUDim2 = require(Parent.ImageSet.getIconSizeUDim2)
local v1 = Roact.PureComponent:extend("ItemSplitTileFooter")
v1.validateProps = t.strictInterface({
    priceText = t.optional(t.string),
    isOwned = t.optional(t.boolean),
    layoutOrder = t.optional(t.number),
})

function v1.render(a1)
    -- Line: 34
    -- upvalues: Images (val), withStyle (val), getIconSizeUDim2 (val), IconSize (val), Roact (val), Skeleton (val)
    -- upvalues: ImageSetComponent (val), normalizeFontFace (val)
    local priceText = a1.props.priceText
    local isOwned = a1.props.isOwned
    local u8 = if not isOwned then
        Images["icons/common/robux_small"]
    else
        Images["icons/status/item/owned"]

    return withStyle(function(a1_2)
        -- Line: 39
        -- upvalues: priceText (val), isOwned (val), getIconSizeUDim2 (upval), IconSize (upval), Roact (upval), a1 (val)
        -- upvalues: Skeleton (upval), ImageSetComponent (upval), u8 (val), normalizeFontFace (upval)
        local Font = a1_2.Font.Body.Font
        local v1 = a1_2.Font.BaseSize * a1_2.Font.Body.RelativeSize
        local Theme = a1_2.Theme
        local v2 = priceText and tonumber((priceText:sub(1, 1))) or priceText == "--"
        local v3 = priceText and (v2 or isOwned)
        local v4 = getIconSizeUDim2(IconSize.Small)
        local v5 = if not v3 then 0 else v4.Width.Offset + 4

        return Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, v1),
                LayoutOrder = a1.props.layoutOrder,
            },
            {
                Shimmer = if priceText then
                    nil
                else
                    Roact.createElement(
                        Skeleton,
                        {Size = UDim2.new(0.8, 0, 0, v1)}
                    ),
                Icon = v3
                    and Roact.createElement(
                        ImageSetComponent.Label,
                        {
                            BackgroundTransparency = 1,
                            Image = u8,
                            ImageColor3 = Theme.TextMuted.Color,
                            ImageTransparency = Theme.TextMuted.Transparency,
                            Size = v4,
                            Position = UDim2.new(0, 0, 0.5, 0),
                            AnchorPoint = Vector2.new(0, 0.5),
                        }
                    ),
                TextLabel = priceText
                    and Roact.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            Position = UDim2.new(0, v5, 0, 0),
                            Size = UDim2.new(1, -v5, 1, 0),
                            FontFace = normalizeFontFace(Font),
                            TextColor3 = Theme.TextMuted.Color,
                            TextTransparency = Theme.TextMuted.Transparency,
                            TextSize = v1,
                            Text = priceText,
                            TextTruncate = Enum.TextTruncate.AtEnd,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextYAlignment = Enum.TextYAlignment.Center,
                        }
                    ),
            }
        )
    end)
end

return v1