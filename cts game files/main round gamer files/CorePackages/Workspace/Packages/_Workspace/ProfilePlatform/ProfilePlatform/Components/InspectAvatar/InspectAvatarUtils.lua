-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.InspectAvatarUtils
-- Decompile time: 27.09 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent

require(ProfilePlatform.Common.AssetInfo)
require(Parent.CatalogNetworking)

local AvatarExperienceInspectAndBuy = require(Parent.AvatarExperienceInspectAndBuy)
local getPriceStatusInShop = AvatarExperienceInspectAndBuy.Utils.getPriceStatusInShop
local PriceStatus = AvatarExperienceInspectAndBuy.Enums.PriceStatus

require(ProfilePlatform.Common.Types)

local Enums = require(ProfilePlatform.Common.Enums)
local SalesLocationType = require(Parent.AvatarExperienceCommon).Enums.SalesLocationType

require(ProfilePlatform.Analytics.sendProfilePurchaseEvents)

local v1 = {
    [61] = true,
    [60] = true,
    [55] = true,
    [56] = true,
    [57] = true,
    [58] = true,
    [59] = true,
    [48] = true,
    [9] = true,
}
local u47 = {}

for i, j in Enum.AvatarAssetType:GetEnumItems() do
    if not v1[j.Value] then
        u47[j.Value] = true
    end
end

local function normalizeSaleLocationType(a1) -- Line: 185; upvalues: SalesLocationType (val)
    if a1.saleLocationType == SalesLocationType.ShopOnly then
        return SalesLocationType.ShopAndAllExperiences
    end

    return a1.saleLocationType
end

local function resolveIsOwned(a1, a2, a3) -- Line: 194; types: a3: boolean?
    if a2 and a2.quantityOwned ~= nil then
        return 0 < a2.quantityOwned
    end

    if a3 ~= nil then
        return a3
    end

    return a1.owned == true
end

local function buildItemRestrictions(a1) -- Line: 207
    local itemRestrictions = a1.itemRestrictions

    if itemRestrictions and #itemRestrictions ~= 0 then
        local v1 = {}

        for i, j in itemRestrictions do
            v1[j] = true
        end

        return v1
    end

    return nil
end

local function buildCollectibleItemDetails(a1, a2, a3) -- Line: 219; types: a3: string?
    local hasResellers = a1.hasResellers
        or a1.unitsAvailableForConsumption
            or a1.totalQuantity or a1.lowestResalePrice or a2 and a2.quantityOwned
    local v1 = nil

    if hasResellers then
        v1 = {
            hasResellers = a1.hasResellers,
            unitsAvailableForConsumption = a1.unitsAvailableForConsumption,
            totalQuantity = a1.totalQuantity,
            lowestResalePrice = a1.lowestResalePrice,
            resellableCount = if not a2 then nil else a2.quantityOwned,
            collectibleLowestAvailableResaleProductId = a3,
        }
    end

    return v1
end

local function buildAssetsInBundle(a1, a2) -- Line: 245
    local v1
    local v2 = nil

    if a2 and a2.assetsInBundle then
        v1 = {}

        for i, j in a2.assetsInBundle do
            table.insert(
                v1,
                {
                    id = tostring(j.id),
                    assetType = tostring(j.assetType),
                    isIncluded = j.isIncluded,
                }
            )
        end

        return v1
    end

    if a1.bundledItems then
        v1 = {}

        for k, n in a1.bundledItems do
            if n.type == "Asset" and n.assetType then
                table.insert(
                    v1,
                    {id = tostring(n.id), assetType = tostring(n.assetType)}
                )
            end
        end

        if #v1 > 0 then
            v2 = v1
        end
    end

    return v2
end

local function computeBundleParts(a1, a2, a3) -- Line: 276; upvalues: u47 (val); types: a3: table
    local v1, v2
    local v3 = 0
    local v4 = {}

    if a2 and a2.assetsInBundle then
        v1 = nil
        v2 = nil

        for i, j in a2.assetsInBundle, v1, v2 do
            if a3[tostring(j.id)] then
                v3 = v3 + 1

                if u47[j.assetType] == true then
                    table.insert(v4, j.id)
                end
            end
        end

        return v3, v4
    end

    if a1.bundledItems then
        v1 = nil
        v2 = nil

        for k, n in a1.bundledItems, v1, v2 do
            if n.type == "Asset" then
                v3 = v3 + 1

                if n.assetType and u47[n.assetType] == true then
                    table.insert(v4, n.id)
                end
            end
        end
    end

    return v3, v4
end

local function extractTaxonomyName(a1) -- Line: 305
    if a1.taxonomy and #a1.taxonomy > 0 then
        return a1.taxonomy[1].taxonomyName
    end

    return nil
end

return {
    isWearableAssetType = function(a1) -- Line: 52; upvalues: u47 (val); types: a1: number
        return u47[a1] == true
    end,
    expandBundleToAssetIds = function(a1) -- Line: 56
        local v1 = {}

        if a1.bundledItems then
            for i, j in a1.bundledItems do
                if j.type == "Asset" then
                    table.insert(v1, j.id)
                end
            end
        end

        return v1
    end,
    collectBundleComponentIds = function(a1, a2) -- Line: 72; types: a1: table, a2: table
        local v1
        local v2 = {}
        local v3 = nil
        local v4 = nil

        for i, j in a1, v3, v4 do
            v1 = a2[j]

            if v1 and v1.assetsInBundle then
                for k, n in v1.assetsInBundle do
                    v2[(tostring(n.id))] = true
                end
            end
        end

        return v2
    end,
    buildItemData = function(a1, a2, a3, a4, a5, a6)
        -- Line: 312
        -- upvalues: computeBundleParts (val), SalesLocationType (val), buildCollectibleItemDetails (val)
        -- upvalues: buildAssetsInBundle (val)
        -- types: a3: table, a4: string?, a5: boolean?, a6: string?
        local v1
        local assetType = a1.assetType or a1.bundleType
        local v2, v3 = computeBundleParts(a1, a2, a3)
        local v4 = a1.itemType or "Asset"
        local v5 = {id = tostring(a1.id), name = a1.name, itemType = v4}
        v5.itemSubType = if not assetType then nil else tostring(assetType)
        v5.priceInRobux = a1.price
        v5.creator = {
            creatorId = tostring(a1.creatorTargetId or ""),
            creatorName = a1.creatorName,
            creatorHasVerifiedBadge = a1.creatorHasVerifiedBadge,
        }
        local ShopAndAllExperiences = if a1.saleLocationType ~= SalesLocationType.ShopOnly then
            a1.saleLocationType
        else
            SalesLocationType.ShopAndAllExperiences
        v5.saleLocationType = ShopAndAllExperiences
        v5.isOffSale = a1.isOffSale
        v5.isOwned = if not a2 then
            if a5 == nil then a1.owned == true else a5
        else
            if a2.quantityOwned == nil then
                if a5 == nil then a1.owned == true else a5
            else
                0 < a2.quantityOwned
        v5.noPriceStatus = if not a2 then nil else a2.noPriceStatus
        v5.catalogPriceStatus = a1.priceStatus
        v5.collectibleItemId = a1.collectibleItemId
        local itemRestrictions = a1.itemRestrictions

        if not itemRestrictions then
            v1 = nil
        elseif #itemRestrictions ~= 0 then
            local v6 = {}

            for i, j in itemRestrictions do
                v6[j] = true
            end

            v1 = v6
        else
            v1 = nil
        end

        v5.itemRestrictions = v1
        v5.collectibleItemDetails = buildCollectibleItemDetails(a1, a2, a6)
        v5.assetsInBundle = buildAssetsInBundle(a1, a2)
        v5.collectibleProductId = if not a2 then a4 else a2.collectibleProductId
        v5.bundlePartsCount = v2
        v5.bundleAssetIds = v3
        v5.taxonomyName = if not a1.taxonomy then
            nil
        else
            if not (#a1.taxonomy > 0) then nil else a1.taxonomy[1].taxonomyName

        return v5
    end,
    isPurchasableStatus = function(a1) -- Line: 88; upvalues: PriceStatus (val); types: a1: string
        local v1 = true

        if a1 ~= PriceStatus.Free then
            v1 = true

            if a1 ~= PriceStatus.PurchaseFromRoblox then
                v1 = a1 == PriceStatus.PurchaseFromResale
            end
        end

        return v1
    end,
    isItemPurchasable = function(a1) -- Line: 94; upvalues: getPriceStatusInShop (val), PriceStatus (val)
        if a1.isOwned then
            return false
        end

        local v1 = getPriceStatusInShop(a1)
        local v2 = true

        if v1 ~= PriceStatus.Free then
            v2 = true

            if v1 ~= PriceStatus.PurchaseFromRoblox then
                v2 = v1 == PriceStatus.PurchaseFromResale
            end
        end

        if v2 then
            v2 = a1.collectibleProductId ~= nil
        end

        return v2
    end,
    getEffectivePrice = function(a1) -- Line: 101; upvalues: getPriceStatusInShop (val), PriceStatus (val)
        if (getPriceStatusInShop(a1)) ~= PriceStatus.PurchaseFromResale then
            return a1.priceInRobux or 0
        end

        if a1.collectibleItemDetails then
            return a1.collectibleItemDetails.lowestResalePrice or 0
        end

        return 0
    end,
    buildPurchaseRequest = function(a1, a2)
        -- Line: 124
        -- upvalues: getPriceStatusInShop (val), PriceStatus (val), Enums (val)
        -- types: a1: table, a2: boolean
        local id, v1, v2, v3
        local v4 = {
            totalPrice = 0,
            count = 0,
            lineItems = {},
            purchasedWearIds = {},
            purchasedItemIds = {},
            purchasedBundleIds = {},
            purchasedItems = if not a2 then nil else {},
        }
        local v5 = {}
        local v6 = nil
        local v7 = nil

        for i, j in a1, v6, v7 do
            id = j.id

            if id then
                if not j.isOwned then
                    v2 = getPriceStatusInShop(j)
                    v1 = true

                    if v2 ~= PriceStatus.Free then
                        v1 = true

                        if v2 ~= PriceStatus.PurchaseFromRoblox then
                            v1 = v2 == PriceStatus.PurchaseFromResale
                        end
                    end

                    if v1 then
                        v1 = j.collectibleProductId ~= nil
                    end
                else
                    v1 = false
                end

                if v1 then
                    v1 = if (getPriceStatusInShop(j)) ~= PriceStatus.PurchaseFromResale then
                        j.priceInRobux or 0
                    else
                        j.collectibleItemDetails and j.collectibleItemDetails.lowestResalePrice
                            or 0
                    table.insert(
                        v4.lineItems,
                        {
                            collectibleProductId = (getPriceStatusInShop(j)) == PriceStatus.PurchaseFromResale
                                and j.collectibleItemDetails
                                    and j.collectibleItemDetails.collectibleLowestAvailableResaleProductId
                                or j.collectibleProductId,
                            agreedPriceRobux = v1,
                        }
                    )

                    v4.totalPrice = v4.totalPrice + v1
                    v4.count = v4.count + 1

                    table.insert(v4.purchasedItemIds, id)

                    if v4.purchasedItems then
                        table.insert(
                            v4.purchasedItems,
                            {
                                itemId = id,
                                itemType = j.itemType,
                                itemSubType = tonumber(j.itemSubType),
                                priceInRobux = v1,
                            }
                        )
                    end

                    if j.itemType == Enums.ItemTypes.Bundle then
                        table.insert(v4.purchasedBundleIds, id)
                    end

                    v3 = tonumber(id)

                    for k, n in if #j.bundleAssetIds > 0 then
                        j.bundleAssetIds
                    else
                        if not v3 then {} else {v3} do
                        if not v5[n] then
                            v5[n] = true
                            table.insert(v4.purchasedWearIds, n)
                        end
                    end
                end
            end
        end

        return v4
    end,
    sortDisplayItems = function(a1) -- Line: 351; upvalues: getPriceStatusInShop (val), PriceStatus (val); types: a1: table
        table.sort(
            a1,
            function(a1, a2) -- Line: 352; upvalues: getPriceStatusInShop (upval), PriceStatus (upval)
                local function sortKey(a1) -- Line: 353; upvalues: getPriceStatusInShop (upval), PriceStatus (upval)
                    local v1 = getPriceStatusInShop(a1)
                    local v2 = true

                    if v1 ~= PriceStatus.Free then
                        v2 = true

                        if v1 ~= PriceStatus.PurchaseFromRoblox then
                            v2 = v1 == PriceStatus.PurchaseFromResale
                        end
                    end

                    if v2 then
                        return 0
                    end

                    if v1 ~= PriceStatus.Owned and v1 ~= PriceStatus.QuantityLimitReached then
                        return 2
                    end

                    return 1
                end

                local v1 = getPriceStatusInShop(a1)
                local v2 = true

                if v1 ~= PriceStatus.Free then
                    v2 = true

                    if v1 ~= PriceStatus.PurchaseFromRoblox then
                        v2 = v1 == PriceStatus.PurchaseFromResale
                    end
                end

                local v3 = if not v2 then
                    if v1 == PriceStatus.Owned then
                        1
                    else
                        if v1 ~= PriceStatus.QuantityLimitReached then 2 else 1
                else
                    0
                v2 = getPriceStatusInShop(a2)
                local v4 = true

                if v2 ~= PriceStatus.Free then
                    v4 = true

                    if v2 ~= PriceStatus.PurchaseFromRoblox then
                        v4 = v2 == PriceStatus.PurchaseFromResale
                    end
                end

                return v3
                    < (if not v4 then
                        if v2 == PriceStatus.Owned then
                            1
                        else
                            if v2 ~= PriceStatus.QuantityLimitReached then 2 else 1
                    else
                        0)
            end
        )
        return a1
    end,
    getPriceStatus = function(a1) -- Line: 48; upvalues: getPriceStatusInShop (val)
        return getPriceStatusInShop(a1)
    end,
    PriceStatusEnum = PriceStatus,
}