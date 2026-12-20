-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.ext.gfm.tables.internal.TableNodeRenderer
-- Decompile time: 1.16 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.node.Node)
require(CommonMark.renderer.NodeRenderer)

local v1 = {}
v1.__index = v1

function v1.getNodeTypes(a1) -- Line: 21
    return {"TableBlock", "TableHead", "TableBody", "TableRow", "TableCell"}
end

function v1.render(a1, a2) -- Line: 25
    local kind = a2.kind

    if kind == "TableBlock" then
        a1:renderBlock(a2)
        return
    end

    if kind == "TableHead" then
        a1:renderHead(a2)
        return
    end

    if kind == "TableBody" then
        a1:renderBody(a2)
        return
    end

    if kind == "TableRow" then
        a1:renderRow(a2)
        return
    end

    if kind == "TableCell" then
        a1:renderCell(a2)
    end
end

return v1