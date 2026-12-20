-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.ItemTile.ItemRestrictionStatus
-- Decompile time: 7.02 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local t = require(Parent_3.t)
local normalizeFontFace = require(Parent_3.Foundation).Utility.normalizeFontFace
local withStyle = require(Parent_2.Core.Style.withStyle)
local GetTextSize = require(Parent_2.Core.Text.GetTextSize)
local Images = require(Parent_2.App.ImageSet.Images)
local ImageSetComponent = require(Parent_2.Core.ImageSet.ImageSetComponent)
local ItemTileEnums = require(Parent.Enum.ItemTileEnums)
local v1 = Roact.PureComponent:extend("ItemRestrictionStatus")
local u49 = Vector2.new(50, 20)
local u53 = Vector2.new(8, 8)
v1.validateProps = t.strictInterface({
    restrictionTypes = t.map(ItemTileEnums.Restriction.isEnumValue, t.boolean),
    restrictionInfo = t.optional(t.table),
})

local function getAdditionalText(a1, a2) -- Line: 35; upvalues: ItemTileEnums (val)
    local v1 = ""

    if a1[ItemTileEnums.Restriction.LimitedUnique] then
        v1 = "#"
    end

    if a1[ItemTileEnums.Restriction.Collectible] then
        return "#"
    end

    if a2 and a2.limitedSerialNumber then
        v1 = v1 .. " " .. a2.limitedSerialNumber
    end

    return v1
end

local function getRestrictionIcon(a1) -- Line: 53; upvalues: ItemTileEnums (val), Images (val)
    if a1[ItemTileEnums.Restriction.Collectible] then
        return Images["icons/status/item/limited"]
    end

    if not a1[ItemTileEnums.Restriction.Limited]
        and not a1[ItemTileEnums.Restriction.LimitedUnique] then
        return nil
    end

    return Images["icons/status/item/limited"]
end

function v1.render(a1)
    -- Line: 68
    -- upvalues: withStyle (val), ItemTileEnums (val), GetTextSize (val), u49 (val), Images (val), u53 (val)
    -- upvalues: Roact (val), ImageSetComponent (val), normalizeFontFace (val)
    return withStyle(function(a1_2)
        -- Line: 69
        -- upvalues: a1 (val), ItemTileEnums (upval), GetTextSize (upval), u49 (upval), Images (upval), u53 (upval)
        -- upvalues: Roact (upval), ImageSetComponent (upval), normalizeFontFace (upval)
        local v1
        local Theme = a1_2.Theme
        local Font = a1_2.Font
        local Tokens = a1_2.Tokens
        local restrictionInfo = a1.props.restrictionInfo
        local restrictionTypes = a1.props.restrictionTypes
        local v2 = ""

        if restrictionTypes[ItemTileEnums.Restriction.LimitedUnique] then
            v2 = "#"
        end

        if not restrictionTypes[ItemTileEnums.Restriction.Collectible] then
            if restrictionInfo and restrictionInfo.limitedSerialNumber then
                v2 = v2 .. " " .. restrictionInfo.limitedSerialNumber
            end

            v1 = v2
        else
            v1 = "#"
        end

        local Font_2 = Font.CaptionHeader.Font
        local v3 = Font.BaseSize * Font.CaptionHeader.RelativeSize
        local v4 = GetTextSize(v1, v3, Font_2, u49)
        local v5 = if not restrictionTypes[ItemTileEnums.Restriction.Collectible] then
            if restrictionTypes[ItemTileEnums.Restriction.Limited] then
                Images["icons/status/item/limited"]
            else
                if not restrictionTypes[ItemTileEnums.Restriction.LimitedUnique] then
                    nil
                else
                    Images["icons/status/item/limited"]
        else
            Images["icons/status/item/limited"]
        local v6 = v5 and v5.ImageRectSize / Images.ImagesResolutionScale
            or Vector2.new(0, 0)

        return Roact.createElement(
            ImageSetComponent.Label,
            {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0, 1),
                Image = Images["component_assets/circle_17"],
                ImageColor3 = Theme.UIDefault.Color,
                ImageTransparency = Theme.UIDefault.Transparency,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = Rect.new(8, 8, 9, 9),
                Position = UDim2.new(0, Tokens.Size.Size_200, 1, -Tokens.Size.Size_200),
                Size = UDim2.new(0, v6.X + v4.X + u53.X, 0, (math.max(v6.Y, v4.Y)) + u53.Y),
            },
            {
                Icon = v5
                    and Roact.createElement(
                        ImageSetComponent.Label,
                        {
                            BackgroundTransparency = 1,
                            AnchorPoint = Vector2.new(0, 0.5),
                            Image = v5,
                            ImageColor3 = Theme.IconEmphasis.Color,
                            ImageTransparency = Theme.IconEmphasis.Transparency,
                            Position = UDim2.new(0, u53.X / 2, 0.5, 0),
                            Size = UDim2.new(0, v6.X, 0, v6.Y),
                        }
                    ),
                Text = Roact.createElement(
                    "TextLabel",
                    {
                        BackgroundTransparency = 1,
                        FontFace = normalizeFontFace(Font_2),
                        TextSize = v3,
                        Text = v1,
                        TextColor3 = Theme.TextMuted.Color,
                        TextTransparency = Theme.TextMuted.TextTransparency,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        TextXAlignment = Enum.TextXAlignment.Center,
                        TextYAlignment = Enum.TextYAlignment.Center,
                        Position = UDim2.new(0, v6.X, 0, 0),
                        Size = UDim2.new(0, v4.X + 10, 1, 0),
                    }
                ),
            }
        )
    end)
end

return v1