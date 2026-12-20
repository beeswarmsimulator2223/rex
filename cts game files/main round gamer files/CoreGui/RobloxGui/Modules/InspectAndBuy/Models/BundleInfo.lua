-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Models.BundleInfo
-- Decompile time: 7.30 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Dash = require(CorePackages.Packages.Dash)
local FFlagAXMarketplaceLicensing = require(CorePackages.Workspace.Packages.AvatarExperienceFlags).FFlagAXMarketplaceLicensing
local Parent_2 = script.Parent.Parent
local Constants = require(Parent_2.Constants)

require(CorePackages.Workspace.Packages.AvatarExperienceInspectAndBuy)

local AvatarExperienceCommon = require(CorePackages.Workspace.Packages.AvatarExperienceCommon)
local ItemRestrictions = AvatarExperienceCommon.Enums.ItemRestrictions
local getRawItemLicensingInfo = AvatarExperienceCommon.Utils.getRawItemLicensingInfo
local parseItemLicensing = AvatarExperienceCommon.Utils.parseItemLicensing
local MockId = require(script.Parent.Parent.MockId)
local u47 = {}

function u47.new() -- Line: 43
    return {}
end

function u47.mock() -- Line: 49; upvalues: u47 (val), MockId (val)
    local v1 = u47.new()
    v1.name = ""
    v1.bundleId = MockId()
    v1.description = ""
    v1.bundleType = ""
    v1.creatorId = ""
    v1.creatorName = ""
    v1.productId = ""
    v1.isForSale = false
    v1.price = ""
    v1.assetIds = {}
    v1.numFavorites = 0
    v1.costumeId = ""
    v1.owned = false
    v1.isForSale = false
    v1.collectibleItemId = ""
    v1.collectibleIsLimited = nil
    v1.collectibleProductId = ""
    v1.collectibleLowestResalePrice = 0
    v1.collectibleLowestAvailableResaleProductId = ""
    v1.collectibleLowestAvailableResaleItemInstanceId = ""
    v1.collectibleQuantityLimitPerUser = 0
    v1.remaining = 0
    v1.productType = ""

    return v1
end

function u47.fromBulkPurchaseResult(a1, a2) -- Line: 82; upvalues: u47 (val), ItemRestrictions (val)
    local v1 = u47.new()
    local itemRestrictions = if not a2 then
        {}
    else
        if not a2.itemRestrictions then {} else a2.itemRestrictions
    v1.resellableCount = if not a2 then
        0
    else
        if not a2.resellableCount then 0 else a2.resellableCount

    if a1.status == Enum.MarketplaceItemPurchaseStatus.Success
        and a1.type == Enum.MarketplaceProductType.AvatarBundle then
        v1.owned = true

        if itemRestrictions[ItemRestrictions.Collectible]
            or itemRestrictions[ItemRestrictions.Limited]
            or itemRestrictions[ItemRestrictions.LimitedUnique] then
            v1.resellableCount = v1.resellableCount + 1
        end
    end

    return v1
end

function u47.fromGetFavoriteForAsset(a1, a2) -- Line: 111; upvalues: u47 (val); types: a1: string, a2: boolean
    local v1 = u47.new()
    v1.bundleId = tostring(a1)
    v1.isFavorited = a2

    return v1
end

function u47.fromAvatarPreviewItem(a1)
    -- Line: 118
    -- upvalues: u47 (val), FFlagAXMarketplaceLicensing (val), parseItemLicensing (val), getRawItemLicensingInfo (val)
    local v1 = u47.new()
    v1.name = a1.name
    v1.description = a1.description
    v1.price = a1.priceInRobux
    v1.isForSale = a1.isPurchasable
    v1.productId = tostring(a1.productId)
    v1.collectibleItemId = a1.collectibleItemId
    v1.collectibleProductId = a1.collectibleProductId
    v1.owned = 0 < a1.quantityOwned
    v1.resellableCount = a1.quantityOwned
    v1.creatorId = tostring(a1.creator.id)
    v1.creatorName = a1.creator.name
    v1.creatorHasVerifiedBadge = a1.creator.hasVerifiedBadge
    v1.bundleId = tostring(a1.id)
    v1.bundleType = tostring(a1.bundleType)
    v1.noPriceStatus = a1.noPriceStatus

    if FFlagAXMarketplaceLicensing then
        v1.itemLicensingInfo = parseItemLicensing(getRawItemLicensingInfo(a1))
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
                }
            )
        end
    end

    v1.assetsInBundle = v2

    if a1.itemRestrictions then
        local v3 = {}

        for k, n in a1.itemRestrictions do
            v3[n] = true
        end

        v1.itemRestrictions = v3
    end

    return v1
end

function u47.fromGetAssetBundles(a1) -- Line: 166; upvalues: u47 (val), Constants (val)
    local v1 = u47.new()
    v1.name = a1.name
    v1.bundleId = tostring(a1.id)
    v1.description = a1.description
    v1.bundleType = a1.bundleType
    v1.creatorId = tostring(a1.creator.id)
    v1.creatorName = a1.creator.name
    v1.productId = tostring(a1.product.id)

    if a1.collectibleItemDetail then
        v1.isForSale = a1.collectibleItemDetail.saleStatus == Constants.SaleStatus.OnSale
        v1.collectibleItemId = a1.collectibleItemDetail.collectibleItemId or ""
        v1.collectibleProductId = a1.collectibleItemDetail.collectibleProductId or ""
        v1.collectibleLowestResalePrice = a1.collectibleItemDetail.lowestResalePrice or 0
        v1.collectibleLowestAvailableResaleProductId = a1.collectibleItemDetail.lowestAvailableResaleProductId
            or ""
        v1.collectibleLowestAvailableResaleItemInstanceId = a1.collectibleItemDetail.lowestAvailableResaleItemInstanceId
            or ""
        v1.collectibleQuantityLimitPerUser = a1.collectibleItemDetail.quantityLimitPerUser or 0
        v1.productType = Constants.ProductType.CollectibleItem
        v1.price = a1.collectibleItemDetail.price
        v1.remaining = a1.collectibleItemDetail.unitsAvailable or 0
        v1.collectibleIsLimited = a1.collectibleItemDetail.collectibleItemType == "Limited"
        v1.saleLocation = a1.collectibleItemDetail.saleLocation
    end

    v1.assetIds = {}

    for k, v in pairs(a1.items) do
        if v.type ~= "UserOutfit" then
            table.insert(v1.assetIds, (tostring(v.id)))
        else
            v1.costumeId = tostring(v.id)
        end
    end

    return v1
end

function u47.fromGetItemDetailsV2(a1)
    -- Line: 213
    -- upvalues: u47 (val), getRawItemLicensingInfo (val), FFlagAXMarketplaceLicensing (val), parseItemLicensing (val)
    -- upvalues: Cryo (val)
    local v1 = u47.new()
    v1.bundleId = tostring(a1.id)
    v1.isForSale = a1.isPurchasable
    v1.price = a1.price or 0
    v1.hasResellers = a1.hasResellers
    v1.collectibleItemId = a1.collectibleItemId
    v1.remaining = a1.unitsAvailableForConsumption
    v1.collectibleTotalQuantity = a1.totalQuantity
    v1.collectibleLowestResalePrice = a1.lowestResalePrice
    v1.isOffSale = a1.isOffSale
    v1.saleLocationType = a1.saleLocationType
    v1.numFavorites = a1.favoriteCount
    v1.catalogPriceStatus = a1.priceStatus
    local v2 = getRawItemLicensingInfo(a1)

    if FFlagAXMarketplaceLicensing and v2 ~= nil then
        local None = parseItemLicensing(v2) or Cryo.None
        v1.itemLicensingInfo = None
    end

    local v3 = {}

    if a1.bundledItems then
        for i, j in a1.bundledItems do
            table.insert(
                v3,
                {id = tostring(j.id), name = j.name}
            )
        end
    end

    v1.assetsInBundle = v3

    return v1
end

function u47.fromGetItemDetails(a1) -- Line: 249; upvalues: u47 (val)
    local v1 = u47.new()
    v1.bundleId = tostring(a1.Id)
    v1.owned = a1.Owned
    v1.isForSale = a1.IsPurchasable
    v1.price = a1.Price or 0
    v1.hasResellers = a1.HasResellers
    v1.collectibleItemId = a1.CollectibleItemId
    v1.remaining = a1.UnitsAvailableForConsumption
    v1.collectibleTotalQuantity = a1.TotalQuantity
    v1.collectibleLowestResalePrice = a1.LowestResalePrice
    v1.isOffSale = a1.IsOffSale
    v1.saleLocationType = a1.SaleLocationType
    v1.numFavorites = a1.FavoriteCount
    v1.catalogPriceStatus = a1.PriceStatus
    local v2 = {}

    if a1.BundledItems then
        for i, j in a1.BundledItems do
            table.insert(
                v2,
                {id = tostring(j.Id), name = j.Name}
            )
        end
    end

    v1.assetsInBundle = v2

    return v1
end

function u47.fromGetBundleFavoriteCount(a1, a2) -- Line: 282; upvalues: u47 (val)
    local v1 = u47.new()
    v1.bundleId = tostring(a1)
    v1.numFavorites = a2

    return v1
end

function u47.fromGetEconomyProductInfo(a1, a2, a3, a4) -- Line: 289; upvalues: u47 (val)
    local v1 = u47.new()
    v1.bundleId = tostring(a2)
    v1.owned = a1
    v1.price = a3
    v1.isForSale = a4

    return v1
end

function u47.fromPurchaseSuccess(a1) -- Line: 298; upvalues: u47 (val)
    local v1 = u47.new()
    v1.bundleId = tostring(a1)
    v1.owned = true

    return v1
end

function u47.getSaleDetailsForCollectibles(a1) -- Line: 305; upvalues: Dash (val), Constants (val)
    local v1 = Dash.joinDeep(
        {},
        a1
    )

    if a1.productType == Constants.ProductType.CollectibleItem then
        local saleLocation = v1.saleLocation
        local v2 = saleLocation
            and saleLocation.saleLocationTypeId ~= Constants.SaleLocationType.ShopOnly
        local v3 = saleLocation
            and saleLocation.saleLocationTypeId
                ~= Constants.SaleLocationType.ShopAndExperiencesById
        local v4 = saleLocation

        if v4 then
            v4 = false

            if saleLocation.saleLocationTypeId == Constants.SaleLocationType.ShopAndExperiencesById then
                v4 = false

                if type(saleLocation.universeIds) == "table" then
                    v4 = table.find(saleLocation.universeIds, game.GameId) ~= nil
                end
            end
        end

        local v5 = saleLocation
            and saleLocation.saleLocationTypeId ~= Constants.SaleLocationType.ExperiencesDevApiOnly
        local isForSale = v1.isForSale and v2 and (if v3 then v5 else v4 and v5)
        v1.isForSale = isForSale

        if not a1.collectibleIsLimited then
            local isForSale_2 = v1.isForSale and not v1.owned
            v1.isForSale = isForSale_2
        end
    end

    return v1
end

return u47