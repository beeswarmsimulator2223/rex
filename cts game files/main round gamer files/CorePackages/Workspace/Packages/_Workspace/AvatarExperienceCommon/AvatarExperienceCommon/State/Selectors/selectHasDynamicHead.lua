-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.State.Selectors.selectHasDynamicHead
-- Decompile time: 1.82 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local DynamicHead = require(AvatarExperienceCommon.Constants).ASSET_TYPE_NAME_TO_ID_STRING.DynamicHead

return function(a1) -- Line: 6; upvalues: DynamicHead (val)
    local EquippedAssets = a1.AvatarExperience.AvatarEditor.Character.EquippedAssets

    if not EquippedAssets then
        return false
    end

    local v1 = EquippedAssets[DynamicHead]

    if v1 then
        for i in v1 do
            return true
        end
    end

    local OutfitTryOn = a1.AvatarExperience.AvatarScene.OutfitTryOn
        and a1.AvatarExperience.AvatarScene.OutfitTryOn.TryOnItems

    if OutfitTryOn then
        for j, k in OutfitTryOn do
            if k.assetType == DynamicHead then
                return true
            end
        end
    end

    return false
end