-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.Rows.getLineHeights
-- Decompile time: 0.60 ms

return function(a1) -- Line: 3; types: a1: table
    local v1 = a1.FontSize * a1.LineHeight
    return a1.FontSize + 2 * (UDim.new(0, (v1 - a1.FontSize) / 2)).Offset, (math.round(v1))
end