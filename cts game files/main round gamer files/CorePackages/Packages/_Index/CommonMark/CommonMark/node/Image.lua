-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.node.Image
-- Decompile time: 0.98 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local Node = require(CommonMark.node.Node)

function Node.toStringAttributesByKind.Image(a1) -- Line: 26
    return "destination="
        .. (if a1.destination == nil then "null" else a1.destination)
            .. ", title=" .. (if a1.title == nil then "null" else a1.title)
end

return function(a1, a2) -- Line: 17; upvalues: Node (val); types: a1: string?, a2: string?
    local v1 = Node.new("Image", false)
    v1.destination = a1
    v1.title = a2

    return v1
end