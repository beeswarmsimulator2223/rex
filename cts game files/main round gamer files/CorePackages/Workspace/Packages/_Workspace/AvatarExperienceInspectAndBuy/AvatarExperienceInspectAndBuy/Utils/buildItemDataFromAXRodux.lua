-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Utils.buildItemDataFromAXRodux
-- Decompile time: 7.16 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent

require(AvatarExperienceInspectAndBuy.Types)
require(Parent.AXCommon)
require(Parent.AvatarExperienceRodux)

local AvatarExperienceModel = require(Parent.AvatarExperienceModel)
local tutils = require(Parent.tutils)
local ItemTypeEnum = AvatarExperienceModel.Enums.ItemTypeEnum

local function buildCollectibleItemDetails(a1, a2) -- Line: 19; upvalues: tutils (val)
    local Collectibles = a1.Collectibles
    local collectibleItemId = a2.collectibleItemId
    local v1 = if not Collectibles then
        nil
    else
        if not collectibleItemId then
            nil
        else
            if not Collectibles.CollectiblesItemInfo then
                nil
            else
                Collectibles.CollectiblesItemInfo[collectibleItemId]
    local v2 = if not Collectibles then
        nil
    else
        if not collectibleItemId then
            nil
        else
            if not Collectibles.CollectiblesResellableInstances then
                nil
            else
                Collectibles.CollectiblesResellableInstances[collectibleItemId]
    local v3 = if not v2 then 0 else tutils.fieldCount(v2)
    local lowestAvailableResaleProductId = if not v1 then nil else v1.lowestAvailableResaleProductId
    local v4 = {
        quantityLimitPerUser = if not v1 then nil else v1.quantityLimitPerUser,
        resellableCount = v3,
    }
    v4.collectibleProductId = if not v1 then nil else v1.collectibleProductId
    v4.collectibleLowestAvailableResaleProductId = lowestAvailableResaleProductId
    v4.collectibleLowestAvailableResaleItemInstanceId = if not v1 then
        nil
    else
        v1.lowestAvailableResaleItemInstanceId
    v4.unitsAvailableForConsumption = (if not v1 then nil else v1.unitsAvailableForConsumption)
        or a2.numberRobloxHasAvailable
    local hasResellers = a2.hasResellers

    if not hasResellers then
        hasResellers = if not v1 then nil else v1.hasResellers

        if not hasResellers then
            if lowestAvailableResaleProductId == nil then
                hasResellers = false
            else
                hasResellers = true

                if lowestAvailableResaleProductId == "" then
                    hasResellers = false
                end
            end
        end
    end

    v4.hasResellers = hasResellers
    v4.lowestResalePrice = a2.lowestResalePrice
    v4.totalQuantity = a2.totalQuantity
    local experiences = a2.experiences or (if not v1 then nil else v1.experiences)
    v4.experiences = experiences

    return v4
end

local function buildAssetsInBundle(a1) -- Line: 69; types: a1: table?
    if not a1 then
        return nil
    end

    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        table.insert(
            v1,
            {
                id = tostring(j.id),
                assetType = if j.assetType == nil then nil else tostring(j.assetType),
            }
        )
    end

    return v1
end

return function(a1, a2, a3)
    -- Line: 93
    -- upvalues: ItemTypeEnum (val), buildCollectibleItemDetails (val), buildAssetsInBundle (val)
    -- types: a2: string
    if not a1 then
        return nil
    end

    local v1 = nil

    if a3 == ItemTypeEnum.Asset then
        v1 = if not a1.AssetInfos then nil else a1.AssetInfos[a2]
    elseif a3 == ItemTypeEnum.Bundle then
        v1 = if not a1.BundleInfos then nil else a1.BundleInfos[a2]
    end

    if not v1 then
        return nil
    end

    local v2 = v1
    local creator = v2.creator
    local v3 = {id = a2, name = v2.name, description = v2.description, itemType = a3}
    local bundleType = if a3 ~= ItemTypeEnum.Bundle then v2.assetType else v2.bundleType
    v3.itemSubType = bundleType
    v3.creator = {
        creatorId = (if not creator then nil else creator.id) or "",
        creatorName = (if not creator then nil else creator.name) or v2.creatorName or "",
        creatorHasVerifiedBadge = (if not creator then nil else creator.hasVerifiedBadge) or false,
    }
    v3.creatingUniverseId = v2.creatingUniverseId
    v3.saleLocationType = v2.saleLocationType
    local itemRestrictions = v2.itemRestrictions or {}
    v3.itemRestrictions = itemRestrictions
    v3.priceInRobux = v2.priceInRobux
    v3.discountInformation = v2.discountInformation
    v3.catalogPriceStatus = v2.priceStatus
    v3.isOwned = v2.isOwned
    v3.isOffSale = v2.isOffSale
    v3.collectibleItemId = v2.collectibleItemId
    v3.collectibleItemDetails = buildCollectibleItemDetails(a1, v2)
    v3.assetsInBundle = if a3 ~= ItemTypeEnum.Bundle then nil else buildAssetsInBundle(v2.items)
    v3.favoritesDetails = {numFavorites = v2.favoriteCount}
    v3.timedOptions = v2.timedOptions
    v3.expirationTime = v2.expirationTime

    return v3
end