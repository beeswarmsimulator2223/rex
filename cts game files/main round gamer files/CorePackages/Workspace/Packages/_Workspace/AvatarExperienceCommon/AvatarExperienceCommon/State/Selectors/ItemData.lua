-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.State.Selectors.ItemData
-- Decompile time: 0.91 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local ItemTypeEnum = require(AvatarExperienceCommon.Parent.AvatarExperienceModel).Enums.ItemTypeEnum

return function(a1, a2, a3) -- Line: 12; upvalues: ItemTypeEnum (val)
    if a3 == ItemTypeEnum.Asset then
        return a1.AssetInfos[a2]
    end

    if a3 == ItemTypeEnum.Bundle then
        return a1.BundleInfos[a2]
    end

    return nil
end