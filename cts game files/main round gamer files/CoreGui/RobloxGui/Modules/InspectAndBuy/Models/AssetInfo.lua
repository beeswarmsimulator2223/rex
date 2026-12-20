-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Models.AssetInfo
-- Decompile time: 9.53 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Dash = require(CorePackages.Packages.Dash)
local FFlagAXMarketplaceLicensing = require(CorePackages.Workspace.Packages.AvatarExperienceFlags).FFlagAXMarketplaceLicensing
local FFlagAXIaBPlusExclusiveUpsell = require(CorePackages.Workspace.Packages.AvatarExperienceFlags).FFlagAXIaBPlusExclusiveUpsell
local Parent = script.Parent.Parent
local MockId = require(Parent.MockId)
local Constants = require(Parent.Constants)

require(CorePackages.Workspace.Packages.AvatarExperienceInspectAndBuy)

local AvatarExperienceCommon = require(CorePackages.Workspace.Packages.AvatarExperienceCommon)
local ItemRestrictions = AvatarExperienceCommon.Enums.ItemRestrictions
local getRawItemLicensingInfo = AvatarExperienceCommon.Utils.getRawItemLicensingInfo
local parseItemLicensing = AvatarExperienceCommon.Utils.parseItemLicensing
local GetFFlagIBEnableCollectiblesSystemSupport = require(Parent.Flags.GetFFlagIBEnableCollectiblesSystemSupport)
local u54 = {}

local function v1(a1) -- Line: 58
    return math.round(a1 * 100) / 100
end

function u54.new() -- Line: 62
    return {}
end

function u54.mock() -- Line: 68; upvalues: u54 (val), MockId (val), GetFFlagIBEnableCollectiblesSystemSupport (val)
    local v1 = u54.new()
    v1.name = ""
    v1.assetId = MockId()
    v1.assetTypeId = ""
    v1.creatorId = ""
    v1.creatorName = ""
    v1.creatorHasVerifiedBadge = false
    v1.owned = false
    v1.isForSale = false
    v1.description = ""
    v1.price = ""
    v1.productId = ""
    v1.isLimited = false
    v1.isLimitedUnique = if not GetFFlagIBEnableCollectiblesSystemSupport() then nil else false
    v1.collectibleIsLimited = if not GetFFlagIBEnableCollectiblesSystemSupport() then nil else false
    v1.bundlesAssetIsIn = {}
    v1.parentBundleId = nil
    v1.numFavorites = 0
    v1.minimumMembershipLevel = 0
    v1.collectibleItemId = ""
    v1.collectibleProductId = ""
    v1.collectibleLowestResalePrice = 0
    v1.collectibleLowestAvailableResaleProductId = ""
    v1.collectibleLowestAvailableResaleItemInstanceId = ""
    v1.collectibleQuantityLimitPerUser = 0
    v1.remaining = 0
    v1.creatingUniverseId = nil

    return v1
end

function u54.fromBulkPurchaseResult(a1, a2) -- Line: 110; upvalues: u54 (val), ItemRestrictions (val)
    local v1 = u54.new()
    local itemRestrictions = if not a2 then
        {}
    else
        if not a2.itemRestrictions then {} else a2.itemRestrictions
    v1.resellableCount = if not a2 then
        0
    else
        if not a2.resellableCount then 0 else a2.resellableCount

    if a1.status == Enum.MarketplaceItemPurchaseStatus.Success
        and a1.type == Enum.MarketplaceProductType.AvatarAsset then
        v1.owned = true

        if itemRestrictions[ItemRestrictions.Collectible]
            or itemRestrictions[ItemRestrictions.Limited]
            or itemRestrictions[ItemRestrictions.LimitedUnique] then
            v1.resellableCount = v1.resellableCount + 1
        end
    end

    return v1
end

function u54.fromAvatarPreviewItem(a1)
    -- Line: 132
    -- upvalues: u54 (val), FFlagAXMarketplaceLicensing (val), parseItemLicensing (val), getRawItemLicensingInfo (val)
    -- upvalues: FFlagAXIaBPlusExclusiveUpsell (val)
    local v1 = u54.new()
    v1.name = a1.name
    v1.description = a1.description
    v1.price = a1.priceInRobux
    v1.productId = tostring(a1.productId)
    v1.collectibleItemId = a1.collectibleItemId
    v1.owned = 0 < a1.quantityOwned
    v1.resellableCount = a1.quantityOwned
    v1.creatorId = tostring(a1.creator.id)
    v1.creatorName = a1.creator.name
    v1.creatorHasVerifiedBadge = a1.creator.hasVerifiedBadge
    v1.assetId = tostring(a1.id)
    v1.assetTypeId = tostring(a1.assetType)
    v1.productId = tostring(a1.productId)
    v1.isForSale = a1.isPurchasable
    v1.noPriceStatus = a1.noPriceStatus
    v1.meta = a1.meta

    if FFlagAXMarketplaceLicensing then
        v1.itemLicensingInfo = parseItemLicensing(getRawItemLicensingInfo(a1))
    end

    if FFlagAXIaBPlusExclusiveUpsell then
        v1.isPlusExclusive = a1.isPlusExclusive
    end

    if a1.itemRestrictions then
        local v2 = {}

        for i, j in a1.itemRestrictions do
            v2[j] = true
        end

        v1.itemRestrictions = v2
    end

    return v1
end

function u54.fromGetProductInfo(a1)
    -- Line: 169
    -- upvalues: u54 (val), Constants (val), GetFFlagIBEnableCollectiblesSystemSupport (val)
    local v1 = u54.new()
    v1.name = a1.Name
    v1.description = a1.Description
    v1.price = a1.PriceInRobux
    v1.productType = a1.ProductType
    v1.remaining = a1.Remaining
    v1.creatorId = tostring(a1.Creator.Id)
    v1.creatorName = a1.Creator.Name
    v1.assetId = tostring(a1.AssetId)
    v1.assetTypeId = tostring(a1.AssetTypeId)
    v1.productId = tostring(a1.ProductId)
    v1.isForSale = a1.IsForSale
    v1.canBeSoldInThisGame = a1.CanBeSoldInThisGame
    v1.saleLocation = a1.SaleLocation
    v1.remaining = a1.Remaining or 0

    if v1.productType == Constants.ProductType.CollectibleItem then
        v1.collectibleItemId = a1.CollectibleItemId or ""
        v1.collectibleProductId = a1.CollectibleProductId or ""

        if a1.CollectiblesItemDetails then
            v1.collectibleLowestResalePrice = a1.CollectiblesItemDetails.CollectibleLowestResalePrice or 0
            v1.collectibleLowestAvailableResaleProductId = a1.CollectiblesItemDetails.CollectibleLowestAvailableResaleProductId
                or ""
            v1.collectibleLowestAvailableResaleItemInstanceId = a1.CollectiblesItemDetails.CollectibleLowestAvailableResaleItemInstanceId
                or ""
            v1.collectibleQuantityLimitPerUser = a1.CollectiblesItemDetails.CollectibleQuantityLimitPerUser
                or 0
            v1.collectibleIsLimited = a1.CollectiblesItemDetails.IsLimited
        end
    end

    v1.creatorHasVerifiedBadge = a1.Creator.HasVerifiedBadge

    if GetFFlagIBEnableCollectiblesSystemSupport() then
        v1.isLimited = a1.IsLimited
        v1.isLimitedUnique = a1.IsLimitedUnique

        return v1
    end

    local IsLimited = a1.IsLimited or a1.IsLimitedUnique
    v1.isLimited = IsLimited

    return v1
end

function u54.fromHumanoidDescription(a1) -- Line: 214; upvalues: u54 (val)
    local v1 = u54.new()
    v1.assetId = tostring(a1)

    return v1
end

function u54.fromHumanoidDescriptionAccessory(a1) -- Line: 222; upvalues: u54 (val)
    local v1 = u54.new()
    v1.assetId = tostring(a1.AssetId)
    v1.meta = {}
    v1.meta.position = {
        x = math.round(a1.Position.X * 100) / 100,
        y = math.round(a1.Position.Y * 100) / 100,
        z = math.round(a1.Position.Z * 100) / 100,
    }
    v1.meta.rotation = {
        x = math.round(a1.Rotation.X * 100) / 100,
        y = math.round(a1.Rotation.Y * 100) / 100,
        z = math.round(a1.Rotation.Z * 100) / 100,
    }
    v1.meta.scale = {
        x = math.round(a1.Scale.X * 100) / 100,
        y = math.round(a1.Scale.Y * 100) / 100,
        z = math.round(a1.Scale.Z * 100) / 100,
    }

    if a1.IsLayered then
        v1.meta.order = a1.Order
    end

    return v1
end

function u54.fromGetAssetBundles(a1, a2) -- Line: 252; upvalues: u54 (val)
    local v1 = u54.new()
    v1.assetId = tostring(a1)
    v1.bundlesAssetIsIn = a2

    return v1
end

function u54.fromGetFavoriteForAsset(a1, a2) -- Line: 262; upvalues: u54 (val); types: a1: string, a2: boolean
    local v1 = u54.new()
    v1.assetId = tostring(a1)
    v1.isFavorited = a2

    return v1
end

function u54.fromBundleInfo(a1, a2) -- Line: 269; upvalues: u54 (val), Constants (val)
    local v1 = u54.new()
    v1.assetId = tostring(a1)
    v1.parentBundleId = a2.bundleId
    v1.bundlesAssetIsIn = {a2.bundleId}
    v1.collectibleItemId = a2.collectibleItemId
    v1.collectibleProductId = a2.collectibleProductId
    v1.collectibleLowestResalePrice = a2.collectibleLowestResalePrice
    v1.collectibleLowestAvailableResaleProductId = a2.collectibleLowestAvailableResaleProductId
    v1.collectibleLowestAvailableResaleItemInstanceId = a2.collectibleLowestAvailableResaleItemInstanceId
    v1.collectibleQuantityLimitPerUser = a2.collectibleQuantityLimitPerUser
    v1.collectibleIsLimited = a2.collectibleIsLimited
    v1.isForSale = a2.isForSale
    v1.remaining = a2.remaining
    v1.owned = a2.owned

    if not v1.collectibleIsLimited then
        local isForSale = v1.isForSale and not v1.owned
        v1.isForSale = isForSale
    end

    v1.description = a2.description or ""
    v1.productType = Constants.ProductType.CollectibleItem

    if a2.price then
        v1.price = a2.price
    end

    return v1
end

function u54.fromGetAssetFavoriteCount(a1, a2) -- Line: 311; upvalues: u54 (val)
    local v1 = u54.new()
    v1.assetId = tostring(a1)
    v1.numFavorites = a2

    return v1
end

function u54.fromGetEconomyProductInfo(a1, a2, a3, a4, a5) -- Line: 320; upvalues: u54 (val)
    local v1 = u54.new()
    v1.assetId = tostring(a1.assetId)
    v1.owned = a2

    if a3 then
        v1.price = a3
    end

    v1.isForSale = a4
    v1.premiumPricing = a5

    return v1
end

function u54.fromGetItemDetailsV2(a1)
    -- Line: 334
    -- upvalues: u54 (val), getRawItemLicensingInfo (val), FFlagAXMarketplaceLicensing (val), parseItemLicensing (val)
    -- upvalues: Cryo (val)
    local v1 = u54.new()
    v1.assetId = tostring(a1.id)
    v1.isForSale = a1.isPurchasable
    v1.price = a1.price or 0
    v1.hasResellers = a1.hasResellers
    v1.collectibleItemId = a1.collectibleItemId
    local v2 = {}

    if a1.itemRestrictions then
        for i, j in a1.itemRestrictions do
            v2[j] = true
        end

        v1.itemRestrictions = v2
    end

    v1.saleLocationType = a1.saleLocationType
    v1.remaining = a1.unitsAvailableForConsumption
    v1.collectibleTotalQuantity = a1.totalQuantity
    v1.collectibleLowestResalePrice = a1.lowestResalePrice
    v1.isOffSale = a1.isOffSale
    v1.saleLocationType = a1.saleLocationType
    v1.numFavorites = a1.favoriteCount
    v1.catalogPriceStatus = a1.priceStatus
    v1.timedOptions = a1.timedOptions
    local v3 = getRawItemLicensingInfo(a1)

    if FFlagAXMarketplaceLicensing and v3 ~= nil then
        local None = parseItemLicensing(v3) or Cryo.None
        v1.itemLicensingInfo = None
    end

    return v1
end

function u54.fromGetItemDetails(a1) -- Line: 369; upvalues: u54 (val)
    local v1 = u54.new()
    v1.assetId = tostring(a1.Id)
    v1.owned = a1.Owned
    v1.isForSale = a1.IsPurchasable
    v1.price = a1.Price or 0
    v1.hasResellers = a1.HasResellers
    v1.collectibleItemId = a1.CollectibleItemId
    local v2 = {}

    if a1.ItemRestrictions then
        for i, j in a1.ItemRestrictions do
            v2[j] = true
        end

        v1.itemRestrictions = v2
    end

    v1.saleLocationType = a1.SaleLocationType
    v1.remaining = a1.UnitsAvailableForConsumption
    v1.collectibleTotalQuantity = a1.TotalQuantity
    v1.collectibleLowestResalePrice = a1.LowestResalePrice
    v1.isOffSale = a1.IsOffSale
    v1.saleLocationType = a1.SaleLocationType
    v1.numFavorites = a1.FavoriteCount
    v1.catalogPriceStatus = a1.PriceStatus
    v1.creatingUniverseId = a1.CreatingUniverseId

    return v1
end

function u54.fromPurchaseSuccess(a1) -- Line: 401; upvalues: u54 (val)
    local v1 = u54.new()
    v1.assetId = tostring(a1)
    v1.owned = true

    return v1
end

function u54.fromGetVersionInfo(a1, a2) -- Line: 414; upvalues: u54 (val)
    local v1 = u54.new()
    v1.assetId = tostring(a1)
    v1.creatingUniverseId = if not a2.creatingUniverseId then
        nil
    else
        tostring(a2.creatingUniverseId)

    return v1
end

function u54.getSaleDetailsForCollectibles(a1) -- Line: 425; upvalues: Dash (val), Constants (val)
    local v1 = Dash.joinDeep(
        {},
        a1
    )
    local saleLocation = a1.saleLocation

    if a1.productType ~= Constants.ProductType.CollectibleItem then
        local isForSale_3 = a1.isForSale and a1.canBeSoldInThisGame
        v1.isForSale = isForSale_3

        if a1.canBeSoldInThisGame == nil then
            v1.isForSale = a1.isForSale
        end

        return v1
    end

    local v2 = saleLocation
        and saleLocation.SaleLocationType ~= Constants.SaleLocationType.ShopOnly
    local v3 = saleLocation
        and saleLocation.SaleLocationType ~= Constants.SaleLocationType.ShopAndExperiencesById
    local v4 = saleLocation

    if v4 then
        v4 = false

        if saleLocation.SaleLocationType == Constants.SaleLocationType.ShopAndExperiencesById then
            v4 = false

            if type(saleLocation.UniverseIds) == "table" then
                v4 = table.find(saleLocation.UniverseIds, game.GameId) ~= nil
            end
        end
    end

    local v5 = saleLocation
        and saleLocation.SaleLocationType ~= Constants.SaleLocationType.ExperiencesDevApiOnly
    local isForSale = a1.isForSale
        and a1.canBeSoldInThisGame and v2 and (if v3 then v5 else v4 and v5)
    v1.isForSale = isForSale

    if a1.collectibleIsLimited then
        return v1
    end

    local isForSale_2 = v1.isForSale and not v1.owned
    v1.isForSale = isForSale_2

    return v1
end

return u54