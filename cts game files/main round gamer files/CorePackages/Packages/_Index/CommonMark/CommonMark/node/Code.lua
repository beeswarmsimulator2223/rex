-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.node.Code
-- Decompile time: 0.45 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local Node = require(CommonMark.node.Node)

return function(a1) -- Line: 16; upvalues: Node (val); types: a1: string?
    local v1 = Node.new("Code", false)
    v1.literal = a1

    return v1
end