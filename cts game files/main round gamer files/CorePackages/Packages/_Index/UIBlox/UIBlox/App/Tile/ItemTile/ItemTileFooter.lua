-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.ItemTile.ItemTileFooter
-- Decompile time: 3.94 ms

local Parent = script.Parent.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local Foundation = require(Parent_2.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local withStyle = require(Parent.Core.Style.withStyle)
local Images = require(Parent.App.ImageSet.Images)
local Skeleton = Foundation.Skeleton
local ImageSetComponent = require(Parent.Core.ImageSet.ImageSetComponent)
local v1 = Roact.PureComponent:extend("ItemTileFooter")
v1.validateProps = t.strictInterface({priceText = t.optional(t.string), isOwned = t.optional(t.boolean)})

function v1.render(a1)
    -- Line: 31
    -- upvalues: Images (val), withStyle (val), Roact (val), Skeleton (val), ImageSetComponent (val)
    -- upvalues: normalizeFontFace (val)
    local priceText = a1.props.priceText
    local isOwned = a1.props.isOwned
    local u8 = Images["icons/common/robux_small"]

    if isOwned then
        u8 = Images["icons/status/item/owned"]
    end

    return (withStyle(function(a1)
        -- Line: 39
        -- upvalues: u8 (ref), Images (upval), priceText (val), isOwned (val), Roact (upval), Skeleton (upval)
        -- upvalues: ImageSetComponent (upval), normalizeFontFace (upval)
        local Font = a1.Font.SubHeader1.Font
        local v1 = a1.Font.BaseSize * a1.Font.SubHeader1.RelativeSize
        local Theme = a1.Theme
        local v2 = u8.ImageRectSize / Images.ImagesResolutionScale
        local v3 = priceText and tonumber((priceText:sub(1, 1)))
        local v4 = priceText and (v3 or isOwned)
        local v5 = 0

        if v4 then
            v5 = v2.X + 4
        end

        return Roact.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
            {
                Shimmer = not priceText
                    and Roact.createElement(
                        Skeleton,
                        {Size = UDim2.new(0.8, 0, 0, v1)}
                    ),
                icon = v4
                    and Roact.createElement(
                        ImageSetComponent.Label,
                        {
                            BackgroundTransparency = 1,
                            Image = u8,
                            ImageColor3 = Theme.IconEmphasis.Color,
                            ImageTransparency = Theme.IconEmphasis.Transparency,
                            Size = UDim2.new(0, v2.X, 0, v2.Y),
                        }
                    ),
                TextLabel = priceText
                    and Roact.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            AnchorPoint = Vector2.new(1, 0),
                            Position = UDim2.new(1, 0, 0, 0),
                            Size = UDim2.new(1, -v5, 1, 0),
                            FontFace = normalizeFontFace(Font),
                            TextColor3 = Theme.SecondaryContent.Color,
                            TextTransparency = Theme.SecondaryContent.Transparency,
                            TextSize = v1,
                            Text = priceText,
                            TextTruncate = Enum.TextTruncate.AtEnd,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextYAlignment = Enum.TextYAlignment.Top,
                        }
                    ),
            }
        )
    end))
end

return v1