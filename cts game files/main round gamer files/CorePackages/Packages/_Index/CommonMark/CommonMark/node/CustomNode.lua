-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.node.CustomNode
-- Decompile time: 0.49 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local Node = require(CommonMark.node.Node)

return {
    new = function(a1) -- Line: 19; upvalues: Node (val); types: a1: string
        return Node.new(a1, false)
    end,
}