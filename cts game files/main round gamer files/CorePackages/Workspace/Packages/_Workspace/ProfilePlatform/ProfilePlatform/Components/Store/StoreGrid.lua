-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.Store.StoreGrid
-- Decompile time: 11.55 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local SquareCollectionGridView = require(ProfilePlatform.BaseComponents.CollectionGridViews.SquareCollectionGridView)
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local CatalogItemCard = AvatarExperienceCommon.Components.CatalogItemCard.CatalogItemCard
local ItemRestrictions = AvatarExperienceCommon.Enums.ItemRestrictions
local ItemCardThumbnail = require(Parent.AvatarExperienceUIKit).ItemCardComponents.ItemCardThumbnail
local Enums = require(ProfilePlatform.Common.Enums)
local UserLib = require(Parent.UserLib)
local Constants = UserLib.Utils.Constants
local getRbxthumbWithTypeSizeAndOptions = UserLib.Utils.getRbxthumbWithTypeSizeAndOptions

require(ProfilePlatform.Common.AssetInfo)

local useLocalization = require(Parent.Localization).Hooks.useLocalization
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local FFlagProfileStoreEnableFreeItemPriceLabelFix = require(ProfilePlatform.Flags.FFlagProfileStoreEnableFreeItemPriceLabelFix)
local FFlagProfileStoreShowLimitedResalePrice = require(ProfilePlatform.Flags.FFlagProfileStoreShowLimitedResalePrice)
local Asset = Constants.RbxthumbTypes.Asset
local BundleThumbnail = Constants.RbxthumbTypes.BundleThumbnail

local function u63(a1) -- Line: 39; types: a1: number
    return a1 + 49
end

local function isLimitedItem(a1) -- Line: 43; upvalues: ItemRestrictions (val)
    local itemRestrictions = a1.itemRestrictions

    if not itemRestrictions then
        return false
    end

    for i, j in itemRestrictions do
        if j ~= ItemRestrictions.Limited
            and j ~= ItemRestrictions.LimitedUnique
            and j ~= ItemRestrictions.Collectible then
            continue
        end

        return true
    end

    return false
end

local function isOnlyAvailableFromResale(a1) -- Line: 60; upvalues: isLimitedItem (val)
    if a1.hasResellers and a1.lowestResalePrice and 0 < a1.lowestResalePrice then
        local v1 = not isLimitedItem(a1)

        if not v1 then
            v1 = false

            if a1.unitsAvailableForConsumption ~= nil then
                v1 = 0 < a1.unitsAvailableForConsumption
            end
        end

        local v2 = true

        if a1.isOffSale ~= true then
            v2 = not v1
        end

        return v2
    end

    return false
end

return function(a1)
    -- Line: 69
    -- upvalues: useLocalization (val), TextKeys (val), React (val), Enums (val), BundleThumbnail (val), Asset (val)
    -- upvalues: FFlagProfileStoreEnableFreeItemPriceLabelFix (val), FFlagProfileStoreShowLimitedResalePrice (val)
    -- upvalues: isLimitedItem (val), CatalogItemCard (val), ItemCardThumbnail (val)
    -- upvalues: getRbxthumbWithTypeSizeAndOptions (val), SquareCollectionGridView (val), u63 (val)
    -- types: a1: table
    local u7 = useLocalization({store = TextKeys.Store, free = TextKeys.CatalogLabelFree})
    return React.createElement(
        SquareCollectionGridView,
        {
            layoutOrder = a1.layoutOrder,
            items = a1.assets,
            renderItem = React.useCallback(
                function(a1_2, a2)
                    -- Line: 75
                    -- upvalues: Enums (upval), BundleThumbnail (upval), Asset (upval)
                    -- upvalues: FFlagProfileStoreEnableFreeItemPriceLabelFix (upval), u7 (val)
                    -- upvalues: FFlagProfileStoreShowLimitedResalePrice (upval), isLimitedItem (upval), React (upval)
                    -- upvalues: CatalogItemCard (upval), ItemCardThumbnail (upval)
                    -- upvalues: getRbxthumbWithTypeSizeAndOptions (upval), a1 (val)
                    -- types: a2: number
                    local v1 = if a1_2.itemType ~= Enums.ItemTypes.Bundle then
                        Asset
                    else
                        BundleThumbnail
                    local price = a1_2.price
                        and {type = Enums.PriceLineContentType.Price, price = a1_2.price}

                    if FFlagProfileStoreEnableFreeItemPriceLabelFix
                        and a1_2.price
                        and a1_2.price == 0 then
                        price = {type = Enums.PriceLineContentType.Text, text = u7.free}
                    end

                    if FFlagProfileStoreShowLimitedResalePrice and a1_2.lowestResalePrice then
                        local v2

                        if not a1_2.hasResellers or not a1_2.lowestResalePrice then
                            v2 = false
                        elseif 0 < a1_2.lowestResalePrice then
                            local v3 = not isLimitedItem(a1_2)

                            if not v3 then
                                v3 = false

                                if a1_2.unitsAvailableForConsumption ~= nil then
                                    v3 = 0 < a1_2.unitsAvailableForConsumption
                                end
                            end

                            v2 = true

                            if a1_2.isOffSale ~= true then
                                v2 = not v3
                            end
                        else
                            v2 = false
                        end

                        if v2 then
                            price = {
                                type = Enums.PriceLineContentType.Price,
                                price = a1_2.lowestResalePrice,
                            }
                        end
                    end

                    local createElement = React.createElement
                    local v4 = {LayoutOrder = a2, title = a1_2.name}
                    v4.presentationSlot = React.createElement(
                        ItemCardThumbnail,
                        {url = getRbxthumbWithTypeSizeAndOptions(a1_2.id, v1, 150)}
                    )

                    function v4.onActivated() -- Line: 101; upvalues: a1 (upval), a1_2 (val), a2 (val)
                        a1.openItemDetails(a1_2.id, a1_2.itemType, a2)
                    end

                    v4.priceLineContent = if FFlagProfileStoreEnableFreeItemPriceLabelFix then
                        price
                    else
                        if not FFlagProfileStoreShowLimitedResalePrice then
                            a1_2.price
                                and {
                                    type = Enums.PriceLineContentType.Price,
                                    price = a1_2.price,
                                }
                        else
                            price
                    v4.AutomaticSize = Enum.AutomaticSize.Y

                    return (createElement(CatalogItemCard, v4)), "ItemCard"
                end,
                {a1.openItemDetails}
            ),
            getItemHeight = u63,
            title = u7.store,
            onActivateHeader = a1.navigateToCatalogSearch,
            overrides = {numColumns = a1.numColumns or 3},
        }
    )
end