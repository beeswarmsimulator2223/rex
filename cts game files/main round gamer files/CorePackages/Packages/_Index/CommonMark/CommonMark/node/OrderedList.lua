-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.node.OrderedList
-- Decompile time: 0.62 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local ListBlock = require(CommonMark.node.ListBlock)

return function() -- Line: 19; upvalues: ListBlock (val)
    local OrderedList = ListBlock.new("OrderedList")
    OrderedList.markerDelimiter = nil
    OrderedList.markerStartNumber = nil

    return OrderedList
end