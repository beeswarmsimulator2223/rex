-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Utils.insertNewlineAtCursor
-- Decompile time: 0.61 ms

return function(a1, a2) -- Line: 9; types: a1: string, a2: number
    local v1 = utf8.len(a1) or #a1
    local v2 = if not (a2 >= 1) then v1 + 1 else if not (a2 <= v1 + 1) then v1 + 1 else a2
    local v3 = (if not (v2 > 1) then 1 else utf8.offset(a1, v2)) or #a1 + 1

    return (string.sub(a1, 1, v3 - 1)) .. "\n" .. string.sub(a1, v3), v2 + 1
end