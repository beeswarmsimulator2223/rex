-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Utils.bulkPurchaseUtils
-- Decompile time: 8.06 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local ItemTypeEnum = require(Parent.AvatarExperienceModel).Enums.ItemTypeEnum

require(AvatarExperienceInspectAndBuy.Types)

local convertAssetInfoToItemData = require(AvatarExperienceInspectAndBuy.Utils.convertAssetInfoToItemData)
local convertBundleInfoToItemData = require(AvatarExperienceInspectAndBuy.Utils.convertBundleInfoToItemData)
local getPriceStatus = require(AvatarExperienceInspectAndBuy.Utils.getPriceStatus)
local PriceStatus = require(AvatarExperienceInspectAndBuy.Enums.PriceStatus)
local getPriceInRobux = (require(AvatarExperienceInspectAndBuy.Utils.itemDetailsUtils)).getPriceInRobux

require(AvatarExperienceInspectAndBuy.Stores.createItemSelectionStore)

local function createBulkPurchaseRequestItem(a1) -- Line: 62; upvalues: ItemTypeEnum (val)
    local v1 = a1.id and tonumber(a1.id) or 0
    local v2 = {id = v1}
    local Value = if a1.itemType ~= ItemTypeEnum.Asset then
        Enum.AvatarItemType.Bundle.Value
    else
        Enum.AvatarItemType.Asset.Value
    v2.itemType = Value

    return v2
end

return {
    convertAvatarItemToItemData = function(a1, a2)
        -- Line: 31
        -- upvalues: ItemTypeEnum (val), convertAssetInfoToItemData (val), convertBundleInfoToItemData (val)
        local v1

        if a1.itemType == ItemTypeEnum.Asset then
            v1 = a2.assets[a1.id]

            if not v1 then
                return nil
            end

            return convertAssetInfoToItemData(v1)
        end

        if a1.itemType ~= ItemTypeEnum.Bundle then
            return nil
        end

        v1 = a2.bundles[a1.id]

        if not v1 then
            return nil
        end

        return convertBundleInfoToItemData(v1)
    end,
    isPurchasableItem = function(a1) -- Line: 52; upvalues: PriceStatus (val)
        local v1 = true

        if a1 ~= PriceStatus.Free then
            v1 = true

            if a1 ~= PriceStatus.PurchaseFromRoblox then
                v1 = a1 == PriceStatus.PurchaseFromResale
            end
        end

        return v1
    end,
    createBulkPurchaseRequestItem = createBulkPurchaseRequestItem,
    getBulkPurchaseEligibleItems = function(a1, a2, a3)
        -- Line: 76
        -- upvalues: ItemTypeEnum (val), convertAssetInfoToItemData (val), convertBundleInfoToItemData (val)
        -- upvalues: getPriceStatus (val), PriceStatus (val), getPriceInRobux (val), createBulkPurchaseRequestItem (val)
        -- types: a1: table?
        local price, v1, v2, v3, v4, v5, v6

        if not a1 then
            return {totalPrice = 0, requestedItems = {}}
        end

        local v7 = {}
        local v8 = 0
        local v9 = nil
        local v10 = nil
        local v11 = a2

        for i, j in a1, v9, v10 do
            if j.itemType == ItemTypeEnum.Asset then
                v2 = v11.assets[j.id]
                v1 = if v2 then convertAssetInfoToItemData(v2) else nil
            elseif j.itemType ~= ItemTypeEnum.Bundle then
                v1 = nil
            else
                v2 = v11.bundles[j.id]
                v1 = if v2 then convertBundleInfoToItemData(v2) else nil
            end

            v2 = getPriceStatus(v1, true)

            if v1 then
                v3 = true

                if v2 ~= PriceStatus.Free then
                    v3 = true

                    if v2 ~= PriceStatus.PurchaseFromRoblox then
                        v3 = v2 == PriceStatus.PurchaseFromResale
                    end
                end

                if v3 then
                    price = nil

                    if v1.id then
                        v5 = v6[v1.id]

                        if not v5 or not v5.timedOptions then
                            price = getPriceInRobux(v1, v2)
                            table.insert(v7, (createBulkPurchaseRequestItem(v1)))
                        else
                            for k, n in v5.timedOptions do
                                if n.selected then
                                    price = getPriceInRobux(v1, v2)
                                    v4 = createBulkPurchaseRequestItem(v1)

                                    if 0 < n.days then
                                        price = n.price
                                        v4.PurchaseOptions = {
                                            {
                                                Type = Enum.PurchaseOption.TimedOption,
                                                Value = n.days * 86400,
                                            },
                                        }
                                    end

                                    table.insert(v7, v4)

                                    if price ~= nil then
                                        v8 = v8 + price
                                    end

                                    break
                                end
                            end
                        end
                    end

                    if price ~= nil then
                        v8 = v8 + price
                    end
                end
            end
        end

        return {requestedItems = v7, totalPrice = v8}
    end,
}