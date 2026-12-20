-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.ext.gfm.strikethrough.internal.StrikethroughNodeRenderer
-- Decompile time: 0.45 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.renderer.NodeRenderer)

local v1 = {}
v1.__index = v1

function v1.getNodeTypes(a1) -- Line: 17
    return {"Strikethrough"}
end

return v1