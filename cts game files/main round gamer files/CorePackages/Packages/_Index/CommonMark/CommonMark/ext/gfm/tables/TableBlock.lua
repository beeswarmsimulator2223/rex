-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.ext.gfm.tables.TableBlock
-- Decompile time: 0.57 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local CustomBlock = require(CommonMark.node.CustomBlock)

return function() -- Line: 14; upvalues: CustomBlock (val)
    return CustomBlock.new("TableBlock")
end