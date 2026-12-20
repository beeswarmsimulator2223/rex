-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Utils.buildBulkPurchaseAnalyticsPayload
-- Decompile time: 3.92 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent

require(AvatarExperienceInspectAndBuy.Types)

local ItemTypeEnum = require(Parent.AvatarExperienceModel).Enums.ItemTypeEnum
require(AvatarExperienceInspectAndBuy.Stores.createItemSelectionStore)

local convertAssetInfoToItemData = require(AvatarExperienceInspectAndBuy.Utils.convertAssetInfoToItemData)
local convertBundleInfoToItemData = require(AvatarExperienceInspectAndBuy.Utils.convertBundleInfoToItemData)
local getPriceStatus = require(AvatarExperienceInspectAndBuy.Utils.getPriceStatus)

require(AvatarExperienceInspectAndBuy.Enums.PriceStatus)

local getPriceInRobux = (require(AvatarExperienceInspectAndBuy.Utils.itemDetailsUtils)).getPriceInRobux

return function(a1)
    -- Line: 47
    -- upvalues: ItemTypeEnum (val), convertAssetInfoToItemData (val), getPriceStatus (val), getPriceInRobux (val)
    -- upvalues: convertBundleInfoToItemData (val)
    -- types: a1: table
    local price, v1
    local itemId = a1.itemId
    local collectibleResellableInstances = a1.collectibleResellableInstances
    local storedData = a1.storedData
    local days = nil

    if a1.itemType ~= ItemTypeEnum.Asset then
        local bundlesMap = a1.bundlesMap and a1.bundlesMap[itemId]

        if not bundlesMap then
            return nil
        end

        v1 = convertBundleInfoToItemData(bundlesMap, if not bundlesMap.collectibleItemId then nil else if not collectibleResellableInstances then nil else collectibleResellableInstances[bundlesMap.collectibleItemId])
        price = getPriceInRobux(v1, (getPriceStatus(v1, true)))

        return {
            itemSubType = if not v1 then nil else v1.itemSubType,
            timedOptionDays = days,
            price = price,
        }
    end

    local assetsMap = a1.assetsMap and a1.assetsMap[itemId]

    if not assetsMap then
        return nil
    end

    v1 = convertAssetInfoToItemData(assetsMap, if not assetsMap.collectibleItemId then nil else if not collectibleResellableInstances then nil else collectibleResellableInstances[assetsMap.collectibleItemId])
    price = getPriceInRobux(v1, (getPriceStatus(v1, true)))
    local assetTypeId = assetsMap.assetTypeId

    if storedData and storedData.timedOptions then
        for i, j in storedData.timedOptions do
            if j.selected then
                days = j.days
                price = j.price

                return {itemSubType = assetTypeId, timedOptionDays = days, price = price}
            end
        end
    end

    return {itemSubType = assetTypeId, timedOptionDays = days, price = price}
end