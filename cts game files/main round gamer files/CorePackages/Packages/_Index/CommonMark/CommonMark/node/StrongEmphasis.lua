-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.node.StrongEmphasis
-- Decompile time: 0.77 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.node.Delimited)

local Node = require(CommonMark.node.Node)

return function(a1) -- Line: 19; upvalues: Node (val); types: a1: string?
    local v1 = Node.new("StrongEmphasis", false)
    v1.openingDelimiter = a1
    v1.closingDelimiter = a1

    return v1
end