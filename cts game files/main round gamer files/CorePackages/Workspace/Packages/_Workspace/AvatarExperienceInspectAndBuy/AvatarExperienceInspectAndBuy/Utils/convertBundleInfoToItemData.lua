-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Utils.convertBundleInfoToItemData
-- Decompile time: 2.97 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent

require(AvatarExperienceInspectAndBuy.Types)

local AXCommon = require(AvatarExperienceInspectAndBuy.Parent.AXCommon)
local ItemTypeEnum = require(AvatarExperienceInspectAndBuy.Parent.AvatarExperienceModel).Enums.ItemTypeEnum
local SalesLocationType = AXCommon.Enums.SalesLocationType
local tutils = require(Parent.tutils)
local FFlagAXMarketplaceLicensingItemCards = (require(Parent.AvatarExperienceFlags)).FFlagAXMarketplaceLicensingItemCards

return function(a1, a2)
    -- Line: 23
    -- upvalues: tutils (val), ItemTypeEnum (val), FFlagAXMarketplaceLicensingItemCards (val), SalesLocationType (val)
    -- types: a2: table?
    local v1 = 0

    if a2 then
        v1 = tutils.fieldCount(a2)
    end

    local v2 = {}

    if a1.assetsInBundle then
        for i, j in a1.assetsInBundle do
            table.insert(
                v2,
                {
                    id = tostring(j.id),
                    assetType = tostring(j.assetType),
                    isIncluded = j.isIncluded,
                    meta = j.meta,
                    name = j.name,
                }
            )
        end
    end

    local v3 = {
        id = a1.bundleId,
        name = a1.name,
        description = a1.description,
        itemType = ItemTypeEnum.Bundle,
        itemSubType = a1.bundleType,
        creator = {
            creatorId = a1.creatorId or "",
            creatorName = a1.creatorName or "",
            creatorHasVerifiedBadge = a1.creatorHasVerifiedBadge or false,
        },
        itemLicensingInfo = if not FFlagAXMarketplaceLicensingItemCards then nil else a1.itemLicensingInfo,
    }
    local saleLocationType = a1.saleLocationType or SalesLocationType.Invalid
    v3.saleLocationType = saleLocationType
    local itemRestrictions = a1.itemRestrictions or {}
    v3.itemRestrictions = itemRestrictions
    v3.priceInRobux = a1.price
    v3.noPriceStatus = a1.noPriceStatus
    v3.catalogPriceStatus = a1.catalogPriceStatus
    v3.isOwned = a1.owned
    v3.hasResellers = a1.hasResellers
    v3.isOffSale = a1.isOffSale
    v3.collectibleItemId = a1.collectibleItemId
    v3.collectibleItemDetails = {
        quantityLimitPerUser = a1.collectibleQuantityLimitPerUser,
        collectibleLowestAvailableResaleProductId = a1.collectibleLowestAvailableResaleProductId,
        collectibleLowestAvailableResaleItemInstanceId = a1.collectibleLowestAvailableResaleItemInstanceId,
        unitsAvailableForConsumption = a1.remaining,
        hasResellers = a1.hasResellers,
        lowestResalePrice = a1.collectibleLowestResalePrice,
        resellableCount = a1.resellableCount or v1,
        totalQuantity = a1.collectibleTotalQuantity or 0,
    }
    v3.assetsInBundle = v2
    v3.favoritesDetails = {isFavorited = a1.isFavorited, numFavorites = a1.numFavorites}

    return v3
end