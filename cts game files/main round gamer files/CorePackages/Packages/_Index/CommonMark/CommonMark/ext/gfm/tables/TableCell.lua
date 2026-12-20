-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.ext.gfm.tables.TableCell
-- Decompile time: 0.73 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local CustomNode = require(CommonMark.node.CustomNode)

return {
    Alignment = table.freeze({LEFT = "LEFT", CENTER = "CENTER", RIGHT = "RIGHT"}),
    new = function() -- Line: 37; upvalues: CustomNode (val)
        local TableCell = CustomNode.new("TableCell")
        TableCell.header = false
        TableCell.alignment = nil
        TableCell.width = 0

        return TableCell
    end,
}