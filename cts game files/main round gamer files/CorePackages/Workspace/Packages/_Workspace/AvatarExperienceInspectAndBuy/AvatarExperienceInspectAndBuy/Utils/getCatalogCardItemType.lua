-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Utils.getCatalogCardItemType
-- Decompile time: 1.51 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceInspectAndBuy")).Parent
local AXCommon = require(Parent.AXCommon)
local ItemRestrictions = AXCommon.Enums.ItemRestrictions
local CatalogItemCardItemTypeEnum = AXCommon.Components.CatalogItemCard.CatalogItemCardItemTypeEnum

return function(a1)
    -- Line: 13
    -- upvalues: ItemRestrictions (val), CatalogItemCardItemTypeEnum (val)
    -- types: a1: table?
    if not a1 then
        return nil
    end

    if a1[ItemRestrictions.Limited] then
        return CatalogItemCardItemTypeEnum.Limited
    end

    if not a1[ItemRestrictions.Collectible] and not a1[ItemRestrictions.LimitedUnique] then
        return nil
    end

    return CatalogItemCardItemTypeEnum.Collectible
end