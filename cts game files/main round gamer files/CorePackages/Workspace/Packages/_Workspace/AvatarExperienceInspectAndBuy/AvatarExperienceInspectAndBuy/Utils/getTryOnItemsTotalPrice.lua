-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Utils.getTryOnItemsTotalPrice
-- Decompile time: 10.88 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent

require(Parent.AXCommon)
require(AvatarExperienceInspectAndBuy.Types)

local PriceStatus = require(AvatarExperienceInspectAndBuy.Enums.PriceStatus)
local getPriceStatus = require(AvatarExperienceInspectAndBuy.Utils.getPriceStatus)

require(AvatarExperienceInspectAndBuy.Utils.getPriceLineContent)

local getPriceInRobux = (require(AvatarExperienceInspectAndBuy.Utils.itemDetailsUtils)).getPriceInRobux
local getPriceStatusInShop = require(AvatarExperienceInspectAndBuy.Utils.getPriceStatusInShop)
local isPurchasableItem = (require(AvatarExperienceInspectAndBuy.Utils.bulkPurchaseUtils)).isPurchasableItem
local FFlagAXIaBEnableShopContext = require(Parent.AvatarExperienceFlags).FFlagAXIaBEnableShopContext
local FIntBlackbirdUpsellMinPriceForDiscountInclusive = require(Parent.SharedFlags).FIntBlackbirdUpsellMinPriceForDiscountInclusive
local FIntBlackbirdUpsellMaxPriceForDiscountInclusive = require(Parent.SharedFlags).FIntBlackbirdUpsellMaxPriceForDiscountInclusive
local u50 = {isShopContext = true}

local function getDiscount(a1, a2) -- Line: 52; upvalues: PriceStatus (val)
    if a2 ~= PriceStatus.PurchaseFromRoblox then
        return nil
    end

    local discountInformation = a1.discountInformation

    if discountInformation
        and discountInformation.totalDiscountAmount
        and 0 < discountInformation.totalDiscountAmount then
        return discountInformation
    end

    return nil
end

local function isDiscountEligible(a1)
    -- Line: 68
    -- upvalues: FIntBlackbirdUpsellMaxPriceForDiscountInclusive (val)
    -- upvalues: FIntBlackbirdUpsellMinPriceForDiscountInclusive (val)
    if a1 == nil then
        return false
    end

    local v1 = false

    if FIntBlackbirdUpsellMinPriceForDiscountInclusive < a1.originalPrice then
        v1 = true

        if FIntBlackbirdUpsellMaxPriceForDiscountInclusive ~= 0 then
            v1 = a1.originalPrice < FIntBlackbirdUpsellMaxPriceForDiscountInclusive
        end
    end

    return v1
end

local function classifyPriceStatus(a1, a2)
    -- Line: 77
    -- upvalues: FFlagAXIaBEnableShopContext (val), getPriceStatusInShop (val), getPriceStatus (val)
    if FFlagAXIaBEnableShopContext and a2.isShopContext then
        return getPriceStatusInShop(a1)
    end

    return getPriceStatus(a1, true)
end

return function(a1, a2)
    -- Line: 85
    -- upvalues: u50 (val), FFlagAXIaBEnableShopContext (val), getPriceStatusInShop (val), getPriceStatus (val)
    -- upvalues: isPurchasableItem (val), PriceStatus (val), getPriceInRobux (val)
    -- upvalues: FIntBlackbirdUpsellMaxPriceForDiscountInclusive (val)
    -- upvalues: FIntBlackbirdUpsellMinPriceForDiscountInclusive (val)
    -- types: a1: table
    local discountInformation, itemData, itemData_2, v1, v2, v3, v4
    local v5 = a2 or u50
    local v6 = 0
    local v7 = 0
    local v8 = 0
    local v9 = false
    local v10 = false
    local v11 = nil
    local v12 = nil

    for i, j in a1, v11, v12 do
        if j.isEquipped then
            itemData = j.itemData
            v1 = if not FFlagAXIaBEnableShopContext then
                getPriceStatus(itemData, true)
            else
                if not v5.isShopContext then
                    getPriceStatus(itemData, true)
                else
                    getPriceStatusInShop(itemData)

            if isPurchasableItem(v1) then
                if v1 ~= PriceStatus.Free then
                    v3 = getPriceInRobux(j.itemData, v1)

                    if v3 ~= nil then
                        v2 = v3
                        itemData_2 = j.itemData

                        if v1 == PriceStatus.PurchaseFromRoblox then
                            discountInformation = itemData_2.discountInformation
                            v3 = if not discountInformation then
                                nil
                            else
                                if not discountInformation.totalDiscountAmount then
                                    nil
                                else
                                    if not (0 < discountInformation.totalDiscountAmount) then
                                        nil
                                    else
                                        discountInformation
                        else
                            v3 = nil
                        end

                        v6 = v6 + v2
                        v7 = v7 + (if not v3 then v2 else v3.originalPrice)

                        if v3 ~= nil then
                            v4 = false

                            if FIntBlackbirdUpsellMinPriceForDiscountInclusive < v3.originalPrice then
                                v4 = true

                                if FIntBlackbirdUpsellMaxPriceForDiscountInclusive ~= 0 then
                                    v4 = v3.originalPrice < FIntBlackbirdUpsellMaxPriceForDiscountInclusive
                                end
                            end
                        else
                            v4 = false
                        end

                        if not v4 then
                            v10 = true
                        else
                            v9 = true
                        end

                        v8 = v8 + 1
                    end
                else
                    v2 = getPriceInRobux(j.itemData, v1) or 0
                    itemData_2 = j.itemData

                    if v1 == PriceStatus.PurchaseFromRoblox then
                        discountInformation = itemData_2.discountInformation
                        v3 = if not discountInformation then
                            nil
                        else
                            if not discountInformation.totalDiscountAmount then
                                nil
                            else
                                if not (0 < discountInformation.totalDiscountAmount) then
                                    nil
                                else
                                    discountInformation
                    else
                        v3 = nil
                    end

                    v6 = v6 + v2
                    v7 = v7 + (if not v3 then v2 else v3.originalPrice)

                    if v3 ~= nil then
                        v4 = false

                        if FIntBlackbirdUpsellMinPriceForDiscountInclusive < v3.originalPrice then
                            v4 = true

                            if FIntBlackbirdUpsellMaxPriceForDiscountInclusive ~= 0 then
                                v4 = v3.originalPrice < FIntBlackbirdUpsellMaxPriceForDiscountInclusive
                            end
                        end
                    else
                        v4 = false
                    end

                    if not v4 then
                        v10 = true
                    else
                        v9 = true
                    end

                    v8 = v8 + 1
                end
            end
        end
    end

    return {
        totalPrice = v6,
        originalPrice = v7,
        itemCount = v8,
        hasNonDiscountedItems = v9 and v10,
    }
end