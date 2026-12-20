-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.node.IndentedCodeBlock
-- Decompile time: 0.52 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local Node = require(CommonMark.node.Node)

return function() -- Line: 14; upvalues: Node (val)
    local v1 = Node.new("IndentedCodeBlock", true)
    v1.literal = nil

    return v1
end