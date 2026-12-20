-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.node.SoftLineBreak
-- Decompile time: 0.39 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local Node = require(CommonMark.node.Node)

return function() -- Line: 12; upvalues: Node (val)
    return Node.new("SoftLineBreak", false)
end