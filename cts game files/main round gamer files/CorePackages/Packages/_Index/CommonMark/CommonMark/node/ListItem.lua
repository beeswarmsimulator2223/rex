-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.node.ListItem
-- Decompile time: 0.52 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local Node = require(CommonMark.node.Node)

return function() -- Line: 17; upvalues: Node (val)
    local v1 = Node.new("ListItem", true)
    v1.markerIndent = nil
    v1.contentIndent = nil

    return v1
end