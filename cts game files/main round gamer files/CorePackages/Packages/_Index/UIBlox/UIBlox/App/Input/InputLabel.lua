-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Input.InputLabel
-- Decompile time: 2.36 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Translator = require(Parent.Translations.Translator)
local React = require(Parent_2.React)
local normalizeFontFace = require(Parent_2.Foundation).Utility.normalizeFontFace
local useStyle = require(Parent.Core.Style.useStyle)

local function labelText(a1, a2)
    -- Line: 23
    -- upvalues: React (val), Translator (val)
    -- types: a1: string, a2: boolean?
    if a2 ~= nil and a2 ~= React.None then
        if a2 then
            return a1 .. "*"
        end

        return (Translator:FormatByKey(
            "CommonUI.Controls.Input.Optional",
            {inputLabel = a1}
        ))
    end

    return a1
end

return function(a1)
    -- Line: 33
    -- upvalues: useStyle (val), React (val), Translator (val), normalizeFontFace (val)
    -- types: a1: table
    local v1 = useStyle()
    local BodySmall = v1.Tokens.Typography.BodySmall
    local Default = v1.Tokens.Color.Content.Default
    local createElement = React.createElement
    local v2 = {TextWrapped = true, BackgroundTransparency = 1}
    local text = a1.text
    local required = a1.required
    v2.Text = if required == nil or required == React.None then
        text
    else
        if not required then
            Translator:FormatByKey(
                "CommonUI.Controls.Input.Optional",
                {inputLabel = text}
            )
        else
            text .. "*"
    v2.TextTransparency = Default.Transparency
    v2.TextXAlignment = Enum.TextXAlignment.Left
    v2.TextYAlignment = Enum.TextYAlignment.Top
    v2.TextColor3 = Default.Color3
    v2.FontFace = normalizeFontFace(BodySmall.Font)
    v2.TextSize = BodySmall.FontSize
    v2.LineHeight = BodySmall.LineHeight
    v2.Size = UDim2.new(1, 0, 0, 0)
    v2.AutomaticSize = Enum.AutomaticSize.Y
    v2.LayoutOrder = a1.LayoutOrder

    return createElement("TextLabel", v2)
end