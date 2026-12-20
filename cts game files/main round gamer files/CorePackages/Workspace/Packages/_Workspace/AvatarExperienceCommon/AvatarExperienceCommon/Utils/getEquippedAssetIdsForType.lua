-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.getEquippedAssetIdsForType
-- Decompile time: 0.60 ms

return function(a1, a2) -- Line: 1; types: a1: table, a2: string
    local v1 = {}

    if not a1 then
        return v1
    end

    local v2 = a1[a2]

    if v2 then
        for i, j in v2 do
            table.insert(v1, i)
        end
    end

    return v1
end