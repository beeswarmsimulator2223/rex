-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Utils.convertAssetInfoToItemData
-- Decompile time: 3.42 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent

require(AvatarExperienceInspectAndBuy.Types)

local AvatarExperienceModel = require(AvatarExperienceInspectAndBuy.Parent.AvatarExperienceModel)
local tutils = require(Parent.tutils)
local ItemTypeEnum = AvatarExperienceModel.Enums.ItemTypeEnum
local FFlagAXMarketplaceLicensingItemCards = require(Parent.AvatarExperienceFlags).FFlagAXMarketplaceLicensingItemCards
local FFlagAXIaBPlusExclusiveUpsell = (require(Parent.AvatarExperienceFlags)).FFlagAXIaBPlusExclusiveUpsell

return function(a1, a2)
    -- Line: 23
    -- upvalues: tutils (val), ItemTypeEnum (val), FFlagAXMarketplaceLicensingItemCards (val)
    -- upvalues: FFlagAXIaBPlusExclusiveUpsell (val)
    -- types: a2: table?
    local v1 = 0

    if a2 then
        v1 = tutils.fieldCount(a2)
    end

    local v2 = {
        id = a1.assetId,
        name = a1.name,
        meta = a1.meta,
        description = a1.description,
        itemType = ItemTypeEnum.Asset,
        itemSubType = a1.assetTypeId,
    }
    v2.creator = {
        creatorId = a1.creatorId or "",
        creatorName = a1.creatorName or "",
        creatorHasVerifiedBadge = a1.creatorHasVerifiedBadge or false,
    }
    v2.itemLicensingInfo = if not FFlagAXMarketplaceLicensingItemCards then nil else a1.itemLicensingInfo
    v2.saleLocationType = a1.saleLocationType
    local itemRestrictions = a1.itemRestrictions or {}
    v2.itemRestrictions = itemRestrictions
    v2.priceInRobux = a1.price
    v2.noPriceStatus = a1.noPriceStatus
    v2.catalogPriceStatus = a1.catalogPriceStatus
    v2.isOwned = a1.owned
    v2.isOffSale = a1.isOffSale
    v2.collectibleItemId = a1.collectibleItemId
    v2.creatingUniverseId = a1.creatingUniverseId
    local v3 = {
        quantityLimitPerUser = a1.collectibleQuantityLimitPerUser,
        resellableCount = a1.resellableCount or v1,
        collectibleLowestAvailableResaleProductId = a1.collectibleLowestAvailableResaleProductId,
        collectibleLowestAvailableResaleItemInstanceId = a1.collectibleLowestAvailableResaleItemInstanceId,
        unitsAvailableForConsumption = a1.remaining,
    }
    local hasResellers = a1.hasResellers

    if not hasResellers then
        if a1.collectibleLowestAvailableResaleProductId == nil then
            hasResellers = false
        else
            hasResellers = true

            if a1.collectibleLowestAvailableResaleProductId == "" then
                hasResellers = false
            end
        end
    end

    v3.hasResellers = hasResellers
    v3.lowestResalePrice = a1.collectibleLowestResalePrice or 0
    v3.totalQuantity = a1.collectibleTotalQuantity or 0
    v3.experiences = a1 and a1.saleLocation and a1.saleLocation.UniverseIds or {}
    v2.collectibleItemDetails = v3
    v2.favoritesDetails = {numFavorites = a1.numFavorites, isFavorited = a1.isFavorited}
    v2.timedOptions = a1.timedOptions
    v2.isPlusExclusive = if not FFlagAXIaBPlusExclusiveUpsell then nil else a1.isPlusExclusive

    return v2
end