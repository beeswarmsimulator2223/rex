-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Utils.equipOutfit
-- Decompile time: 5.26 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent

require(Parent.DataHydration.AvatarInventory)

local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
require(AvatarWorkshop.Stores.AvatarStateTypes)

local HumanoidDescriptionAssets = require(AvatarWorkshop.Utils.HumanoidDescriptionAssets)
local createAvatarStateFromOutfitDetail = require(AvatarWorkshop.Utils.createAvatarStateFromOutfitDetail)

require(AvatarWorkshop.Utils.getOutfitKind)

local wearOutfitAssets = require(AvatarWorkshop.Utils.wearOutfitAssets)
local assetTypeFromId = AvatarAssetTypeMappings.assetTypeFromId
local u35 = {
    Enum.AvatarAssetType.Head,
    Enum.AvatarAssetType.DynamicHead,
    Enum.AvatarAssetType.EyebrowAccessory,
    Enum.AvatarAssetType.EyelashAccessory,
    Enum.AvatarAssetType.MoodAnimation,
}
local u41 = {
    Enum.AvatarAssetType.EyebrowAccessory,
    Enum.AvatarAssetType.EyelashAccessory,
    Enum.AvatarAssetType.FaceMakeup,
    Enum.AvatarAssetType.EyeMakeup,
    Enum.AvatarAssetType.LipMakeup,
}

local function equipWithFullReset(a1, a2, a3)
    -- Line: 47
    -- upvalues: createAvatarStateFromOutfitDetail (val), HumanoidDescriptionAssets (val)
    local v1 = createAvatarStateFromOutfitDetail(a2)
    local humanoidDescription_2 = v1.humanoidDescription
    local humanoidDescription = a1.humanoidDescription

    humanoidDescription_2:SetEmotes((humanoidDescription:GetEmotes()))
    humanoidDescription_2:SetEquippedEmotes((humanoidDescription:GetEquippedEmotes()))

    local v2 = HumanoidDescriptionAssets.getSpawnEffect(humanoidDescription)

    if v2 and HumanoidDescriptionAssets.getSpawnEffect(humanoidDescription_2) == nil then
        v2:Clone().Parent = humanoidDescription_2
    end

    if a3 == "FullyQualifiedOutfit" then
        humanoidDescription_2.HeadColor = humanoidDescription.HeadColor
        humanoidDescription_2.TorsoColor = humanoidDescription.TorsoColor
        humanoidDescription_2.LeftArmColor = humanoidDescription.LeftArmColor
        humanoidDescription_2.RightArmColor = humanoidDescription.RightArmColor
        humanoidDescription_2.LeftLegColor = humanoidDescription.LeftLegColor
        humanoidDescription_2.RightLegColor = humanoidDescription.RightLegColor
    end

    return v1
end

local function mergeOutfit(a1, a2, a3)
    -- Line: 72
    -- upvalues: assetTypeFromId (val), u35 (val), u41 (val), HumanoidDescriptionAssets (val), wearOutfitAssets (val)
    local v1
    local v2 = {}
    local v3 = false
    local assets = a2.assets
    local v4 = nil
    local v5 = nil
    local v6, v7, v8 = a3, a1, a2

    for i, j in assets, v4, v5 do
        v1 = assetTypeFromId[j.assetType.id]

        if v1 then
            table.insert(v2, v1)

            if v1 == Enum.AvatarAssetType.Head or v1 == Enum.AvatarAssetType.DynamicHead then
                v3 = true
            end
        end
    end

    if v3 or v6 == "DynamicHead" then
        table.move(u35, 1, #u35, #v2 + 1, v2)
    end

    if v6 == "DynamicHead" then
        table.insert(v2, Enum.AvatarAssetType.Face)
    elseif v6 == "Makeup" then
        table.move(u41, 1, #u41, #v2 + 1, v2)
    end

    local v9 = v7.humanoidDescription:Clone()
    HumanoidDescriptionAssets.clearAssetTypes(v9, v2)

    return {
        humanoidDescription = v9,
        rigType = v7.rigType,
        gearId = (wearOutfitAssets(v9, v8)) or v7.gearId,
    }
end

return function(a1, a2, a3) -- Line: 107; upvalues: equipWithFullReset (val), mergeOutfit (val)
    if a3 ~= "EditableAvatar" and a3 ~= "FullyQualifiedOutfit" then
        return (mergeOutfit(a1, a2, a3))
    end

    return (equipWithFullReset(a1, a2, a3))
end