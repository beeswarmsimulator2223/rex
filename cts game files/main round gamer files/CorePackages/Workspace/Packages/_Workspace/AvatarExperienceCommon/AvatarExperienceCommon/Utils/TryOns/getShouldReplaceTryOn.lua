-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.TryOns.getShouldReplaceTryOn
-- Decompile time: 6.74 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local AvatarExperienceModel = require(Parent.AvatarExperienceModel)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)

require(AvatarExperienceCommon.Types.TryOnItemComparisonData)

local Constants = require(AvatarExperienceCommon.Constants)
local ItemTypeEnum = AvatarExperienceModel.Enums.ItemTypeEnum
local FFlagAXCatalogMakeupSupport = AvatarExperienceFlags.FFlagAXCatalogMakeupSupport

function shouldReplaceTryOn(a1, a2)
    -- Line: 23
    -- upvalues: ItemTypeEnum (val), FFlagAXCatalogMakeupSupport (val), Constants (val)
    local v1

    if a1.isDynamicHead and a2.isClassicHeadOrFace then
        return true
    end

    if a1.isClassicHeadOrFace and a2.isDynamicHead then
        return true
    end

    if a1.itemType == ItemTypeEnum.Asset and a2.itemType == ItemTypeEnum.Asset then
        if a1.itemSubType == a2.itemSubType then
            if FFlagAXCatalogMakeupSupport
                and Constants.ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE[a2.itemSubType] then
                for i, j in a2.layeredClothingCategories do
                    if a1.layeredClothingCategories[i] then
                        return true
                    end
                end

                if a1.itemType == ItemTypeEnum.Bundle then
                    if a2.itemType == ItemTypeEnum.Bundle
                        and a1.itemSubType == a2.itemSubType then
                        return true
                    end

                    v1 = false

                    if a2.itemType == ItemTypeEnum.Bundle then
                        v1 = a2.itemSubType == tostring(Enum.BundleType.BodyParts.Value)
                    end

                    for k, n in a1.assetTypes do
                        if a2.assetTypes[k] and not v1 then
                            return true
                        end
                    end

                    for m, i5 in a1.layeredClothingCategories do
                        if a2.layeredClothingCategories[m] and not v1 then
                            return true
                        end
                    end
                end

                return false
            end

            return true
        end

        for i6, i7 in a2.layeredClothingCategories do
            if a1.layeredClothingCategories[i6] then
                return true
            end
        end
    end

    if a1.itemType == ItemTypeEnum.Bundle then
        if a2.itemType == ItemTypeEnum.Bundle and a1.itemSubType == a2.itemSubType then
            return true
        end

        v1 = false

        if a2.itemType == ItemTypeEnum.Bundle then
            v1 = a2.itemSubType == tostring(Enum.BundleType.BodyParts.Value)
        end

        for i8, i9 in a1.assetTypes do
            if a2.assetTypes[i8] and not v1 then
                return true
            end
        end

        for i10, i11 in a1.layeredClothingCategories do
            if a2.layeredClothingCategories[i10] and not v1 then
                return true
            end
        end
    end

    return false
end

return shouldReplaceTryOn