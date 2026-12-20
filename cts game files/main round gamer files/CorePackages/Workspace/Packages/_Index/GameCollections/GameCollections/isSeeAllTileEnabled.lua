-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.isSeeAllTileEnabled
-- Decompile time: 0.33 ms

return function(a1, a2, a3, a4, a5)
    -- Line: 4
    -- types: a1: boolean?, a2: number?, a3: number, a4: number, a5: function?
    if a1 or not a5 then
        return false
    end

    if a2 ~= nil and not (a2 <= a3) and not (a4 <= a3) then
        return true
    end

    return false
end