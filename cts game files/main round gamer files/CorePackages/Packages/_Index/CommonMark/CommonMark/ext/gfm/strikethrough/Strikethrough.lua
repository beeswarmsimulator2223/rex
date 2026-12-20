-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.ext.gfm.strikethrough.Strikethrough
-- Decompile time: 0.66 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local CustomNode = require(CommonMark.node.CustomNode)

require(CommonMark.node.Delimited)

return function(a1) -- Line: 18; upvalues: CustomNode (val); types: a1: string
    local Strikethrough = CustomNode.new("Strikethrough")
    Strikethrough.openingDelimiter = a1
    Strikethrough.closingDelimiter = a1

    return Strikethrough
end