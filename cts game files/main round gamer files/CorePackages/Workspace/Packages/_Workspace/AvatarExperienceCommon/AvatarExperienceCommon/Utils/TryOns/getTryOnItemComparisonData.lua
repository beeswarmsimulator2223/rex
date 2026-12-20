-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.TryOns.getTryOnItemComparisonData
-- Decompile time: 4.31 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local ItemTypeEnum = require(AvatarExperienceCommon.Parent.AvatarExperienceModel).Enums.ItemTypeEnum

require(AvatarExperienceCommon.Types.TryOnItemComparisonData)

local u15 = {}
u15[(tostring(Enum.AssetType.ShirtAccessory.Value))] = "LCTops"
u15[(tostring(Enum.AssetType.TShirtAccessory.Value))] = "LCTops"
u15[(tostring(Enum.AssetType.SweaterAccessory.Value))] = "LCTops"
u15[(tostring(Enum.AssetType.PantsAccessory.Value))] = "LCBottoms"
u15[(tostring(Enum.AssetType.ShortsAccessory.Value))] = "LCBottoms"
u15[(tostring(Enum.AssetType.DressSkirtAccessory.Value))] = "LCBottoms"

function getTryOnItemComparisonData(a1) -- Line: 17; upvalues: u15 (val), ItemTypeEnum (val); types: a1: table
    local u1 = {}
    local u2 = {}
    local v1 = false
    local v2 = false

    local function addAssetTypeAndLayeredClothingCategory(a1)
        -- Line: 27
        -- upvalues: u1 (val), u15 (upval), u2 (val)
        -- types: a1: string
        u1[a1] = true
        local v1 = u15[a1]

        if v1 then
            u2[v1] = true
        end
    end

    if a1.itemType == ItemTypeEnum.Asset then
        local itemSubType = a1.itemSubType
        u1[itemSubType] = true
        local v3 = u15[itemSubType]

        if v3 then
            u2[v3] = true
        end

        if a1.itemSubType == tostring(Enum.AssetType.Head.Value)
            or a1.itemSubType == tostring(Enum.AssetType.Face.Value) then
            v1 = true
        end
    elseif a1.itemType == ItemTypeEnum.Bundle and a1.bundleInfo then
        local assetType, v4

        if a1.itemSubType == tostring(Enum.BundleType.DynamicHead.Value) then
            v2 = true
        end

        for i, j in a1.bundleInfo do
            assetType = j.assetType
            u1[assetType] = true
            v4 = u15[assetType]

            if v4 then
                u2[v4] = true
            end
        end
    end

    return {
        assetTypes = u1,
        layeredClothingCategories = u2,
        isClassicHeadOrFace = v1,
        isDynamicHead = v2,
        itemType = a1.itemType,
        itemSubType = a1.itemSubType,
    }
end

return getTryOnItemComparisonData