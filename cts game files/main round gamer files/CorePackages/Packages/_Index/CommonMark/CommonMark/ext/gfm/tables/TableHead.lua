-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.ext.gfm.tables.TableHead
-- Decompile time: 0.54 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local CustomNode = require(CommonMark.node.CustomNode)

return function() -- Line: 14; upvalues: CustomNode (val)
    return CustomNode.new("TableHead")
end