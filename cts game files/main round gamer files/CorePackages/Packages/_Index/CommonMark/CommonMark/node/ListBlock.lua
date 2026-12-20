-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.node.ListBlock
-- Decompile time: 0.68 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local Node = require(CommonMark.node.Node)

return {
    new = function(a1) -- Line: 19; upvalues: Node (val); types: a1: string
        local v1 = Node.new(a1, true)
        v1.tight = false

        return v1
    end,
}