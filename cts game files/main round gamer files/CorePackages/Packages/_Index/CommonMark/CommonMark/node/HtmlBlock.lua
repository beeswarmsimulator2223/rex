-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.node.HtmlBlock
-- Decompile time: 0.84 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local Node = require(CommonMark.node.Node)

return function() -- Line: 14; upvalues: Node (val)
    local v1 = Node.new("HtmlBlock", true)
    v1.literal = nil

    return v1
end