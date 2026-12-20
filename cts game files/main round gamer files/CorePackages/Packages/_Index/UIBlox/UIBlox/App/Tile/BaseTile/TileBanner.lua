-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.BaseTile.TileBanner
-- Decompile time: 1.68 ms

local Parent = script.Parent.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local normalizeFontFace = require(Parent_2.Foundation).Utility.normalizeFontFace
local withStyle = require(Parent.Core.Style.withStyle)
local v1 = Roact.PureComponent:extend("TileBanner")
v1.validateProps = t.strictInterface({bannerText = t.string})

function v1.render(a1) -- Line: 23; upvalues: withStyle (val), Roact (val), normalizeFontFace (val)
    local bannerText = a1.props.bannerText
    return withStyle(function(a1) -- Line: 26; upvalues: Roact (upval), normalizeFontFace (upval), bannerText (val)
        local Font = a1.Font
        local Theme = a1.Theme

        return Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                BackgroundColor3 = Theme.SystemPrimaryDefault.Color,
                BackgroundTransparency = Theme.SystemPrimaryDefault.Transparency,
                Size = UDim2.new(1, 0, 0, 6 + Font.CaptionBody.RelativeSize * Font.BaseSize),
            },
            {
                TextLabel = Roact.createElement(
                    "TextLabel",
                    {
                        BackgroundTransparency = 1,
                        FontFace = normalizeFontFace(Font.CaptionBody.Font),
                        TextSize = Font.CaptionBody.RelativeSize * Font.BaseSize,
                        Text = bannerText,
                        TextColor3 = Theme.SystemPrimaryContent.Color,
                        TextTransparency = Theme.SystemPrimaryContent.Transparency,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        TextXAlignment = Enum.TextXAlignment.Center,
                        Size = UDim2.new(1, 0, 1, 0),
                    }
                ),
            }
        )
    end)
end

return v1