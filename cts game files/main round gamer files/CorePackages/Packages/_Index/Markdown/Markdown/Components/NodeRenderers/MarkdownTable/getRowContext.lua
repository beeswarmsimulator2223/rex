-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Components.NodeRenderers.MarkdownTable.getRowContext
-- Decompile time: 0.40 ms

local Markdown = script:FindFirstAncestor("Markdown")
local mergeContexts = require(Markdown.Utils.mergeContexts)

require(Markdown.Types)

return function(a1, a2) -- Line: 6; upvalues: mergeContexts (val)
    if a1.name == "TABLE_HEADER" then
        return mergeContexts(
            a2,
            {textStyles = {bold = true}}
        )
    end

    return a2
end