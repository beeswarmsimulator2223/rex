-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.getGearAssetIdFromEquippedAssets
-- Decompile time: 0.71 ms

return function(a1) -- Line: 1; types: a1: table
    local v1 = nil
    local v2 = a1[tostring(Enum.AssetType.Gear.Value)]

    if v2 then
        local v3 = next(v2)

        if v3 then
            v1 = tonumber(v3)
        end
    end

    return v1
end