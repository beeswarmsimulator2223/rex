-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText.Renderer.InlineElements.IconElement
-- Decompile time: 1.32 ms

local Parent = script:FindFirstAncestor("InlineRichText").Parent
local Cryo = require(Parent.Cryo)
local InlineLayout = require(Parent.InlineLayout)
local Foundation = require(Parent.Foundation)
local RenderableInlineElement = InlineLayout.Components.InlineLayoutElements.RenderableInlineElement
local Icon = Foundation.Icon
local v1 = {}

local function mapProps(a1) -- Line: 13; upvalues: Cryo (val)
    return Cryo.Dictionary.omit(a1, "id", "Size")
end

function v1.new(a1)
    -- Line: 25
    -- upvalues: RenderableInlineElement (val), Icon (val), Cryo (val), mapProps (val)
    -- types: a1: table
    return RenderableInlineElement.new(
        Icon,
        Cryo.Dictionary.join(
            a1,
            {Size = UDim2.fromOffset(a1.size, a1.size)}
        ),
        mapProps
    )
end

return v1