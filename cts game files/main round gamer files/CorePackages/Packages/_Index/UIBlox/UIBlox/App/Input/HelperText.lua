-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Input.HelperText
-- Decompile time: 1.27 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local normalizeFontFace = require(Parent_2.Foundation).Utility.normalizeFontFace
local useStyle = require(Parent.Core.Style.useStyle)

return function(a1) -- Line: 20; upvalues: useStyle (val), React (val), normalizeFontFace (val); types: a1: table
    local v1 = useStyle()
    local CaptionSmall = v1.Tokens.Typography.CaptionSmall
    local Foreground = if not a1.error then
        v1.Tokens.Color.Content.Default
    else
        v1.Tokens.Color.ActionAlert.Foreground

    return React.createElement(
        "TextLabel",
        {
            TextWrapped = true,
            BackgroundTransparency = 1,
            Text = a1.text,
            TextTransparency = Foreground.Transparency,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
            TextColor3 = Foreground.Color3,
            FontFace = normalizeFontFace(CaptionSmall.Font),
            TextSize = CaptionSmall.FontSize,
            LineHeight = CaptionSmall.LineHeight,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = a1.LayoutOrder,
        }
    )
end