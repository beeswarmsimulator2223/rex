-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.node.BulletList
-- Decompile time: 0.70 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local ListBlock = require(CommonMark.node.ListBlock)

return function() -- Line: 17; upvalues: ListBlock (val)
    local BulletList = ListBlock.new("BulletList")
    BulletList.marker = nil

    return BulletList
end