-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.ItemDisplayHelpers
-- Decompile time: 6.27 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Enums = require(ProfilePlatform.Common.Enums)
local UserLib = require(Parent.UserLib)
local AvatarExperienceInspectAndBuy = require(Parent.AvatarExperienceInspectAndBuy)
local Constants = AvatarExperienceInspectAndBuy.Constants
local getPriceStatusInShop = AvatarExperienceInspectAndBuy.Utils.getPriceStatusInShop
local PriceStatus = AvatarExperienceInspectAndBuy.Enums.PriceStatus
local Constants_2 = UserLib.Utils.Constants
local getRbxthumbWithTypeSizeAndOptions = UserLib.Utils.getRbxthumbWithTypeSizeAndOptions

require(ProfilePlatform.Common.Types)

local Asset = Constants_2.RbxthumbTypes.Asset
local BundleThumbnail = Constants_2.RbxthumbTypes.BundleThumbnail
local u33 = {
    Shirt = "Classic Shirt",
    Pants = "Classic Pants",
    TShirt = "Classic T-Shirt",
    TShirtAccessory = "T-Shirt",
    DressSkirtAccessory = "Dresses & Skirts",
}

local function isBundle(a1) -- Line: 38; upvalues: Enums (val)
    local v1 = true

    if a1.itemType ~= Enums.ItemTypes.Bundle then
        v1 = a1.itemType == "Bundle"
    end

    return v1
end

local function getAssetTypeDisplayName(a1, a2) -- Line: 47; upvalues: u33 (val); types: a1: string?, a2: table?
    if not a1 then
        return ""
    end

    if a2 and a2[a1] then
        return a2[a1]
    end

    local v1 = tonumber(a1)

    if not v1 then
        return u33[a1] or a1
    end

    for i, j in Enum.AvatarAssetType:GetEnumItems() do
        if j.Value == v1 then
            return u33[j.Name] or j.Name:gsub("(%l)(%u)", "%1 %2")
        end
    end

    return ""
end

return {
    isPurchasableStatus = function(a1) -- Line: 32; upvalues: PriceStatus (val); types: a1: string
        local v1 = true

        if a1 ~= PriceStatus.Free then
            v1 = true

            if a1 ~= PriceStatus.PurchaseFromRoblox then
                v1 = a1 == PriceStatus.PurchaseFromResale
            end
        end

        return v1
    end,
    getPriceStatus = function(a1) -- Line: 96; upvalues: getPriceStatusInShop (val)
        return getPriceStatusInShop(a1)
    end,
    PriceStatusEnum = PriceStatus,
    getThumbnailUrl = function(a1)
        -- Line: 42
        -- upvalues: Enums (val), BundleThumbnail (val), Asset (val), getRbxthumbWithTypeSizeAndOptions (val)
        local v1 = true

        if a1.itemType ~= Enums.ItemTypes.Bundle then
            v1 = a1.itemType == "Bundle"
        end

        return getRbxthumbWithTypeSizeAndOptions(a1.id, if not v1 then Asset else BundleThumbnail, 150)
    end,
    getItemTypeDisplayName = function(a1, a2) -- Line: 69; upvalues: Enums (val), getAssetTypeDisplayName (val)
        if a1.taxonomyName then
            return a1.taxonomyName
        end

        local assetTypeNames = a2.assetTypeNames
        local v1 = true

        if a1.itemType ~= Enums.ItemTypes.Bundle then
            v1 = a1.itemType == "Bundle"
        end

        if not v1 then
            return (getAssetTypeDisplayName(a1.itemSubType, assetTypeNames))
        end

        if a1.itemSubType and assetTypeNames and assetTypeNames[a1.itemSubType] then
            return assetTypeNames[a1.itemSubType]
        end

        if a2 and a2.bundle then
            return a2.bundle
        end

        return "Bundle"
    end,
    shouldShowBundleParts = function(a1) -- Line: 86; upvalues: getPriceStatusInShop (val), PriceStatus (val)
        local v1 = getPriceStatusInShop(a1)

        if not a1.isOwned then
            local v2 = true

            if v1 ~= PriceStatus.Free then
                v2 = true

                if v1 ~= PriceStatus.PurchaseFromRoblox then
                    v2 = v1 == PriceStatus.PurchaseFromResale
                end
            end

            if v2 then
                v2 = false

                if a1.bundlePartsCount ~= nil then
                    v2 = 0 < a1.bundlePartsCount
                end

                return v2
            end
        end

        return false
    end,
    ASSET_TYPE_LOCALIZATION_KEYS = Constants.AssetLocalizationKeys,
    BUNDLE_TYPE_LOCALIZATION_KEYS = Constants.BundleLocalizationKeys,
    PRICE_STATUS_LOCALIZATION_KEYS = Constants.PriceStatusLocalizationKeys,
}