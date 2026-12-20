-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Utils.getPriceStatusInShop
-- Decompile time: 37.41 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local AXCommon = require(Parent.AXCommon)
local PriceStatus = require(AvatarExperienceInspectAndBuy.Enums.PriceStatus)
local ItemRestrictions = AXCommon.Enums.ItemRestrictions
local SalesLocationType = AXCommon.Enums.SalesLocationType
local NoPriceStatus = AXCommon.Enums.NoPriceStatus

require(AvatarExperienceInspectAndBuy.Types)

local function getAvailableInExperienceOnly(a1) -- Line: 32; upvalues: SalesLocationType (val)
    return a1.saleLocationType == SalesLocationType.ExperiencesDevApiOnly
end

local function getHasLimitedAmount(a1) -- Line: 36; upvalues: ItemRestrictions (val)
    local itemRestrictions = a1.itemRestrictions
    local v1 = itemRestrictions and itemRestrictions[ItemRestrictions.Limited]
    local v2 = itemRestrictions and itemRestrictions[ItemRestrictions.LimitedUnique]
    local v3 = itemRestrictions and itemRestrictions[ItemRestrictions.Collectible]

    return v1 or v2 or v3
end

local function getUserHasReachedQuantityLimit(a1) -- Line: 44; upvalues: ItemRestrictions (val)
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

local function getIsOwned(a1) -- Line: 65; upvalues: ItemRestrictions (val)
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

local function getIsSoldOut(a1) -- Line: 75; upvalues: ItemRestrictions (val)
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

local function getIsPurchaseFromResale(a1) -- Line: 81; upvalues: ItemRestrictions (val)
    if a1.collectibleItemDetails and a1.collectibleItemDetails.hasResellers then
        local collectibleItemDetails = if not a1.priceInRobux then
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
        local itemRestrictions = a1.itemRestrictions
        local v1 = itemRestrictions and itemRestrictions[ItemRestrictions.Limited]
        local v2 = itemRestrictions and itemRestrictions[ItemRestrictions.LimitedUnique]
        local v3 = itemRestrictions and itemRestrictions[ItemRestrictions.Collectible]
        local v4 = v1 or v2 or v3
        local v5 = not (v4
            and a1.collectibleItemDetails
                and a1.collectibleItemDetails.unitsAvailableForConsumption
                    and 0 < a1.collectibleItemDetails.unitsAvailableForConsumption
            or not v4)
            or a1.isOffSale == true

        return collectibleItemDetails or v5
    end

    return false
end

local function getIsExperienceOnly(a1) -- Line: 96; upvalues: SalesLocationType (val), ItemRestrictions (val)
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
end

local function getIsFree(a1) -- Line: 107; upvalues: SalesLocationType (val), NoPriceStatus (val)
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

local function getIsPurchasableFromRoblox(a1) -- Line: 117; upvalues: NoPriceStatus (val), SalesLocationType (val)
    if not a1.isOffSale and a1.noPriceStatus ~= NoPriceStatus.OffSale then
        return not (a1.saleLocationType == SalesLocationType.ExperiencesDevApiOnly)
    end

    return false
end

return function(a1)
    -- Line: 124
    -- upvalues: PriceStatus (val), ItemRestrictions (val), getIsPurchaseFromResale (val), SalesLocationType (val)
    -- upvalues: NoPriceStatus (val)
    local v1

    if not a1 then
        return PriceStatus.Unavailable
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

    if getIsPurchaseFromResale(a1) then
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
    else
        v11 = false
    end

    if v11 then
        return PriceStatus.InExperienceOnly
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

    return PriceStatus.Unavailable
end