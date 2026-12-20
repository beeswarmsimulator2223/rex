-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.node.Text
-- Decompile time: 0.79 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local Node = require(CommonMark.node.Node)

function Node.toStringAttributesByKind.Text(a1) -- Line: 24
    return "literal=" .. (if a1.literal == nil then "null" else a1.literal)
end

return function(a1) -- Line: 16; upvalues: Node (val); types: a1: string?
    local v1 = Node.new("Text", false)
    v1.literal = a1

    return v1
end