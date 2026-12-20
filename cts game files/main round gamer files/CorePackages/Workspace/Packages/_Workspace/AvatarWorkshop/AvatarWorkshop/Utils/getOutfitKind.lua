-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Utils.getOutfitKind
-- Decompile time: 13.42 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local AvatarExperienceModel = require(Parent.AvatarExperienceModel)

require(Parent.DataHydration.AvatarInventory)

local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
local InventoryOutfitType = AvatarExperienceModel.Enums.InventoryOutfitType
local InventoryTypeIdToInventoryOutfitType = AvatarExperienceModel.Constants.InventoryTypeIdToInventoryOutfitType
local assetTypeToAccessoryType = AvatarAssetTypeMappings.assetTypeToAccessoryType
local assetTypeFromId = AvatarAssetTypeMappings.assetTypeFromId
local u23 = {
    Enum.AvatarAssetType.Torso,
    Enum.AvatarAssetType.LeftArm,
    Enum.AvatarAssetType.RightArm,
    Enum.AvatarAssetType.LeftLeg,
    Enum.AvatarAssetType.RightLeg,
}

local function isFullyQualifiedOutfit(a1)
    -- Line: 49
    -- upvalues: assetTypeFromId (val), u23 (val), assetTypeToAccessoryType (val)
    local v1
    local v2 = {}

    for i, j in a1.assets do
        v1 = assetTypeFromId[j.assetType.id]

        if v1 then
            v2[v1] = true
        end
    end

    for k, n in u23 do
        if not v2[n] then
            return false
        end
    end

    local v3 = nil
    local v4 = nil

    for m in v2, v3, v4 do
        v1 = assetTypeToAccessoryType[m]

        if v1 and v1 ~= Enum.AccessoryType.Hair then
            return true
        end

        if m == Enum.AvatarAssetType.Gear then
            return true
        end
    end

    return false
end

return function(a1, a2)
    -- Line: 73
    -- upvalues: InventoryTypeIdToInventoryOutfitType (val), InventoryOutfitType (val), isFullyQualifiedOutfit (val)
    -- types: a1: number
    local v1 = InventoryTypeIdToInventoryOutfitType[tostring(a1)]

    if v1 == InventoryOutfitType.Avatar then
        return "EditableAvatar"
    end

    if isFullyQualifiedOutfit(a2) then
        return "FullyQualifiedOutfit"
    end

    if v1 == InventoryOutfitType.DynamicHead then
        return "DynamicHead"
    end

    if v1 == InventoryOutfitType.Shoes then
        return "Shoes"
    end

    if v1 == InventoryOutfitType.Animations then
        return "Animations"
    end

    if v1 ~= InventoryOutfitType.PurchasedMakeup and v1 ~= InventoryOutfitType.CreatedMakeup then
        return "Other"
    end

    return "Makeup"
end