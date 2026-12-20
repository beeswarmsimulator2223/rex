-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.isNodeBlock
-- Decompile time: 0.95 ms

local Markdown = script:FindFirstAncestor("Markdown")
local NodeType = require(Markdown.Enums.NodeType)

require(Markdown.Types)

return function(a1) -- Line: 5; upvalues: NodeType (val)
    local v1 = false

    if a1.name ~= "TAG" then
        v1 = true

        if a1.type ~= NodeType.Block then
            v1 = a1.type == NodeType.TextBlock
        end
    end

    return v1
end