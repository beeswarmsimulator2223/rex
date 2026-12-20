-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.ItemTile.ItemTileStatus
-- Decompile time: 3.43 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local t = require(Parent_3.t)
local normalizeFontFace = require(Parent_3.Foundation).Utility.normalizeFontFace
local withStyle = require(Parent_2.Core.Style.withStyle)
local GetTextSize = require(Parent_2.Core.Text.GetTextSize)
local GetFontFromFontStyle = require(Parent_2.Core.Text.GetFontFromFontStyle)
local Images = require(Parent_2.App.ImageSet.Images)
local ImageSetComponent = require(Parent_2.Core.ImageSet.ImageSetComponent)
local ItemTileEnums = require(Parent.Enum.ItemTileEnums)
local v1 = Roact.PureComponent:extend("ItemTileStatus")
local u54 = Vector2.new(50, 20)
local u58 = Vector2.new(10, 6)
v1.validateProps = t.strictInterface({statusText = t.string, statusStyle = ItemTileEnums.StatusStyle.isEnumValue})

local function getStyle(a1, a2) -- Line: 33; upvalues: ItemTileEnums (val)
    if a2 == ItemTileEnums.StatusStyle.Info then
        return {Background = a1.SystemPrimaryDefault, Text = a1.SystemPrimaryContent}
    end

    if a2 == ItemTileEnums.StatusStyle.Alert then
        return {Background = a1.Alert, Text = a1.TextEmphasis}
    end

    return {Background = a1.SystemPrimaryDefault, Text = a1.SystemPrimaryContent}
end

function v1.render(a1)
    -- Line: 52
    -- upvalues: withStyle (val), GetFontFromFontStyle (val), GetTextSize (val), u54 (val), getStyle (val), Roact (val)
    -- upvalues: ImageSetComponent (val), Images (val), u58 (val), normalizeFontFace (val)
    return withStyle(function(a1_2)
        -- Line: 53
        -- upvalues: a1 (val), GetFontFromFontStyle (upval), GetTextSize (upval), u54 (upval), getStyle (upval)
        -- upvalues: Roact (upval), ImageSetComponent (upval), Images (upval), u58 (upval), normalizeFontFace (upval)
        local Theme = a1_2.Theme
        local Font = a1_2.Font
        local Tokens = a1_2.Tokens
        local statusText = a1.props.statusText
        local statusStyle = a1.props.statusStyle
        local v1 = GetFontFromFontStyle(Font.CaptionHeader)
        local v2 = Font.BaseSize * Font.CaptionHeader.RelativeSize
        local v3 = GetTextSize(statusText, v2, v1, u54)
        local v4 = getStyle(Theme, statusStyle)

        return Roact.createElement(
            ImageSetComponent.Label,
            {
                BackgroundTransparency = 1,
                Image = Images["component_assets/circle_17"],
                ImageColor3 = v4.Background.Color,
                ImageTransparency = v4.Background.Transparency,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = Rect.new(8, 8, 9, 9),
                Position = UDim2.new(0, Tokens.Size.Size_200, 0, Tokens.Size.Size_200),
                Size = UDim2.new(0, v3.X + u58.X, 0, v3.Y + u58.Y),
            },
            {
                Text = Roact.createElement(
                    "TextLabel",
                    {
                        BackgroundTransparency = 1,
                        FontFace = normalizeFontFace(v1),
                        TextSize = v2,
                        Text = statusText,
                        TextColor3 = v4.Text.Color,
                        TextTransparency = v4.Text.TextTransparency,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        TextXAlignment = Enum.TextXAlignment.Center,
                        TextYAlignment = Enum.TextYAlignment.Center,
                        Size = UDim2.new(1, 0, 1, 0),
                    }
                ),
            }
        )
    end)
end

return v1