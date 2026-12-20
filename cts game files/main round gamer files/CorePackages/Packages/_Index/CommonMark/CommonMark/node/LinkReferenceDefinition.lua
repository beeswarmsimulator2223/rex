-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.node.LinkReferenceDefinition
-- Decompile time: 0.71 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local Node = require(CommonMark.node.Node)

return function(a1, a2, a3) -- Line: 19; upvalues: Node (val); types: a1: string?, a2: string?, a3: string?
    local v1 = Node.new("LinkReferenceDefinition", true)
    v1.label = a1
    v1.destination = a2
    v1.title = a3

    return v1
end