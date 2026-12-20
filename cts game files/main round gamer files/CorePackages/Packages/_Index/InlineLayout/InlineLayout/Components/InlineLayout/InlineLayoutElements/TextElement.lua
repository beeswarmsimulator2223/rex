-- Script path: game:GetService("CorePackages").Packages._Index.InlineLayout.InlineLayout.Components.InlineLayout.InlineLayoutElements.TextElement
-- Decompile time: 1.72 ms

local Parent = script:FindFirstAncestor("Components").Parent.Parent
local InlineLayoutElements = script:FindFirstAncestor("InlineLayoutElements")
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local BaseTextElement = require(InlineLayoutElements.BaseTextElement)
local Text = Foundation.Text
local v1 = {}

function mapProps(a1) -- Line: 17; upvalues: Dash (val)
    return Dash.join(
        Dash.omit(
            a1,
            {"id", "EngineTags"}
        ),
        {
            TextXAlignment = Enum.TextXAlignment.Left,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        }
    )
end

function v1.new(a1) -- Line: 27; upvalues: BaseTextElement (val), Text (val)
    return BaseTextElement.new(Text, a1, mapProps)
end

return v1