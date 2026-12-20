-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.isValidAssetTypeForOutfitType
-- Decompile time: 1.41 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local ASSET_TYPE_NAME_TO_ID_STRING = require(AvatarExperienceCommon.Constants).ASSET_TYPE_NAME_TO_ID_STRING
local isMakeupAssetType = require(AvatarExperienceCommon.Utils.isMakeupAssetType)

require(AvatarExperienceCommon.Types.CategoryTypes.CategoryTypes)

local OutfitTypes = require(AvatarExperienceCommon.Enums.OutfitTypes)

return function(a1, a2)
    -- Line: 11
    -- upvalues: OutfitTypes (val), isMakeupAssetType (val), ASSET_TYPE_NAME_TO_ID_STRING (val)
    -- types: a1: string
    if not a2 then
        return true
    end

    if a2 ~= OutfitTypes.Makeup then
        if a2 ~= OutfitTypes.Avatar and a2 ~= OutfitTypes.EditableAvatar then
            return true
        end

        return true
    end

    local v1 = isMakeupAssetType(a1)

    if not v1 then
        v1 = true

        if a1 ~= ASSET_TYPE_NAME_TO_ID_STRING.EyebrowAccessory then
            v1 = a1 == ASSET_TYPE_NAME_TO_ID_STRING.EyelashAccessory
        end
    end

    return v1
end