-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Utils.getPriceStatus
-- Decompile time: 37.92 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local AXCommon = require(Parent.AXCommon)
local PriceStatus = require(AvatarExperienceInspectAndBuy.Enums.PriceStatus)
local ItemRestrictions = AXCommon.Enums.ItemRestrictions
local SalesLocationType = AXCommon.Enums.SalesLocationType
local NoPriceStatus = AXCommon.Enums.NoPriceStatus
local FFlagAXPurchaseFromQuantityFirst = require(Parent.AvatarExperienceFlags).FFlagAXPurchaseFromQuantityFirst

require(AvatarExperienceInspectAndBuy.Types)

local function getAvailableInExperienceOnly(a1) -- Line: 21; upvalues: SalesLocationType (val)
    return a1.saleLocationType == SalesLocationType.ExperiencesDevApiOnly
end

local function getHasLimitedAmount(a1) -- Line: 28; upvalues: ItemRestrictions (val)
    local itemRestrictions = a1.itemRestrictions
    local v1 = itemRestrictions and itemRestrictions[ItemRestrictions.Limited]
    local v2 = itemRestrictions and itemRestrictions[ItemRestrictions.LimitedUnique]
    local v3 = itemRestrictions and itemRestrictions[ItemRestrictions.Collectible]

    return v1 or v2 or v3
end

local function getUserHasReachedQuantityLimit(a1) -- Line: 40; upvalues: ItemRestrictions (val)
    local itemRestrictions = a1.itemRestrictions
    local v1 = itemRestrictions and itemRestrictions[ItemRestrictions.Limited]
    local v2 = itemRestrictions and itemRestrictions[ItemRestrictions.LimitedUnique]
    local v3 = itemRestrictions and itemRestrictions[ItemRestrictions.Collectible]

    if not v1 and not v2 and not v3 and a1.isOwned then
        return true
    end

    if a1.collectibleItemDetails and a1.collectibleItemDetails.quantityLimitPerUser then
        local v4 = false

        if 0 < a1.collectibleItemDetails.quantityLimitPerUser then
            v4 = a1.collectibleItemDetails.quantityLimitPerUser
                <= a1.collectibleItemDetails.resellableCount
        end

        return v4
    end

    return false
end

local function getOriginalStockAvailable(a1) -- Line: 56; upvalues: ItemRestrictions (val)
    local itemRestrictions = a1.itemRestrictions
    local v1 = itemRestrictions and itemRestrictions[ItemRestrictions.Limited]
    local v2 = itemRestrictions and itemRestrictions[ItemRestrictions.LimitedUnique]
    local v3 = itemRestrictions and itemRestrictions[ItemRestrictions.Collectible]
    local v4 = v1 or v2 or v3

    return v4
        and a1.collectibleItemDetails
            and a1.collectibleItemDetails.unitsAvailableForConsumption
                and 0 < a1.collectibleItemDetails.unitsAvailableForConsumption
        or not v4
end

local function gethasReachedQuantityLimitOfLimitedItem(a1) -- Line: 72; upvalues: ItemRestrictions (val)
    local itemRestrictions = a1.itemRestrictions
    local v1 = itemRestrictions and itemRestrictions[ItemRestrictions.Limited]
    local v2 = itemRestrictions and itemRestrictions[ItemRestrictions.LimitedUnique]
    local v3 = itemRestrictions and itemRestrictions[ItemRestrictions.Collectible]

    if not v1 and not v2 and not v3 or not a1.collectibleItemDetails then
        return false
    end

    local v4 = a1.isOwned == true
    v1 = false

    if a1.collectibleItemDetails.quantityLimitPerUser
        and a1.collectibleItemDetails.resellableCount then
        v2 = false

        if 0 < a1.collectibleItemDetails.quantityLimitPerUser then
            v2 = a1.collectibleItemDetails.quantityLimitPerUser
                <= a1.collectibleItemDetails.resellableCount
        end

        v1 = v2
    end

    v2 = a1.collectibleItemDetails.hasResellers or false
    local itemRestrictions_2 = a1.itemRestrictions
    local v5 = itemRestrictions_2 and itemRestrictions_2[ItemRestrictions.Limited]
    local v6 = itemRestrictions_2 and itemRestrictions_2[ItemRestrictions.LimitedUnique]
    local v7 = itemRestrictions_2 and itemRestrictions_2[ItemRestrictions.Collectible]
    local v8 = v5 or v6 or v7
    v3 = not (v8
        and a1.collectibleItemDetails
            and a1.collectibleItemDetails.unitsAvailableForConsumption
                and 0 < a1.collectibleItemDetails.unitsAvailableForConsumption
        or not v8)
        or v1 or a1.isOffSale == true

    return v4 and v3 and not v2
end

local function getIsFree(a1) -- Line: 103; upvalues: SalesLocationType (val), NoPriceStatus (val)
    if a1.isOffSale then
        return false
    end

    local v1 = not (a1.saleLocationType == SalesLocationType.ExperiencesDevApiOnly)
    local v2 = true

    if a1.noPriceStatus ~= NoPriceStatus.Free then
        if not v1 then
            v2 = a1.catalogPriceStatus == "Free"
        else
            v2 = true

            if a1.priceInRobux ~= 0 then
                v2 = a1.catalogPriceStatus == "Free"
            end
        end
    end

    return v2
end

local function getIsExperienceOnly(a1)
    -- Line: 116
    -- upvalues: SalesLocationType (val), ItemRestrictions (val), FFlagAXPurchaseFromQuantityFirst (val)
    -- upvalues: NoPriceStatus (val)
    if a1.isOffSale then
        return false
    end

    local v1 = true

    if a1.saleLocationType ~= SalesLocationType.ExperiencesDevApiOnly then
        v1 = true

        if a1.saleLocationType ~= SalesLocationType.MyExperiencesOnly then
            v1 = a1.saleLocationType == SalesLocationType.ExperiencesById
        end
    end

    local itemRestrictions = a1.itemRestrictions
    local v2 = itemRestrictions and itemRestrictions[ItemRestrictions.Limited]
    local v3 = itemRestrictions and itemRestrictions[ItemRestrictions.LimitedUnique]
    local v4 = itemRestrictions and itemRestrictions[ItemRestrictions.Collectible]
    local v5 = v2 or v3 or v4
    local v6 = v5
        and a1.collectibleItemDetails
            and a1.collectibleItemDetails.unitsAvailableForConsumption
                and 0 < a1.collectibleItemDetails.unitsAvailableForConsumption
        or not v5

    return v1 and v6
        or not FFlagAXPurchaseFromQuantityFirst and a1.noPriceStatus == NoPriceStatus.InExperience
end

local function getIsPurchaseFromResale(a1, a2)
    -- Line: 144
    -- upvalues: FFlagAXPurchaseFromQuantityFirst (val), ItemRestrictions (val), SalesLocationType (val)
    -- types: a2: boolean?
    if a1.collectibleItemDetails and a1.collectibleItemDetails.hasResellers then
        local itemRestrictions_4, itemRestrictions_5, v1, v2, v3, v4, v5, v6, v7

        if FFlagAXPurchaseFromQuantityFirst and a2 then
            local itemRestrictions = a1.itemRestrictions
            v4 = itemRestrictions and itemRestrictions[ItemRestrictions.Limited]
            v5 = itemRestrictions and itemRestrictions[ItemRestrictions.LimitedUnique]
            v6 = itemRestrictions and itemRestrictions[ItemRestrictions.Collectible]
            v2 = v4 or v5 or v6

            return not (v2
                and a1.collectibleItemDetails
                    and a1.collectibleItemDetails.unitsAvailableForConsumption
                        and 0 < a1.collectibleItemDetails.unitsAvailableForConsumption
                or not v2)
        end

        local v8 = true

        if a1.saleLocationType ~= SalesLocationType.ExperiencesDevApiOnly then
            v8 = true

            if a1.saleLocationType ~= SalesLocationType.MyExperiencesOnly then
                v8 = a1.saleLocationType == SalesLocationType.ExperiencesById
            end
        end

        if a2 and v8 then
            local itemRestrictions_2 = a1.itemRestrictions
            v5 = itemRestrictions_2 and itemRestrictions_2[ItemRestrictions.Limited]
            v6 = itemRestrictions_2 and itemRestrictions_2[ItemRestrictions.LimitedUnique]
            v7 = itemRestrictions_2 and itemRestrictions_2[ItemRestrictions.Collectible]
            v3 = v5 or v6 or v7

            return not (v3
                and a1.collectibleItemDetails
                    and a1.collectibleItemDetails.unitsAvailableForConsumption
                        and 0 < a1.collectibleItemDetails.unitsAvailableForConsumption
                or not v3)
        end

        if a1.collectibleItemDetails
            and a1.collectibleItemDetails.lowestResalePrice ~= nil
            and a1.saleLocationType == SalesLocationType.ShopOnly then
            return true
        end

        local collectibleItemDetails_3 = if not a1.priceInRobux then
            a1.collectibleItemDetails and a1.collectibleItemDetails.lowestResalePrice ~= nil
        else
            if not a1.collectibleItemDetails then
                a1.collectibleItemDetails and a1.collectibleItemDetails.lowestResalePrice ~= nil
            else
                if not a1.collectibleItemDetails.lowestResalePrice then
                    a1.collectibleItemDetails
                        and a1.collectibleItemDetails.lowestResalePrice ~= nil
                else
                    if a1.catalogPriceStatus == "Free" then
                        a1.collectibleItemDetails
                            and a1.collectibleItemDetails.lowestResalePrice ~= nil
                    else
                        a1.collectibleItemDetails.lowestResalePrice < a1.priceInRobux
        local itemRestrictions_3 = a1.itemRestrictions
        v6 = itemRestrictions_3 and itemRestrictions_3[ItemRestrictions.Limited]
        v7 = itemRestrictions_3 and itemRestrictions_3[ItemRestrictions.LimitedUnique]
        local v9 = itemRestrictions_3 and itemRestrictions_3[ItemRestrictions.Collectible]
        v4 = v6 or v7 or v9
        v3 = v4
            and a1.collectibleItemDetails
                and a1.collectibleItemDetails.unitsAvailableForConsumption
                    and 0 < a1.collectibleItemDetails.unitsAvailableForConsumption
            or not v4
        v2 = not v3 or a1.isOffSale == true

        if not a2 then
            return collectibleItemDetails_3 or v2
        end

        if collectibleItemDetails_3 then
            itemRestrictions_4 = a1.itemRestrictions
            v7 = itemRestrictions_4 and itemRestrictions_4[ItemRestrictions.Limited]
            v9 = itemRestrictions_4 and itemRestrictions_4[ItemRestrictions.LimitedUnique]
            v1 = itemRestrictions_4 and itemRestrictions_4[ItemRestrictions.Collectible]
            v5 = v7 or v9 or v1

            if (not v5
                    or not a1.collectibleItemDetails
                        or not a1.collectibleItemDetails.unitsAvailableForConsumption
                            or not (0 < a1.collectibleItemDetails.unitsAvailableForConsumption))
                and v5 then
                itemRestrictions_5 = a1.itemRestrictions
                v7 = itemRestrictions_5 and itemRestrictions_5[ItemRestrictions.Limited]
                v9 = itemRestrictions_5 and itemRestrictions_5[ItemRestrictions.LimitedUnique]
                v1 = itemRestrictions_5 and itemRestrictions_5[ItemRestrictions.Collectible]
                v5 = v7 or v9 or v1
                v3 = not (v5
                    and a1.collectibleItemDetails
                        and a1.collectibleItemDetails.unitsAvailableForConsumption
                            and 0 < a1.collectibleItemDetails.unitsAvailableForConsumption
                    or not v5)
            else
                v3 = true

                if a1.isOffSale ~= true then
                    itemRestrictions_5 = a1.itemRestrictions
                    v7 = itemRestrictions_5 and itemRestrictions_5[ItemRestrictions.Limited]
                    v9 = itemRestrictions_5 and itemRestrictions_5[ItemRestrictions.LimitedUnique]
                    v1 = itemRestrictions_5 and itemRestrictions_5[ItemRestrictions.Collectible]
                    v5 = v7 or v9 or v1
                    v3 = not (v5
                        and a1.collectibleItemDetails
                            and a1.collectibleItemDetails.unitsAvailableForConsumption
                                and 0 < a1.collectibleItemDetails.unitsAvailableForConsumption
                        or not v5)
                end
            end
        else
            v3 = v2

            if v3 then
                itemRestrictions_4 = a1.itemRestrictions
                v7 = itemRestrictions_4 and itemRestrictions_4[ItemRestrictions.Limited]
                v9 = itemRestrictions_4 and itemRestrictions_4[ItemRestrictions.LimitedUnique]
                v1 = itemRestrictions_4 and itemRestrictions_4[ItemRestrictions.Collectible]
                v5 = v7 or v9 or v1

                if (not v5
                        or not a1.collectibleItemDetails
                            or not a1.collectibleItemDetails.unitsAvailableForConsumption
                                or not (0 < a1.collectibleItemDetails.unitsAvailableForConsumption))
                    and v5 then
                    itemRestrictions_5 = a1.itemRestrictions
                    v7 = itemRestrictions_5 and itemRestrictions_5[ItemRestrictions.Limited]
                    v9 = itemRestrictions_5 and itemRestrictions_5[ItemRestrictions.LimitedUnique]
                    v1 = itemRestrictions_5 and itemRestrictions_5[ItemRestrictions.Collectible]
                    v5 = v7 or v9 or v1
                    v3 = not (v5
                        and a1.collectibleItemDetails
                            and a1.collectibleItemDetails.unitsAvailableForConsumption
                                and 0 < a1.collectibleItemDetails.unitsAvailableForConsumption
                        or not v5)
                else
                    v3 = true

                    if a1.isOffSale ~= true then
                        itemRestrictions_5 = a1.itemRestrictions
                        v7 = itemRestrictions_5 and itemRestrictions_5[ItemRestrictions.Limited]
                        v9 = itemRestrictions_5 and itemRestrictions_5[ItemRestrictions.LimitedUnique]
                        v1 = itemRestrictions_5 and itemRestrictions_5[ItemRestrictions.Collectible]
                        v5 = v7 or v9 or v1
                        v3 = not (v5
                            and a1.collectibleItemDetails
                                and a1.collectibleItemDetails.unitsAvailableForConsumption
                                    and 0 < a1.collectibleItemDetails.unitsAvailableForConsumption
                            or not v5)
                    end
                end
            end
        end

        return v3
    end

    return false
end

local function getIsSoldOut(a1) -- Line: 204; upvalues: ItemRestrictions (val)
    local itemRestrictions = a1.itemRestrictions
    local v1 = itemRestrictions and itemRestrictions[ItemRestrictions.Limited]
    local v2 = itemRestrictions and itemRestrictions[ItemRestrictions.LimitedUnique]
    local v3 = itemRestrictions and itemRestrictions[ItemRestrictions.Collectible]
    local v4 = v1 or v2 or v3
    local v5 = v4
        and a1.collectibleItemDetails
            and a1.collectibleItemDetails.unitsAvailableForConsumption
                and 0 < a1.collectibleItemDetails.unitsAvailableForConsumption
        or not v4
    local collectibleItemDetails_2 = a1.collectibleItemDetails
        and a1.collectibleItemDetails.hasResellers

    return not v5 and not collectibleItemDetails_2
end

local function getIsOwned(a1) -- Line: 214; upvalues: ItemRestrictions (val)
    local v1
    local isOwned = a1.isOwned
    local itemRestrictions = a1.itemRestrictions
    local v2 = itemRestrictions and itemRestrictions[ItemRestrictions.Limited]
    local v3 = itemRestrictions and itemRestrictions[ItemRestrictions.LimitedUnique]
    local v4 = itemRestrictions and itemRestrictions[ItemRestrictions.Collectible]

    if v2 or v3 or v4 then
        if not a1.collectibleItemDetails then
            v1 = false
        elseif a1.collectibleItemDetails.quantityLimitPerUser then
            v1 = false

            if 0 < a1.collectibleItemDetails.quantityLimitPerUser then
                v1 = a1.collectibleItemDetails.quantityLimitPerUser
                    <= a1.collectibleItemDetails.resellableCount
            end
        else
            v1 = false
        end
    elseif a1.isOwned then
        v1 = true
    elseif not a1.collectibleItemDetails then
        v1 = false
    elseif a1.collectibleItemDetails.quantityLimitPerUser then
        v1 = false

        if 0 < a1.collectibleItemDetails.quantityLimitPerUser then
            v1 = a1.collectibleItemDetails.quantityLimitPerUser
                <= a1.collectibleItemDetails.resellableCount
        end
    else
        v1 = false
    end

    local collectibleItemDetails_2 = a1.collectibleItemDetails
        and a1.collectibleItemDetails.hasResellers
    local itemRestrictions_2 = a1.itemRestrictions
    local v5 = itemRestrictions_2 and itemRestrictions_2[ItemRestrictions.Limited]
    local v6 = itemRestrictions_2 and itemRestrictions_2[ItemRestrictions.LimitedUnique]
    local v7 = itemRestrictions_2 and itemRestrictions_2[ItemRestrictions.Collectible]
    v3 = v5 or v6 or v7
    local isOffSale = not (v3
        and a1.collectibleItemDetails
            and a1.collectibleItemDetails.unitsAvailableForConsumption
                and 0 < a1.collectibleItemDetails.unitsAvailableForConsumption
        or not v3)
        or v1 or a1.isOffSale

    return isOwned and isOffSale and not collectibleItemDetails_2
end

local function getIsPurchasableFromRoblox(a1) -- Line: 228; upvalues: NoPriceStatus (val), SalesLocationType (val)
    if not a1.isOffSale and a1.noPriceStatus ~= NoPriceStatus.OffSale then
        return not (a1.saleLocationType == SalesLocationType.ExperiencesDevApiOnly)
    end

    return false
end

local function getIsOffSale(a1) -- Line: 238; upvalues: NoPriceStatus (val)
    return a1.isOffSale or a1.noPriceStatus == NoPriceStatus.OffSale
end

local function getIsShopOnly(a1) -- Line: 246; upvalues: SalesLocationType (val)
    return a1.saleLocationType == SalesLocationType.ShopOnly
end

return function(a1, a2)
    -- Line: 254
    -- upvalues: PriceStatus (val), gethasReachedQuantityLimitOfLimitedItem (val), ItemRestrictions (val)
    -- upvalues: getIsPurchaseFromResale (val), SalesLocationType (val), FFlagAXPurchaseFromQuantityFirst (val)
    -- upvalues: NoPriceStatus (val)
    -- types: a2: boolean?
    local v1

    if not a1 then
        return PriceStatus.Unavailable
    end

    if gethasReachedQuantityLimitOfLimitedItem(a1) then
        return PriceStatus.QuantityLimitReached
    end

    local isOwned = a1.isOwned
    local itemRestrictions = a1.itemRestrictions
    local v2 = itemRestrictions and itemRestrictions[ItemRestrictions.Limited]
    local v3 = itemRestrictions and itemRestrictions[ItemRestrictions.LimitedUnique]
    local v4 = itemRestrictions and itemRestrictions[ItemRestrictions.Collectible]
    local v5 = v2 or v3 or v4

    if v5 then
        if not a1.collectibleItemDetails then
            v1 = false
        elseif a1.collectibleItemDetails.quantityLimitPerUser then
            v1 = false

            if 0 < a1.collectibleItemDetails.quantityLimitPerUser then
                v1 = a1.collectibleItemDetails.quantityLimitPerUser
                    <= a1.collectibleItemDetails.resellableCount
            end
        else
            v1 = false
        end
    elseif a1.isOwned then
        v1 = true
    elseif not a1.collectibleItemDetails then
        v1 = false
    elseif a1.collectibleItemDetails.quantityLimitPerUser then
        v1 = false

        if 0 < a1.collectibleItemDetails.quantityLimitPerUser then
            v1 = a1.collectibleItemDetails.quantityLimitPerUser
                <= a1.collectibleItemDetails.resellableCount
        end
    else
        v1 = false
    end

    local collectibleItemDetails_2 = a1.collectibleItemDetails
        and a1.collectibleItemDetails.hasResellers
    local itemRestrictions_2 = a1.itemRestrictions
    local v6 = itemRestrictions_2 and itemRestrictions_2[ItemRestrictions.Limited]
    local v7 = itemRestrictions_2 and itemRestrictions_2[ItemRestrictions.LimitedUnique]
    local v8 = itemRestrictions_2 and itemRestrictions_2[ItemRestrictions.Collectible]
    v3 = v6 or v7 or v8
    local isOffSale = not (v3
        and a1.collectibleItemDetails
            and a1.collectibleItemDetails.unitsAvailableForConsumption
                and 0 < a1.collectibleItemDetails.unitsAvailableForConsumption
        or not v3)
        or v1 or a1.isOffSale

    if isOwned and isOffSale and not collectibleItemDetails_2 then
        return PriceStatus.Owned
    end

    local itemRestrictions_3 = a1.itemRestrictions
    local v9 = itemRestrictions_3 and itemRestrictions_3[ItemRestrictions.Limited]
    v2 = itemRestrictions_3 and itemRestrictions_3[ItemRestrictions.LimitedUnique]
    v3 = itemRestrictions_3 and itemRestrictions_3[ItemRestrictions.Collectible]
    v1 = v9 or v2 or v3
    local v10 = v1
        and a1.collectibleItemDetails
            and a1.collectibleItemDetails.unitsAvailableForConsumption
                and 0 < a1.collectibleItemDetails.unitsAvailableForConsumption
        or not v1
    local collectibleItemDetails_5 = a1.collectibleItemDetails
        and a1.collectibleItemDetails.hasResellers
    local v11 = not v10 and not collectibleItemDetails_5

    if v11 then
        return PriceStatus.SoldOut
    end

    if getIsPurchaseFromResale(a1, a2) then
        return PriceStatus.PurchaseFromResale
    end

    if not a1.isOffSale then
        v10 = true

        if a1.saleLocationType ~= SalesLocationType.ExperiencesDevApiOnly then
            v10 = true

            if a1.saleLocationType ~= SalesLocationType.MyExperiencesOnly then
                v10 = a1.saleLocationType == SalesLocationType.ExperiencesById
            end
        end

        local itemRestrictions_4 = a1.itemRestrictions
        v2 = itemRestrictions_4 and itemRestrictions_4[ItemRestrictions.Limited]
        v3 = itemRestrictions_4 and itemRestrictions_4[ItemRestrictions.LimitedUnique]
        v4 = itemRestrictions_4 and itemRestrictions_4[ItemRestrictions.Collectible]
        v5 = v2 or v3 or v4
        v1 = v5
            and a1.collectibleItemDetails
                and a1.collectibleItemDetails.unitsAvailableForConsumption
                    and 0 < a1.collectibleItemDetails.unitsAvailableForConsumption
            or not v5
        v11 = v10 and v1
            or not FFlagAXPurchaseFromQuantityFirst
                and a1.noPriceStatus == NoPriceStatus.InExperience
    else
        v11 = false
    end

    if v11 then
        return PriceStatus.InExperienceOnly
    end

    if a1.saleLocationType == SalesLocationType.ShopOnly then
        return PriceStatus.Unavailable
    end

    if not a1.isOffSale then
        v10 = not (a1.saleLocationType == SalesLocationType.ExperiencesDevApiOnly)
        v11 = true

        if a1.noPriceStatus ~= NoPriceStatus.Free then
            if not v10 then
                v11 = a1.catalogPriceStatus == "Free"
            else
                v11 = true

                if a1.priceInRobux ~= 0 then
                    v11 = a1.catalogPriceStatus == "Free"
                end
            end
        end
    else
        v11 = false
    end

    if v11 then
        return PriceStatus.Free
    end

    if if a1.isOffSale then
        false
    else
        if a1.noPriceStatus ~= NoPriceStatus.OffSale then
            not (a1.saleLocationType == SalesLocationType.ExperiencesDevApiOnly)
        else
            false then
        return PriceStatus.PurchaseFromRoblox
    end

    local isOffSale_2 = a1.isOffSale or a1.noPriceStatus == NoPriceStatus.OffSale

    if isOffSale_2 then
        return PriceStatus.OffSale
    end

    return PriceStatus.Unavailable
end