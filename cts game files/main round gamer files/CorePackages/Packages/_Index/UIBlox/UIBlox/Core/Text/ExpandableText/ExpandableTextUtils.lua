-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Text.ExpandableText.ExpandableTextUtils
-- Decompile time: 0.97 ms

local GetTextHeight = require(script.Parent.Parent.GetTextHeight)
return {
    getExpandableTextHeights = function(a1, a2, a3, a4) -- Line: 4; upvalues: GetTextHeight (val)
        local v1 = a1.BaseSize * a1.Body.RelativeSize
        return (GetTextHeight(a3, a1.Body.Font, v1, a2)), a4 * v1
    end,
    getCanExpand = function(a1, a2, a3, a4) -- Line: 14; upvalues: GetTextHeight (val)
        local v1 = a1.BaseSize * a1.Body.RelativeSize
        local v2 = GetTextHeight(a3, a1.Body.Font, v1, a2)
        v1 = a4 * v1 < v2

        return v1
    end,
}