-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.DividerWithText
-- Decompile time: 1.89 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local React = require(Parent.React)
local GetTextSize = require(Parent.Style).GetTextSize
local normalizeFontFace = (require(Parent.Foundation)).Utility.normalizeFontFace

return function(a1) -- Line: 22; upvalues: GetTextSize (val), React (val), normalizeFontFace (val); types: a1: table
    local X = GetTextSize(
        a1.text,
        a1.fontSize,
        a1.font,
        Vector2.new((1 / 0), a1.fontSize),
        {addTemporaryPadding = false}
    ).X
    local createElement = React.createElement
    local v1 = {BackgroundTransparency = 1, LayoutOrder = a1.layoutOrder}
    local size = if not a1.size then
        UDim2.new(0, a1.width, 0, a1.height)
    else
        a1.size
    v1.Size = size

    return createElement(
        "Frame",
        v1,
        React.createElement(
            "Frame",
            {
                Position = UDim2.new(0, 0, 0.5, 0),
                Size = UDim2.new(0.5, -X / 2 - a1.padding, 0, 1),
                BackgroundTransparency = a1.transparency,
                BackgroundColor3 = a1.color3,
            }
        ),
        React.createElement(
            "Frame",
            {
                Position = UDim2.new(0.5, X / 2 + a1.padding, 0.5, 0),
                Size = UDim2.new(0.5, -X / 2 - a1.padding, 0, 1),
                BackgroundTransparency = a1.transparency,
                BackgroundColor3 = a1.color3,
            }
        ),
        React.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                Position = UDim2.new(0.5, 0, 0.5, 0),
                Text = a1.text,
                TextSize = a1.fontSize,
                FontFace = normalizeFontFace(a1.font),
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center,
                TextTransparency = a1.transparency,
                TextColor3 = a1.color3,
            }
        )
    )
end