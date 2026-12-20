-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText.Renderer.NodeRenderers.TextSpanRenderer
-- Decompile time: 0.84 ms

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local Parent = InlineRichText.Parent
local Cryo = require(Parent.Cryo)
local TextElement = require(Parent.InlineLayout).Components.InlineLayoutElements.TextElement

require(InlineRichText.Types)

return function(a1, a2) -- Line: 10; upvalues: Cryo (val), TextElement (val)
    return Cryo.List.map(
        a2.processChildren(a1, a2),
        function(a1, a2_2) -- Line: 12; upvalues: TextElement (upval), a2 (val)
            return TextElement.new({
                LayoutOrder = a2_2,
                EngineTags = a1.engineTags,
                Text = a1.text,
                fontStyle = a2.styles.fontStyle,
                textStyle = a2.styles.textStyle,
            })
        end
    )
end