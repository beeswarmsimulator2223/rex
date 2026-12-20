-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.getInventoryOutfitType
-- Decompile time: 1.74 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local OutfitTypes = require(AvatarExperienceCommon.Enums.OutfitTypes)

require(AvatarExperienceCommon.Types.CategoryTypes.CategoryTypes)

local InventoryOutfitType = (require(Parent.AvatarExperienceModel)).Enums.InventoryOutfitType

return function(a1, a2) -- Line: 17; upvalues: OutfitTypes (val), InventoryOutfitType (val); types: a2: boolean?
    if a1 == OutfitTypes.Avatar then
        if a2 ~= false then
            return InventoryOutfitType.Avatar
        end

        return InventoryOutfitType.Body
    end

    if a1 == OutfitTypes.DynamicHead then
        return InventoryOutfitType.DynamicHead
    end

    if a1 == OutfitTypes.Shoes then
        return InventoryOutfitType.Shoes
    end

    if a1 == OutfitTypes.Animations then
        return InventoryOutfitType.Animations
    end

    if a1 ~= OutfitTypes.Makeup then
        return nil
    end

    if a2 ~= false then
        return InventoryOutfitType.CreatedMakeup
    end

    return InventoryOutfitType.PurchasedMakeup
end