-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.node.HtmlInline
-- Decompile time: 0.44 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local Node = require(CommonMark.node.Node)

return function() -- Line: 14; upvalues: Node (val)
    local v1 = Node.new("HtmlInline", false)
    v1.literal = nil

    return v1
end