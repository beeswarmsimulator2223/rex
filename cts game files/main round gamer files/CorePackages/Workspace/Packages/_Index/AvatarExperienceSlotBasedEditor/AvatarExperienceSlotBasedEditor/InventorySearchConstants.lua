-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.InventorySearchConstants
-- Decompile time: 2.29 ms

local AvatarExperienceSlotBasedEditor = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor")
local Parent = AvatarExperienceSlotBasedEditor.Parent
local AXCommon = require(Parent.AXCommon)
local AvatarExperienceModel = require(Parent.AvatarExperienceModel)
local ASSET_TYPE_ID_STRING_TO_NAME = AXCommon.Constants.ASSET_TYPE_ID_STRING_TO_NAME
local ASSET_TYPE_NAME_TO_ID_STRING = AXCommon.Constants.ASSET_TYPE_NAME_TO_ID_STRING
local InventoryOutfitTypeToInventoryTypeId = AvatarExperienceModel.Constants.InventoryOutfitTypeToInventoryTypeId
local InventoryOutfitType = AvatarExperienceModel.Enums.InventoryOutfitType
local InventorySearchItemType = require(AvatarExperienceSlotBasedEditor.Enums.InventorySearchItemType)

require(AvatarExperienceSlotBasedEditor.Types)

local v1 = {[ASSET_TYPE_NAME_TO_ID_STRING.Head] = true, [ASSET_TYPE_NAME_TO_ID_STRING.Face] = true}
local v2 = {}

for i, j in ASSET_TYPE_ID_STRING_TO_NAME do
    if not v1[i] then
        v2[tonumber(i)] = j
    end
end

local v3 = {}

for k, n in InventoryOutfitTypeToInventoryTypeId do
    v3[n] = k
end

local v4 = {
    Enum.AvatarAssetType.DynamicHead,
    Enum.AvatarAssetType.MoodAnimation,
    Enum.AvatarAssetType.EyebrowAccessory,
    Enum.AvatarAssetType.EyelashAccessory,
    Enum.AvatarAssetType.Torso,
    Enum.AvatarAssetType.LeftArm,
    Enum.AvatarAssetType.RightArm,
    Enum.AvatarAssetType.LeftLeg,
    Enum.AvatarAssetType.RightLeg,
    Enum.AvatarAssetType.ClimbAnimation,
    Enum.AvatarAssetType.FallAnimation,
    Enum.AvatarAssetType.IdleAnimation,
    Enum.AvatarAssetType.JumpAnimation,
    Enum.AvatarAssetType.RunAnimation,
    Enum.AvatarAssetType.SwimAnimation,
    Enum.AvatarAssetType.WalkAnimation,
    Enum.AvatarAssetType.LeftShoeAccessory,
    Enum.AvatarAssetType.RightShoeAccessory,
    Enum.AvatarAssetType.EmoteAnimation,
}
local v5 = {
    [InventoryOutfitType.Body] = true,
    [InventoryOutfitType.DynamicHead] = true,
    [InventoryOutfitType.Shoes] = true,
    [InventoryOutfitType.Animations] = true,
}
local v6 = {}

for m, i5 in v4 do
    v6[i5.Value] = true
end

local v7 = {}

for i6 in v2 do
    if not v6[i6] then
        table.insert(v7, i6)
    end
end

table.sort(v7)

local v8 = {}

for i7, i8 in InventoryOutfitTypeToInventoryTypeId do
    if v5[i7] then
        table.insert(v8, i8)
    end
end

table.sort(v8)

local v9 = {}

for i9, i10 in v7 do
    table.insert(
        v9,
        {itemType = InventorySearchItemType.Asset, itemSubType = i10}
    )
end

for i11, i12 in v8 do
    table.insert(
        v9,
        {itemType = InventorySearchItemType.Outfit, itemSubType = i12}
    )
end

return {
    KeyPrefix = "InventorySearch:",
    MaxPageLimit = 500,
    AssetSubtypes = v2,
    OutfitSubtypes = v3,
    SearchableSubtypesByItemType = {[InventorySearchItemType.Asset] = v2, [InventorySearchItemType.Outfit] = v3},
    AllTabItemCategories = v9,
}