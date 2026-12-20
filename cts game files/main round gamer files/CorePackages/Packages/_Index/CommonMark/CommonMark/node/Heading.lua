-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.node.Heading
-- Decompile time: 0.64 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local Node = require(CommonMark.node.Node)

return function() -- Line: 14; upvalues: Node (val)
    local v1 = Node.new("Heading", true)
    v1.level = 0

    return v1
end