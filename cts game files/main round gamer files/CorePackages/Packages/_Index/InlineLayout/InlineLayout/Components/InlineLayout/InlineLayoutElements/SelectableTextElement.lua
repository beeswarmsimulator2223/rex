-- Script path: game:GetService("CorePackages").Packages._Index.InlineLayout.InlineLayout.Components.InlineLayout.InlineLayoutElements.SelectableTextElement
-- Decompile time: 3.67 ms

local Parent = script:FindFirstAncestor("Components").Parent
local Parent_2 = Parent.Parent
local InlineLayoutElements = script:FindFirstAncestor("InlineLayoutElements")
local Dash = require(Parent_2.Dash)
local Foundation = require(Parent_2.Foundation)
local React = require(Parent_2.React)
local BaseTextElement = require(InlineLayoutElements.BaseTextElement)
local getFontFace = require(Parent.Utils.getFontFace)
local View = Foundation.View
local v1 = {}

function mapProps(a1) -- Line: 23; upvalues: Dash (val)
    return Dash.omit(
        a1,
        {"id", "EngineTags"}
    )
end

local function TextElementWrapper(a1) -- Line: 27; upvalues: getFontFace (val), React (val), View (val), Dash (val)
    local v1 = getFontFace(a1.fontStyle)
    local textStyle_2 = if typeof(a1.textStyle) ~= "table" then {} else a1.textStyle
    local viewTags_2 = not (typeof(a1.viewTags) ~= "string") and {[a1.viewTags] = true}
        or a1.viewTags or {}
    local createElement = React.createElement
    local v2 = {
        tag = Dash.join(
            {["size-full-0 auto-y"] = true},
            viewTags_2
        ),
        LayoutOrder = a1.LayoutOrder,
    }
    local v3 = {}
    local createElement_2 = React.createElement
    local v4 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextEditable = false,
        ZIndex = 0,
        TextWrapped = false,
        ClearTextOnFocus = false,
        RichText = false,
        Text = a1.Text,
        FontFace = v1,
    }
    local fontStyle = a1.fontStyle and a1.fontStyle.FontSize
    v4.TextSize = fontStyle
    v4.TextColor3 = textStyle_2.Color3
    v4.TextTransparency = textStyle_2.Transparency
    v4.Size = UDim2.fromScale(1, 0)
    v4.AutomaticSize = Enum.AutomaticSize.Y
    v4.TextXAlignment = Enum.TextXAlignment.Left
    v3.SelectableText = createElement_2("TextBox", v4)

    return createElement(View, v2, v3)
end

function v1.new(a1) -- Line: 60; upvalues: BaseTextElement (val), TextElementWrapper (val), Dash (val)
    return BaseTextElement.new(
        TextElementWrapper,
        Dash.omit(
            a1,
            {"EngineTags"}
        ),
        mapProps
    )
end

return v1