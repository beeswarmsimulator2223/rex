-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.ExperienceTileMetadata.TextFooter
-- Decompile time: 2.81 ms

local Parent_4 = script.Parent
local Parent = Parent_4.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local React = require(Parent_3.React)
local normalizeFontFace = require(Parent_3.Foundation).Utility.normalizeFontFace
local useStyle = require(Parent_2.Core.Style.useStyle)

require(Parent.Style.StyleTypes)
require(Parent.Style.Fonts)

local FooterFrame = require(Parent_4.FooterFrame)

local function getStyleProps(a1, a2) -- Line: 36; types: a1: table?
    local v1 = a1 or {}
    local v2 = {cornerRadius = v1.cornerRadius}
    local textColor = v1.textColor or a2.Theme.TextMuted
    v2.textColor = textColor
    v2.backgroundColor = v1.backgroundColor
    local textXAlignment = v1.textXAlignment or Enum.TextXAlignment.Left
    v2.textXAlignment = textXAlignment
    local textFont = v1.textFont or a2.Font.CaptionBody
    v2.textFont = textFont

    return v2
end

return function(a1)
    -- Line: 47
    -- upvalues: useStyle (val), getStyleProps (val), React (val), FooterFrame (val), normalizeFontFace (val)
    local v1 = useStyle()
    local Font = v1.Font
    local v2 = getStyleProps(a1.styleProps, v1)
    local cornerRadius = v2.cornerRadius
    local textColor = v2.textColor
    local backgroundColor = v2.backgroundColor
    local textXAlignment = v2.textXAlignment
    local textFont = v2.textFont

    return React.createElement(
        FooterFrame,
        a1,
        {
            Text = React.createElement(
                "TextLabel",
                {
                    BorderSizePixel = 0,
                    Size = UDim2.fromScale(1, 1),
                    BackgroundColor3 = if not backgroundColor then nil else backgroundColor.Color,
                    BackgroundTransparency = if not backgroundColor then 1 else backgroundColor.Transparency,
                    Text = a1.text,
                    TextXAlignment = textXAlignment,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    FontFace = normalizeFontFace(textFont.Font),
                    TextSize = Font.BaseSize * textFont.RelativeSize,
                    TextColor3 = textColor.Color,
                    TextTransparency = textColor.Transparency,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                },
                {
                    UICorner = if not cornerRadius then
                        nil
                    else
                        React.createElement(
                            "UICorner",
                            {CornerRadius = UDim.new(0, cornerRadius)}
                        ),
                }
            ),
        }
    )
end