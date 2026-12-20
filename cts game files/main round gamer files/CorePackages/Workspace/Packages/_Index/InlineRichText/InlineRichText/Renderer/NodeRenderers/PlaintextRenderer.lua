-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText.Renderer.NodeRenderers.PlaintextRenderer
-- Decompile time: 0.32 ms

local InlineRichText = script:FindFirstAncestor("InlineRichText")
require(InlineRichText.Types)

return function(a1, a2) -- Line: 5
    return {{text = a1.text, engineTags = {}}}
end