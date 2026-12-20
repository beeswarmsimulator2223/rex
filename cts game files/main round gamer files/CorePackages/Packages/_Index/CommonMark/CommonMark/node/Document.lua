-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.node.Document
-- Decompile time: 0.37 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local Node = require(CommonMark.node.Node)

return function() -- Line: 12; upvalues: Node (val)
    return Node.new("Document", true)
end