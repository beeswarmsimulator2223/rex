-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Stores.createAXShoppingCartStore
-- Decompile time: 15.64 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local Signals = require(Parent.Signals)
local tutils = require(Parent.tutils)
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local PurchaseItemsErrorStatusMap = require(AvatarExperienceCatalog.Enums.PurchaseItemsErrorStatusMap)
local Cryo = require(Parent.Cryo)
local SharedFlags = require(Parent.SharedFlags)
local ItemTileEnums = require(Parent.UIBlox).Tile.ItemTileEnums
local getTryOnItemReducerKey = AvatarExperienceCommon.Utils.getTryOnItemReducerKey
local Constants = AvatarExperienceCommon.Constants
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXDurablesForMIS = AvatarExperienceFlags.FFlagAXDurablesForMIS
local FFlagAXMISWithBlackbird = SharedFlags.FFlagAXMISWithBlackbird
local FFlagAXMISSmallUIChanges = AvatarExperienceFlags.FFlagAXMISSmallUIChanges
local FFlagAXMISWithOffers = AvatarExperienceFlags.FFlagAXMISWithOffers
local FFlagAXGifting = AvatarExperienceFlags.FFlagAXGifting
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed
local getItemPurchaseActionType = AvatarExperienceCommon.Utils.getItemPurchaseActionType
local ItemPurchaseActionTypeEnum = AvatarExperienceCommon.Enums.ItemPurchaseActionTypeEnum

local function getItemRestrictionFromItemData(a1) -- Line: 28; upvalues: ItemTileEnums (val)
    local tileRestrictionsMap

    if not (if not a1 then nil else a1.tileRestrictionsMap) then
        return nil
    end

    if tileRestrictionsMap[ItemTileEnums.Restriction.Limited] then
        return "Limited"
    end

    if not tileRestrictionsMap[ItemTileEnums.Restriction.LimitedUnique]
        and not tileRestrictionsMap[ItemTileEnums.Restriction.Collectible] then
        return nil
    end

    return "Collectible"
end

local function getItemCartData(a1, a2)
    -- Line: 118
    -- upvalues: Constants (val), FFlagAXMISWithOffers (val), FFlagAXMISSmallUIChanges (val)
    -- upvalues: PurchaseItemsErrorStatusMap (val), tutils (val), getItemPurchaseActionType (val)
    -- upvalues: ItemPurchaseActionTypeEnum (val), FFlagAXDurablesForMIS (val), ItemTileEnums (val)
    -- upvalues: FFlagAXGifting (val)
    -- types: a1: table, a2: boolean?
    local v1, v2

    if a1.itemId == Constants.AVATAR_BLOCKY_DEFAULT_BUNDLE_ID then
        return {
            itemSubType = "1",
            priceInRobux = 0,
            name = "Default Body",
            isOwned = true,
            itemId = a1.itemId,
            collectibleItemId = if not FFlagAXMISWithOffers then nil else "n/a",
            itemType = a1.itemType,
            ordering = a1.ordering,
            creatorName = if not FFlagAXMISSmallUIChanges then "Roblox" else nil,
            creatorVerified = if not FFlagAXMISSmallUIChanges then true else nil,
            collectibleProductId = a1.itemId,
            status = PurchaseItemsErrorStatusMap.ALREADY_OWNED,
        }
    end

    local itemData = a1.itemData
    local collectibleItemId = a1.collectibleItemId
    local collectibleItemInfo = a1.collectibleItemInfo
    local resellableInstances = a1.resellableInstances
    local v3 = not (a2 and collectibleItemId)
    local v4 = getItemPurchaseActionType(itemData, collectibleItemInfo, if not resellableInstances then 0 else tutils.fieldCount(resellableInstances), v3)
    local lowestResalePrice = if not (v4 == ItemPurchaseActionTypeEnum.PurchaseFromResale) then
        itemData.priceInRobux
    else
        itemData.lowestResalePrice
    local lowestAvailableResaleProductId = if not collectibleItemInfo then
        nil
    else
        if not v2 then
            collectibleItemInfo.collectibleProductId
        else
            collectibleItemInfo.lowestAvailableResaleProductId
    local assetType = if a1.itemType ~= Enum.AvatarItemType.Asset.Name then
        itemData.bundleType
    else
        itemData.assetType
    local creator = itemData.creator or {}
    local name_2 = creator.name
    local hasVerifiedBadge = creator.hasVerifiedBadge
    local name = itemData.name
    local SOLD_OUT = nil

    if v4 == ItemPurchaseActionTypeEnum.SoldOut then
        SOLD_OUT = PurchaseItemsErrorStatusMap.SOLD_OUT
    elseif v4 == ItemPurchaseActionTypeEnum.CustomizeLink then
        SOLD_OUT = PurchaseItemsErrorStatusMap.ALREADY_OWNED
    elseif v4 == ItemPurchaseActionTypeEnum.ExperienceLink then
        SOLD_OUT = PurchaseItemsErrorStatusMap.EXPERIENCE_LINK
    elseif v4 == ItemPurchaseActionTypeEnum.Disabled then
        SOLD_OUT = PurchaseItemsErrorStatusMap.NOT_FOR_SALE
    elseif v4 == ItemPurchaseActionTypeEnum.QuantityLimitExceeded then
        SOLD_OUT = PurchaseItemsErrorStatusMap.QUANTITY_LIMIT_EXCEEDED
    end

    local days = nil

    if FFlagAXDurablesForMIS and itemData.timedOptions then
        if a1.selectedTimedOptionIndex == nil then
            for i, j in itemData.timedOptions do
                if j.selected then
                    days = j.days
                    lowestResalePrice = j.price
                    break
                end
            end
        else
            v1 = itemData.timedOptions[a1.selectedTimedOptionIndex]

            if v1 then
                days = v1.days
                lowestResalePrice = v1.price
            end
        end
    end

    v1 = {}
    v1.itemId = a1.itemId
    v1.itemType = a1.itemType
    v1.expirationTime = itemData.expirationTime
    v1.isOwned = itemData.isOwned
    v1.discountInformation = itemData.discountInformation
    v1.itemSubType = assetType
    local tileRestrictionsMap = if not itemData then nil else itemData.tileRestrictionsMap
    v1.itemRestriction = if not tileRestrictionsMap then
        nil
    else
        if not tileRestrictionsMap[ItemTileEnums.Restriction.Limited] then
            if tileRestrictionsMap[ItemTileEnums.Restriction.LimitedUnique] then
                "Collectible"
            else
                if not tileRestrictionsMap[ItemTileEnums.Restriction.Collectible] then
                    nil
                else
                    "Collectible"
        else
            "Limited"
    v1.ordering = a1.ordering
    v1.creatorName = if not FFlagAXMISSmallUIChanges then name_2 else nil
    v1.creatorVerified = if not FFlagAXMISSmallUIChanges then hasVerifiedBadge else nil
    v1.collectibleProductId = lowestAvailableResaleProductId
    v1.collectibleItemId = if FFlagAXMISWithOffers then
        collectibleItemId
    else
        if not FFlagAXGifting then nil else collectibleItemId
    v1.status = SOLD_OUT
    v1.priceInRobux = lowestResalePrice
    v1.name = name
    v1.timedOptions = if not FFlagAXDurablesForMIS then nil else itemData.timedOptions
    v1.selectedTimedOptionDays = if not FFlagAXDurablesForMIS then nil else days
    v1.selectedTimedOptionIndexInReducer = if not FFlagAXDurablesForMIS then
        nil
    else
        a1.selectedTimedOptionIndex

    return v1
end

local function areCartItemsDifferent(a1, a2) -- Line: 223; upvalues: tutils (val); types: a1: table, a2: table
    if (tutils.fieldCount(a1)) ~= tutils.fieldCount(a2) then
        return true
    end

    for i, j in a2 do
        if a1[i] == nil then
            return true
        end
    end

    return false
end

return function()
    -- Line: 238
    -- upvalues: createSignal (val), FFlagAXMISWithBlackbird (val), createComputed (val)
    -- upvalues: PurchaseItemsErrorStatusMap (val), tutils (val), getTryOnItemReducerKey (val), getItemCartData (val)
    -- upvalues: Cryo (val), FFlagAXDurablesForMIS (val)
    local v1, v2
    local u2, u3 = createSignal({})
    local u6, u7 = createSignal(0)
    local u15 = nil
    local u16 = nil

    if FFlagAXMISWithBlackbird then
        v1, v2 = createSignal({})
        u15 = v1
        u16 = v2
    end

    v1 = createComputed(function(a1) -- Line: 246; upvalues: u6 (val)
        return u6(a1)
    end)
    v2 = if not FFlagAXMISWithBlackbird then
        nil
    else
        createComputed(function(a1) -- Line: 251; upvalues: u15 (ref)
            return u15(a1)
        end)
    local v3 = createComputed(
        function(a1) -- Line: 256; upvalues: u2 (val), PurchaseItemsErrorStatusMap (upval)
            local v1 = {}

            for i, j in (u2(a1)) do
                table.insert(v1, j)
            end

            table.sort(
                v1,
                function(a1, a2) -- Line: 265; upvalues: PurchaseItemsErrorStatusMap (upval)
                    if a1.status == PurchaseItemsErrorStatusMap.ALREADY_OWNED
                        and a2.status ~= PurchaseItemsErrorStatusMap.ALREADY_OWNED then
                        return false
                    end

                    if a2.status == PurchaseItemsErrorStatusMap.ALREADY_OWNED
                        and a1.status ~= PurchaseItemsErrorStatusMap.ALREADY_OWNED then
                        return true
                    end

                    return a2.ordering < a1.ordering
                end
            )

            return v1
        end,
        tutils.deepEqual
    )
    local v4 = createComputed(function(a1)
        -- Line: 283
        -- upvalues: u2 (val), PurchaseItemsErrorStatusMap (upval), tutils (upval)
        local v1 = u2(a1)
        local v2 = 0
        local v3 = nil
        local v4 = nil

        for i, j in v1, v3, v4 do
            if j.status == PurchaseItemsErrorStatusMap.ALREADY_OWNED then
                v2 = v2 + 1
            end

            if j.status ~= nil
                and j.status ~= PurchaseItemsErrorStatusMap.ALREADY_OWNED
                and j.status ~= PurchaseItemsErrorStatusMap.PRICE_MISMATCH then
                return false
            end
        end

        if v2 == tutils.fieldCount(v1) then
            return false
        end

        return true
    end)
    local v5 = createComputed(function(a1) -- Line: 317; upvalues: u2 (val), PurchaseItemsErrorStatusMap (upval)
        local v1 = 0

        for i, j in (u2(a1)) do
            if j.status ~= PurchaseItemsErrorStatusMap.ALREADY_OWNED then
                v1 = v1 + j.priceInRobux
            end
        end

        return v1
    end)
    local v6 = createComputed(function(a1) -- Line: 329; upvalues: u2 (val), PurchaseItemsErrorStatusMap (upval)
        local v1
        local v2 = 0
        local v3 = (u2(a1))
        local v4 = nil
        local v5 = nil

        for i, j in v3, v4, v5 do
            if j.status ~= PurchaseItemsErrorStatusMap.ALREADY_OWNED then
                if not j.discountInformation then
                    v2 = v2 + j.priceInRobux
                elseif j.selectedTimedOptionDays == nil or not j.timedOptions then
                    v2 = v2 + j.discountInformation.originalPrice
                else
                    v1 = nil

                    for k, n in j.timedOptions do
                        if n.days == j.selectedTimedOptionDays then
                            v1 = n
                            break
                        end
                    end

                    v2 = if not v1 then
                        if not v1 then
                            v2 + j.discountInformation.originalPrice
                        else
                            if v1.discountInformation then
                                v2 + j.discountInformation.originalPrice
                            else
                                if v1.days == 0 then
                                    v2 + j.discountInformation.originalPrice
                                else
                                    v2 + v1.price
                    else
                        if not v1.discountInformation then
                            if not v1 then
                                v2 + j.discountInformation.originalPrice
                            else
                                if v1.discountInformation then
                                    v2 + j.discountInformation.originalPrice
                                else
                                    if v1.days == 0 then
                                        v2 + j.discountInformation.originalPrice
                                    else
                                        v2 + v1.price
                        else
                            v2 + v1.discountInformation.originalPrice
                end
            end
        end

        return v2
    end)

    return {
        getCanPurchase = v4,
        getErroredItemCount = v1,
        getItems = v3,
        getDiscounts = if not FFlagAXMISWithBlackbird then nil else v2,
        getPurchasableItemsTotalPriceInRobux = v5,
        getPurchasableItemsTotalOriginalPriceInRobux = v6,
        syncFromTryOns = function(a1, a2)
            -- Line: 370
            -- upvalues: u2 (val), getTryOnItemReducerKey (upval), getItemCartData (upval), Cryo (upval)
            -- upvalues: FFlagAXMISWithBlackbird (upval), u16 (ref), tutils (upval), u3 (val), u7 (val)
            -- types: a1: table, a2: boolean?
            local v1, v2, v3
            local v4 = u2(false)
            local v5 = {}
            local discounts = nil
            local v6 = a1
            local v7 = nil
            local v8 = nil

            for i, j in v6, v7, v8 do
                v1 = getTryOnItemReducerKey(j.itemId, j.itemType)
                v2 = v4[v1]
                v3 = getItemCartData(j, a2)
                v5[v1] = if not v2 then v3 else Cryo.Dictionary.join(v2, v3)

                if FFlagAXMISWithBlackbird
                    and j.itemData
                    and j.itemData.discountInformation
                    and not discounts then
                    discounts = j.itemData.discountInformation.discounts
                end
            end

            if FFlagAXMISWithBlackbird and discounts then
                u16(discounts)
            end

            if not tutils.deepEqual(v4, v5) then
                u3(v5)
            end

            if (tutils.fieldCount(v4)) == tutils.fieldCount(v5) then
                for k, n in v5 do
                    if v4[k] == nil then
                        if true then
                            u7(0)
                        end

                        return
                    end
                end

                v6 = false
            else
                v6 = true
            end

            if v6 then
                u7(0)
            end
        end,
        updateCartFromPurchaseResponse = function(a1)
            -- Line: 404
            -- upvalues: u2 (val), PurchaseItemsErrorStatusMap (upval), Cryo (upval), u3 (val), u7 (val)
            local UNKNOWN, v1, v2, v3
            local v4 = {}
            local v5 = {}
            local v6 = {}
            local v7 = {}
            local v8 = 0
            local v9 = nil
            local v10 = nil

            for i, j in (u2(false)), v9, v10 do
                v1 = a1.lineItems[i]
                v2 = j.status == PurchaseItemsErrorStatusMap.ALREADY_OWNED

                if not v1 or v1.status == "SUCCEEDED" or v2 then
                    table.insert(v6, j)

                    if not v2 then
                        table.insert(v5, j)
                    end
                else
                    UNKNOWN = PurchaseItemsErrorStatusMap[v1.errorReason]
                        or PurchaseItemsErrorStatusMap.UNKNOWN
                    v3 = nil

                    if UNKNOWN == PurchaseItemsErrorStatusMap.PRICE_MISMATCH then
                        v3 = {oldPriceInRobux = j.priceInRobux}
                        table.insert(v7, j)
                    end

                    v4[i] = (Cryo.Dictionary.join(
                        j,
                        {status = UNKNOWN, priceMismatchMetadata = v3}
                    ))
                    v8 = v8 + 1
                end
            end

            u3(v4)
            u7(v8)

            return {boughtItems = v5, equippableItems = v6, needDataRefeshItems = v7}
        end,
        updateItemPrice = if not FFlagAXDurablesForMIS then
            nil
        else
            function(a1, a2, a3, a4)
                -- Line: 454
                -- upvalues: FFlagAXDurablesForMIS (upval), u2 (val), getTryOnItemReducerKey (upval), u3 (val)
                -- upvalues: Cryo (upval)
                -- types: a1: string, a2: string, a3: number, a4: number?
                if not FFlagAXDurablesForMIS then
                    return
                end

                local v1 = u2(false)
                local v2 = getTryOnItemReducerKey(a1, a2)
                local v3 = v1[v2]

                if v3 then
                    if v3.priceInRobux ~= a3 or v3.selectedTimedOptionDays ~= a4 then
                        local join = Cryo.Dictionary.join
                        local v4 = {}
                        v4[v2] = (Cryo.Dictionary.join(
                            v3,
                            {
                                priceInRobux = a3,
                                selectedTimedOptionDays = if a4 ~= nil then a4 else Cryo.None,
                            }
                        ))

                        u3(join(v1, v4))
                    end
                end
            end,
    }
end