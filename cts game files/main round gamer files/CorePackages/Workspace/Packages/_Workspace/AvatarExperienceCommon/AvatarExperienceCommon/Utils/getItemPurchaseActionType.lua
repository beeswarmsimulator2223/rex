-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.getItemPurchaseActionType
-- Decompile time: 21.37 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local ItemPurchaseActionTypeEnum = require(AvatarExperienceCommon.Enums.ItemPurchaseActionTypeEnum)
local SalesLocationType = require(AvatarExperienceCommon.Enums.SalesLocationType)
local ItemRestrictions = require(AvatarExperienceCommon.Enums.ItemRestrictions)
local FFlagAXDurablesForMIS = require(Parent.AvatarExperienceFlags).FFlagAXDurablesForMIS

local function getExperienceCount(a1) -- Line: 30; types: a1: table?
    return #(a1 and a1.experiences or {})
end

local function getAvailableInExperienceOnly(a1) -- Line: 35; upvalues: SalesLocationType (val); types: a1: table
    return a1.saleLocationType == SalesLocationType.ExperiencesDevApiOnly
end

local function getHasLimitedAmount(a1) -- Line: 39; upvalues: ItemRestrictions (val); types: a1: table
    local itemRestrictions = a1.itemRestrictions
    local v1 = itemRestrictions and itemRestrictions[ItemRestrictions.Limited]
    local v2 = itemRestrictions and itemRestrictions[ItemRestrictions.LimitedUnique]
    local v3 = itemRestrictions and itemRestrictions[ItemRestrictions.Collectible]

    return v1 or v2 or v3
end

local function getUserHasReachedQuantityLimit(a1, a2, a3)
    -- Line: 47
    -- upvalues: ItemRestrictions (val)
    -- types: a1: table, a2: table?, a3: number
    local itemRestrictions = a1.itemRestrictions
    local v1 = itemRestrictions and itemRestrictions[ItemRestrictions.Limited]
    local v2 = itemRestrictions and itemRestrictions[ItemRestrictions.LimitedUnique]
    local v3 = itemRestrictions and itemRestrictions[ItemRestrictions.Collectible]

    if not v1 and not v2 and not v3 and a1.isOwned then
        return true
    end

    if a2 and a2.quantityLimitPerUser then
        if not a2 then
            return false
        end

        if 0 < a2.quantityLimitPerUser then
            return a2.quantityLimitPerUser <= a3
        end

        return false
    end

    return false
end

local function getOriginalStockAvailable(a1) -- Line: 65; upvalues: ItemRestrictions (val); types: a1: table
    local itemRestrictions = a1.itemRestrictions
    local v1 = itemRestrictions and itemRestrictions[ItemRestrictions.Limited]
    local v2 = itemRestrictions and itemRestrictions[ItemRestrictions.LimitedUnique]
    local v3 = itemRestrictions and itemRestrictions[ItemRestrictions.Collectible]
    local v4 = v1 or v2 or v3

    return v4 and a1.numberRobloxHasAvailable and 0 < a1.numberRobloxHasAvailable or not v4
end

local function getButtonTypeIsPurchaseFromResale(a1, a2)
    -- Line: 73
    -- upvalues: SalesLocationType (val), ItemRestrictions (val)
    -- types: a1: table, a2: boolean
    if a2 and a1.hasResellers then
        local v1 = if not a1.priceInRobux then
            a1.lowestResalePrice ~= nil
        else
            if not a1.lowestResalePrice then
                a1.lowestResalePrice ~= nil
            else
                a1.lowestResalePrice < a1.priceInRobux
        local v2 = a1.saleLocationType == SalesLocationType.ExperiencesDevApiOnly
        local itemRestrictions = a1.itemRestrictions
        local v3 = itemRestrictions and itemRestrictions[ItemRestrictions.Limited]
        local v4 = itemRestrictions and itemRestrictions[ItemRestrictions.LimitedUnique]
        local v5 = itemRestrictions and itemRestrictions[ItemRestrictions.Collectible]
        local v6 = v3 or v4 or v5
        local v7 = not (v6 and a1.numberRobloxHasAvailable and 0 < a1.numberRobloxHasAvailable
            or not v6)

        if not v7 then
            v7 = true

            if a1.isOffSale ~= true then
                v7 = v2
            end
        end

        return v1 or v7
    end

    return false
end

local function getButtonTypeIsFree(a1) -- Line: 87; upvalues: SalesLocationType (val); types: a1: table
    if a1.isOffSale then
        return false
    end

    return not (a1.saleLocationType == SalesLocationType.ExperiencesDevApiOnly)
        and a1.priceInRobux == 0
end

local function getButtonTypeIsExperienceLink(a1, a2)
    -- Line: 95
    -- upvalues: SalesLocationType (val), ItemRestrictions (val)
    -- types: a1: table, a2: table?
    if a1.isOffSale then
        return false
    end

    local v1 = a1.saleLocationType == SalesLocationType.ExperiencesDevApiOnly
    local itemRestrictions = a1.itemRestrictions
    local v2 = itemRestrictions and itemRestrictions[ItemRestrictions.Limited]
    local v3 = itemRestrictions and itemRestrictions[ItemRestrictions.LimitedUnique]
    local v4 = itemRestrictions and itemRestrictions[ItemRestrictions.Collectible]
    local v5 = v2 or v3 or v4
    local v6 = v5 and a1.numberRobloxHasAvailable and 0 < a1.numberRobloxHasAvailable
        or not v5
    v5 = #(a2 and a2.experiences or {}) > 0

    return v1 and v5 and v6
end

local function getButtonTypeIsSoldOut(a1, a2)
    -- Line: 105
    -- upvalues: ItemRestrictions (val)
    -- types: a1: table, a2: boolean
    local itemRestrictions = a1.itemRestrictions
    local v1 = itemRestrictions and itemRestrictions[ItemRestrictions.Limited]
    local v2 = itemRestrictions and itemRestrictions[ItemRestrictions.LimitedUnique]
    local v3 = itemRestrictions and itemRestrictions[ItemRestrictions.Collectible]
    local v4 = v1 or v2 or v3
    local v5 = v4 and a1.numberRobloxHasAvailable and 0 < a1.numberRobloxHasAvailable
        or not v4
    local hasResellers = a2 and a1.hasResellers

    return not v5 and not hasResellers
end

local function getButtonTypeIsCustomizeLink(a1, a2, a3, a4)
    -- Line: 111
    -- upvalues: FFlagAXDurablesForMIS (val), ItemRestrictions (val)
    -- types: a1: table, a2: table?, a3: number, a4: boolean
    local v1
    local isOwned = if not FFlagAXDurablesForMIS then
        a1.isOwned
    else
        a1.isOwned and not a1.expirationTime
    local itemRestrictions = a1.itemRestrictions
    local v2 = itemRestrictions and itemRestrictions[ItemRestrictions.Limited]
    local v3 = itemRestrictions and itemRestrictions[ItemRestrictions.LimitedUnique]
    local v4 = itemRestrictions and itemRestrictions[ItemRestrictions.Collectible]

    if v2 or v3 or v4 then
        if not a2 or not a2.quantityLimitPerUser or not a2 then
            v1 = false
        else
            v1 = false

            if 0 < a2.quantityLimitPerUser then
                v1 = a2.quantityLimitPerUser <= a3
            end
        end
    elseif a1.isOwned then
        v1 = true
    elseif not a2 or not a2.quantityLimitPerUser or not a2 then
        v1 = false
    else
        v1 = false

        if 0 < a2.quantityLimitPerUser then
            v1 = a2.quantityLimitPerUser <= a3
        end
    end

    local hasResellers = a4 and a1.hasResellers
    local itemRestrictions_2 = a1.itemRestrictions
    local v5 = itemRestrictions_2 and itemRestrictions_2[ItemRestrictions.Limited]
    local v6 = itemRestrictions_2 and itemRestrictions_2[ItemRestrictions.LimitedUnique]
    local v7 = itemRestrictions_2 and itemRestrictions_2[ItemRestrictions.Collectible]
    v3 = v5 or v6 or v7
    local isOffSale = not (v3 and a1.numberRobloxHasAvailable and 0 < a1.numberRobloxHasAvailable
        or not v3)
        or v1 or a1.isOffSale

    return isOwned and isOffSale and not hasResellers
end

local function getButtonTypeIsPurchasableFromRoblox(a1)
    -- Line: 127
    -- upvalues: SalesLocationType (val)
    -- types: a1: table
    if a1.isOffSale then
        return false
    end

    return not (a1.saleLocationType == SalesLocationType.ExperiencesDevApiOnly)
end

local function getButtonTypeIsQuantityLimitExceeded(a1, a2, a3) -- Line: 134; types: a1: table, a2: table?, a3: number
    if a2 ~= nil and a2.quantityLimitPerUser ~= nil then
        local v1 = false

        if 0 < a2.quantityLimitPerUser then
            v1 = a2.quantityLimitPerUser <= a3
        end

        return v1
    end

    return false
end

return function(a1, a2, a3, a4)
    -- Line: 145
    -- upvalues: ItemPurchaseActionTypeEnum (val), FFlagAXDurablesForMIS (val), ItemRestrictions (val)
    -- upvalues: SalesLocationType (val)
    -- types: a1: table?, a2: table?, a3: number, a4: boolean
    local v1, v2

    if not a1 then
        return ItemPurchaseActionTypeEnum.Disabled
    end

    if a2 == nil then
        v1 = false
    elseif a2.quantityLimitPerUser ~= nil then
        v1 = false

        if 0 < a2.quantityLimitPerUser then
            v1 = a2.quantityLimitPerUser <= a3
        end
    else
        v1 = false
    end

    if v1 then
        return ItemPurchaseActionTypeEnum.QuantityLimitExceeded
    end

    local isOwned = if not FFlagAXDurablesForMIS then
        a1.isOwned
    else
        a1.isOwned and not a1.expirationTime
    local itemRestrictions = a1.itemRestrictions
    local v3 = itemRestrictions and itemRestrictions[ItemRestrictions.Limited]
    local v4 = itemRestrictions and itemRestrictions[ItemRestrictions.LimitedUnique]
    local v5 = itemRestrictions and itemRestrictions[ItemRestrictions.Collectible]
    local v6 = v3 or v4 or v5

    if v6 then
        if not a2 or not a2.quantityLimitPerUser or not a2 then
            v2 = false
        else
            v2 = false

            if 0 < a2.quantityLimitPerUser then
                v2 = a2.quantityLimitPerUser <= a3
            end
        end
    elseif a1.isOwned then
        v2 = true
    elseif not a2 or not a2.quantityLimitPerUser or not a2 then
        v2 = false
    else
        v2 = false

        if 0 < a2.quantityLimitPerUser then
            v2 = a2.quantityLimitPerUser <= a3
        end
    end

    local hasResellers = a4 and a1.hasResellers
    local itemRestrictions_2 = a1.itemRestrictions
    local v7 = itemRestrictions_2 and itemRestrictions_2[ItemRestrictions.Limited]
    local v8 = itemRestrictions_2 and itemRestrictions_2[ItemRestrictions.LimitedUnique]
    local v9 = itemRestrictions_2 and itemRestrictions_2[ItemRestrictions.Collectible]
    v4 = v7 or v8 or v9
    local isOffSale = not (v4 and a1.numberRobloxHasAvailable and 0 < a1.numberRobloxHasAvailable
        or not v4)
        or v2 or a1.isOffSale

    if isOwned and isOffSale and not hasResellers then
        return ItemPurchaseActionTypeEnum.CustomizeLink
    end

    local itemRestrictions_3 = a1.itemRestrictions
    local v10 = itemRestrictions_3 and itemRestrictions_3[ItemRestrictions.Limited]
    v3 = itemRestrictions_3 and itemRestrictions_3[ItemRestrictions.LimitedUnique]
    v4 = itemRestrictions_3 and itemRestrictions_3[ItemRestrictions.Collectible]
    v2 = v10 or v3 or v4
    local v11 = v2 and a1.numberRobloxHasAvailable and 0 < a1.numberRobloxHasAvailable
        or not v2
    local hasResellers_2 = a4 and a1.hasResellers
    v1 = not v11 and not hasResellers_2

    if v1 then
        return ItemPurchaseActionTypeEnum.SoldOut
    end

    if not a4 then
        v1 = false
    elseif a1.hasResellers then
        v11 = if not a1.priceInRobux then
            a1.lowestResalePrice ~= nil
        else
            if not a1.lowestResalePrice then
                a1.lowestResalePrice ~= nil
            else
                a1.lowestResalePrice < a1.priceInRobux
        v2 = a1.saleLocationType == SalesLocationType.ExperiencesDevApiOnly
        local itemRestrictions_4 = a1.itemRestrictions
        v5 = itemRestrictions_4 and itemRestrictions_4[ItemRestrictions.Limited]
        v7 = itemRestrictions_4 and itemRestrictions_4[ItemRestrictions.LimitedUnique]
        v8 = itemRestrictions_4 and itemRestrictions_4[ItemRestrictions.Collectible]
        v3 = v5 or v7 or v8
        v6 = not (v3 and a1.numberRobloxHasAvailable and 0 < a1.numberRobloxHasAvailable
            or not v3)

        if not v6 then
            v6 = true

            if a1.isOffSale ~= true then
                v6 = v2
            end
        end

        v1 = v11 or v6
    else
        v1 = false
    end

    if v1 then
        return ItemPurchaseActionTypeEnum.PurchaseFromResale
    end

    if not a1.isOffSale then
        v11 = a1.saleLocationType == SalesLocationType.ExperiencesDevApiOnly
        local itemRestrictions_5 = a1.itemRestrictions
        v3 = itemRestrictions_5 and itemRestrictions_5[ItemRestrictions.Limited]
        v4 = itemRestrictions_5 and itemRestrictions_5[ItemRestrictions.LimitedUnique]
        v5 = itemRestrictions_5 and itemRestrictions_5[ItemRestrictions.Collectible]
        v6 = v3 or v4 or v5
        v2 = v6 and a1.numberRobloxHasAvailable and 0 < a1.numberRobloxHasAvailable
            or not v6
        v6 = #(a2 and a2.experiences or {}) > 0
        v1 = v11 and v6 and v2
    else
        v1 = false
    end

    if v1 then
        return ItemPurchaseActionTypeEnum.ExperienceLink
    end

    if if not a1.isOffSale then
        not (a1.saleLocationType == SalesLocationType.ExperiencesDevApiOnly)
            and a1.priceInRobux == 0
    else
        false then
        return ItemPurchaseActionTypeEnum.Free
    end

    if if not a1.isOffSale then
        not (a1.saleLocationType == SalesLocationType.ExperiencesDevApiOnly)
    else
        false then
        return ItemPurchaseActionTypeEnum.PurchaseFromRoblox
    end

    return ItemPurchaseActionTypeEnum.Disabled
end