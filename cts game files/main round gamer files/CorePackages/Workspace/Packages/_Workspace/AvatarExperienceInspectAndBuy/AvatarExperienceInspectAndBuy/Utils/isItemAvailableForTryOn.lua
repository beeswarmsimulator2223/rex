-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Utils.isItemAvailableForTryOn
-- Decompile time: 2.14 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent

require(AvatarExperienceInspectAndBuy.Types)

local AXCommon = require(Parent.AXCommon)
local AvatarExperienceModel = require(Parent.AvatarExperienceModel)
local Constants = AXCommon.Constants
local ASSET_TYPE_TO_ACCESSORY_TYPE = Constants.ASSET_TYPE_TO_ACCESSORY_TYPE
local ASSET_TYPE_ID_STRING_TO_HUMANOID_DESCRIPTION_PROP = Constants.ASSET_TYPE_ID_STRING_TO_HUMANOID_DESCRIPTION_PROP
local LAYERED_ASSET_TYPES = Constants.LAYERED_ASSET_TYPES
local AVATAR_ANIMATIONS_BUNDLE_TYPE_ID = Constants.AVATAR_ANIMATIONS_BUNDLE_TYPE_ID
local SHOES_BUNDLE_TYPE_ID = Constants.SHOES_BUNDLE_TYPE_ID
local AvatarBackground = Constants.ASSET_TYPE_NAME_TO_ID_STRING.AvatarBackground
local ItemTypeEnum = AvatarExperienceModel.Enums.ItemTypeEnum
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)

return function(a1, a2)
    -- Line: 25
    -- upvalues: ItemTypeEnum (val), AVATAR_ANIMATIONS_BUNDLE_TYPE_ID (val), SHOES_BUNDLE_TYPE_ID (val)
    -- upvalues: AvatarBackground (val), AvatarExperienceFlags (val), ASSET_TYPE_TO_ACCESSORY_TYPE (val)
    -- upvalues: ASSET_TYPE_ID_STRING_TO_HUMANOID_DESCRIPTION_PROP (val), LAYERED_ASSET_TYPES (val)
    local itemSubType = a2.itemSubType
    local Humanoid = a1
        and a1.Humanoid and a1.Humanoid.RigType == Enum.HumanoidRigType.R6

    if a2.itemType == ItemTypeEnum.Bundle and itemSubType == AVATAR_ANIMATIONS_BUNDLE_TYPE_ID then
        return false
    end

    if a2.itemType == ItemTypeEnum.Bundle and itemSubType == SHOES_BUNDLE_TYPE_ID and Humanoid then
        return false
    end

    if a2.itemType ~= ItemTypeEnum.Asset then
        return true
    end

    if not itemSubType then
        return false
    end

    if itemSubType == AvatarBackground then
        return AvatarExperienceFlags.FFlagAXBackgroundsTryOn
    end

    local v1 = true

    if ASSET_TYPE_TO_ACCESSORY_TYPE[itemSubType] == nil then
        v1 = ASSET_TYPE_ID_STRING_TO_HUMANOID_DESCRIPTION_PROP[itemSubType] ~= nil
    end

    local v2 = Humanoid and LAYERED_ASSET_TYPES[itemSubType] ~= nil

    return v1 and not v2
end