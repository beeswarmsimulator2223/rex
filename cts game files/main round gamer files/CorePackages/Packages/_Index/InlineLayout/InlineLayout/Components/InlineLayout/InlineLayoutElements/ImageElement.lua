-- Script path: game:GetService("CorePackages").Packages._Index.InlineLayout.InlineLayout.Components.InlineLayout.InlineLayoutElements.ImageElement
-- Decompile time: 0.79 ms

local Parent = script:FindFirstAncestor("Components").Parent.Parent
local InlineLayoutElements = script:FindFirstAncestor("InlineLayoutElements")
local Foundation = require(Parent.Foundation)
local Dash = require(Parent.Dash)
local RenderableInlineElement = require(InlineLayoutElements.RenderableInlineElement)
local Image = Foundation.Image
local v1 = {}

local function mapProps(a1) -- Line: 13; upvalues: Dash (val)
    return Dash.omit(
        a1,
        {"id"}
    )
end

function v1.new(a1)
    -- Line: 17
    -- upvalues: RenderableInlineElement (val), Image (val), mapProps (val)
    -- types: a1: table
    return RenderableInlineElement.new(Image, a1, mapProps)
end

return v1