-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Emoji.Emoji
-- Decompile time: 1.19 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent.Parent.Parent
local React = require(Parent.React)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local Emoji = require(Parent_2.Enum.Emoji)
local constants = require(Parent_2.constants)

local function getEmojiString(a1) -- Line: 22; upvalues: Emoji (val), constants (val); types: a1: string
    if Emoji.isEnumValue(a1) then
        return constants[a1.rawValue()]
    end

    return ""
end

return function(a1)
    -- Line: 30
    -- upvalues: React (val), Emoji (val), constants (val), normalizeFontFace (val)
    -- types: a1: table
    local createElement = React.createElement
    local v1 = if not a1.onActivated then "TextLabel" else "TextButton"
    local v2 = {Size = UDim2.fromScale(0, 1)}
    local emoji = a1.emoji
    v2.Text = if not Emoji.isEnumValue(emoji) then "" else constants[emoji.rawValue()]
    v2.TextColor3 = Color3.fromHex("#fff")
    v2.AutomaticSize = Enum.AutomaticSize.X
    v2.FontFace = normalizeFontFace(a1.textFont)
    v2.TextSize = a1.textSize
    v2.Position = a1.Position
    v2.BackgroundTransparency = 1
    v2[React.Event.Activated] = a1.onActivated

    return createElement(v1, v2)
end