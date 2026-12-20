-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText.Renderer.NodeRenderers.HardbreakRenderer
-- Decompile time: 0.39 ms

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local Parent = InlineRichText.Parent
local HardBreakElement = require(Parent.InlineLayout).Components.InlineLayoutElements.HardBreakElement

require(InlineRichText.Types)

return function(a1, a2) -- Line: 9; upvalues: HardBreakElement (val)
    return {HardBreakElement}
end