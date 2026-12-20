-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Parsers.getNodeType
-- Decompile time: 0.64 ms

local Markdown = script:FindFirstAncestor("Markdown")
require(Markdown.Types)

local NodeType = require(Markdown.Enums.NodeType)

return function(a1, a2) -- Line: 8; upvalues: NodeType (val); types: a1: string
    local v1 = a2.nodeConfiguration[a1]

    if v1 then
        return v1.type
    end

    warn((("No node configuration found for %*"):format(a1)))

    return NodeType.Block
end