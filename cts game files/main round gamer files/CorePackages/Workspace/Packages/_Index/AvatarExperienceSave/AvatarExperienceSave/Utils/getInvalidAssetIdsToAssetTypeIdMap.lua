-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSave.AvatarExperienceSave.Utils.getInvalidAssetIdsToAssetTypeIdMap
-- Decompile time: 0.69 ms

return function(a1, a2) -- Line: 1; types: a1: table, a2: table
    local v1 = {}

    for i, j in a1 do
        if not a2[i] then
            v1[i] = j
        end
    end

    return v1
end