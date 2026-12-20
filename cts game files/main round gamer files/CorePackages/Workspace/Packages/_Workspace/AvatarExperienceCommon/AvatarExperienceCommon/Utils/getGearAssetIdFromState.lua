-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.getGearAssetIdFromState
-- Decompile time: 1.30 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local ASSET_TYPE_NAME_TO_ID_STRING = require(AvatarExperienceCommon.Constants).ASSET_TYPE_NAME_TO_ID_STRING
local getEquippedAssetIdsForType = require(script.Parent.getEquippedAssetIdsForType)

return function(a1) -- Line: 6; upvalues: getEquippedAssetIdsForType (val), ASSET_TYPE_NAME_TO_ID_STRING (val)
    local v1
    local EquippedAssets = a1.AvatarEditor.Character.EquippedAssets

    if EquippedAssets == nil then
        return 0
    end

    _, v1 = next((getEquippedAssetIdsForType(EquippedAssets, ASSET_TYPE_NAME_TO_ID_STRING.Gear)))

    if v1 then
        return tonumber(v1) or 0
    end

    return 0
end