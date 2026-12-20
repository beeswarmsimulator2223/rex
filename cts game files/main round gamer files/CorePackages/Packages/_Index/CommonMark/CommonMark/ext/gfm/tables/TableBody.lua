-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.ext.gfm.tables.TableBody
-- Decompile time: 0.57 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local CustomNode = require(CommonMark.node.CustomNode)

return function() -- Line: 14; upvalues: CustomNode (val)
    return CustomNode.new("TableBody")
end