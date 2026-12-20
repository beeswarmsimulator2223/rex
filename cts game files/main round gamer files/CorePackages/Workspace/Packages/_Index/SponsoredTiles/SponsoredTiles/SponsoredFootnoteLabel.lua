-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SponsoredTiles.SponsoredTiles.SponsoredFootnoteLabel
-- Decompile time: 2.15 ms

local Parent = script:FindFirstAncestor("SponsoredTiles").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace

return function(a1) -- Line: 19; upvalues: useTokens (val), normalizeFontFace (val), React (val); types: a1: table
    local v1 = useTokens()
    local CaptionSmall = v1.Typography.CaptionSmall
    local Size_400 = v1.Size.Size_400
    local v2 = normalizeFontFace(CaptionSmall.Font)
    local createElement = React.createElement
    local v3 = {
        BackgroundTransparency = 1,
        TextWrapped = true,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, Size_400),
        LayoutOrder = a1.layoutOrder,
        Text = a1.text,
        TextSize = CaptionSmall.FontSize,
        LineHeight = Size_400 / CaptionSmall.FontSize,
        FontFace = Font.new(v2.Family, Enum.FontWeight.Regular, v2.Style),
    }
    local textColor = a1.textColor or v1.DarkMode.Content.Muted.Color3
    v3.TextColor3 = textColor
    local textXAlignment = a1.textXAlignment or Enum.TextXAlignment.Left
    v3.TextXAlignment = textXAlignment
    v3.TextTruncate = Enum.TextTruncate.SplitWord

    return createElement(
        "TextLabel",
        v3,
        {
            UISizeConstraint = React.createElement(
                "UISizeConstraint",
                {MaxSize = Vector2.new(a1.maxWidth or (1 / 0), Size_400 * 2)}
            ),
        }
    )
end