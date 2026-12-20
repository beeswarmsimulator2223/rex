-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.getProductInfo
-- Decompile time: 26.20 ms

local Parent = script.Parent.Parent
local PurchaseError = require(Parent.Enums.PurchaseError)
local Promise = require(Parent.Promise)

require(Parent.Parent.LuauPolyfill)

local IAPExperience = require(Parent.Parent.IAPExperience)
local getAssetInfo = require(Parent.Network.getAssetInfo)
local getCreatorStoreProductInfo = require(Parent.Network.getCreatorStoreProductInfo)

require(Parent.Misc.Constants)

local isCreatorStoreAssetType = require(Parent.Utils.isCreatorStoreAssetType)
local getAssetInfoUtil = require(Parent.Utils.getAssetInfoUtil)
local getCreatorStoreProductInfoUtil = require(Parent.Utils.getCreatorStoreProductInfoUtil)
local getExperienceProductInfoUtil = require(Parent.Utils.getExperienceProductInfoUtil)
local getExperienceProductImageUrl = require(Parent.Utils.getExperienceProductImageUrl)
local FFlagExperiencePurchaseFallbackToGameIcon = require(Parent.Flags.FFlagExperiencePurchaseFallbackToGameIcon)
local handleLooksProductInfoResult = require(Parent.Utils.handleLooksProductInfoResult)
local ProductTypeEnum = require(Parent.types).ProductTypeEnum
local FFlagEnableFetchCartPricingDuringInExperience = require(Parent.Parent.SharedFlags).FFlagEnableFetchCartPricingDuringInExperience
local FFlagEnableUnifiedPurchaseFlowForDevSubs = require(Parent.Parent.SharedFlags).FFlagEnableUnifiedPurchaseFlowForDevSubs
local FFlagUnifiedPurchaseSupportRefetchingLooksAfterUpsell = require(Parent.Flags.FFlagUnifiedPurchaseSupportRefetchingLooksAfterUpsell)
local GetFFlagDiscountInfoForSubscriptionPurchaseModalLua = require(Parent.Parent.SharedFlags).GetFFlagDiscountInfoForSubscriptionPurchaseModalLua
local FFlagLuaAppsEnablePromptVIPServerPurchase = require(Parent.Parent.SharedFlags).FFlagLuaAppsEnablePromptVIPServerPurchase
local FFlagRefreshPriceOnRetryAfterUpsell = require(Parent.Flags.FFlagRefreshPriceOnRetryAfterUpsell)
local FFlagRefreshLookPriceOnRetryAfterUpsell = require(Parent.Flags.FFlagRefreshLookPriceOnRetryAfterUpsell)
local getCatalogItemDetails = require(Parent.Network.getCatalogItemDetails)
local getResellers = require(Parent.Network.getResellers)
local getUniversePrivateServerSettings = require(Parent.Network.getUniversePrivateServerSettings)
local resolveRefreshedExpectedPrice = require(Parent.Utils.resolveRefreshedExpectedPrice)
local FFlagFixTimedOptionRefresh = require(Parent.Flags.FFlagFixTimedOptionRefresh)
local resolveRefreshedProductInfo = require(Parent.Utils.resolveRefreshedProductInfo)

local function fetchRefreshedPrice(a1, a2, a3, a4)
    -- Line: 56
    -- upvalues: Promise (val), getCatalogItemDetails (val), getResellers (val), FFlagFixTimedOptionRefresh (val)
    -- upvalues: resolveRefreshedProductInfo (val), resolveRefreshedExpectedPrice (val)
    -- types: a3: string, a4: table
    local collectibleItemId = a4.collectibleItemId
    local collectibleItemInstanceId = a4.collectibleItemInstanceId
    local all = Promise.all
    local v1 = {
        catalogItemDetails = (getCatalogItemDetails(a1, a2, a3)):catch(function() -- Line: 60
            return nil
        end),
    }
    local v2 = if not collectibleItemInstanceId
        or collectibleItemInstanceId == "" or not collectibleItemId or collectibleItemId == "" then
        Promise.resolve(nil)
    else
        (getResellers(a1, collectibleItemId, 10)):catch(function() -- Line: 67
            return nil
        end)
    v1.resellersData = v2

    return (all(v1)):andThen(function(a1)
        -- Line: 71
        -- upvalues: FFlagFixTimedOptionRefresh (upval), resolveRefreshedProductInfo (upval)
        -- upvalues: collectibleItemInstanceId (val), a4 (val), resolveRefreshedExpectedPrice (upval)
        if FFlagFixTimedOptionRefresh then
            return resolveRefreshedProductInfo(a1.catalogItemDetails, a1.resellersData, collectibleItemInstanceId, a4.timedOptionDays)
        end

        return (resolveRefreshedExpectedPrice(a1.catalogItemDetails, a1.resellersData, collectibleItemInstanceId, a4.timedOptionDays))
    end)
end

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 89
    -- upvalues: getAssetInfo (val), getAssetInfoUtil (val), Promise (val), PurchaseError (val)
    -- upvalues: isCreatorStoreAssetType (val), getCreatorStoreProductInfo (val), getCreatorStoreProductInfoUtil (val)
    -- upvalues: FFlagEnableFetchCartPricingDuringInExperience (val), FFlagRefreshPriceOnRetryAfterUpsell (val)
    -- upvalues: fetchRefreshedPrice (val), FFlagFixTimedOptionRefresh (val), ProductTypeEnum (val)
    -- upvalues: FFlagExperiencePurchaseFallbackToGameIcon (val), getExperienceProductInfoUtil (val)
    -- upvalues: getExperienceProductImageUrl (val), FFlagUnifiedPurchaseSupportRefetchingLooksAfterUpsell (val)
    -- upvalues: handleLooksProductInfoResult (val), FFlagRefreshLookPriceOnRetryAfterUpsell (val)
    -- upvalues: FFlagEnableUnifiedPurchaseFlowForDevSubs (val)
    -- upvalues: GetFFlagDiscountInfoForSubscriptionPurchaseModalLua (val)
    -- upvalues: FFlagLuaAppsEnablePromptVIPServerPurchase (val), getUniversePrivateServerSettings (val)
    -- upvalues: IAPExperience (val)
    -- types: a5: table?, a6: function?
    if a3 == Enum.InfoType.Asset then
        local v1 = ((getAssetInfo(a1, a2)):andThen(function(a1_2)
            -- Line: 99
            -- upvalues: getAssetInfoUtil (upval), Promise (upval), PurchaseError (upval)
            -- upvalues: isCreatorStoreAssetType (upval), getCreatorStoreProductInfo (upval), a1 (val), a2 (val)
            -- upvalues: getCreatorStoreProductInfoUtil (upval), FFlagEnableFetchCartPricingDuringInExperience (upval)
            -- upvalues: a3 (val), a6 (val)
            local type
            local u20 = nil

            if a1_2 and a1_2.data and a1_2.data[1] then
                if not getAssetInfoUtil.isAssetValid(a1_2.data[1]) then
                    return (Promise.reject(PurchaseError.UnknownFailureNoItemName))
                end

                u20 = getAssetInfoUtil.fromAsset(a1_2.data[1])
            end

            if not u20 then
                type = ""
            else
                type = u20.type

                if not type then
                    type = ""
                end
            end

            if isCreatorStoreAssetType(type) then
                return ((getCreatorStoreProductInfo(a1, a2, type)):andThen(function(a1)
                    -- Line: 110
                    -- upvalues: getCreatorStoreProductInfoUtil (upval), u20 (ref), type (val)
                    local v1 = getCreatorStoreProductInfoUtil.fromProduct(a1)
                    local v2 = {
                        PriceInRobux = 0,
                        AssetId = u20.id,
                        AssetType = type,
                        AssetTypeId = u20.typeId,
                        Creator = {
                            CreatorTargetId = u20.creator.targetId,
                            CreatorType = u20.creator.type,
                        },
                        Description = u20.description,
                    }
                    local basePrice = v1.basePrice
                        and v1.basePrice.quantity
                            and v1.basePrice.quantity.significand ~= 0
                    v2.IsFiatPriced = basePrice
                    v2.IsForSale = v1.purchasable
                    v2.IsPublicDomain = u20.isPublicDomainEnabled
                    v2.Name = u20.name
                    v2.ProductId = u20.id

                    return v2
                end))
            end

            if FFlagEnableFetchCartPricingDuringInExperience then
                return (((a1.getProductInfo(a2, a3)):andThen(function(a1) -- Line: 137; upvalues: a6 (upval)
                    if a1.CollectibleItemId and a6 then
                        return ((a6(a1.CollectibleItemId)):andThen(function() -- Line: 140; upvalues: a1 (val)
                            return a1
                        end)):catch(function() -- Line: 143; upvalues: a1 (val)
                            return a1
                        end)
                    end

                    return a1
                end)):catch(function(a1) -- Line: 149; upvalues: Promise (upval), PurchaseError (upval)
                    return Promise.reject(PurchaseError.UnknownFailureNoItemName)
                end))
            end

            return ((a1.getProductInfo(a2, a3)):catch(function(a1)
                -- Line: 153
                -- upvalues: Promise (upval), PurchaseError (upval)
                return Promise.reject(PurchaseError.UnknownFailureNoItemName)
            end))
        end)):catch(function(a1) -- Line: 159; upvalues: Promise (upval), PurchaseError (upval)
            return Promise.reject(PurchaseError.UnknownFailureNoItemName)
        end)

        if FFlagRefreshPriceOnRetryAfterUpsell and a5 then
            return (Promise.all({productInfo = v1, refreshedPrice = fetchRefreshedPrice(a1, a2, "asset", a5)})):andThen(function(a1)
                -- Line: 173
                -- upvalues: FFlagFixTimedOptionRefresh (upval)
                local productInfo = a1.productInfo

                if not FFlagFixTimedOptionRefresh then
                    if a1.refreshedPrice ~= nil then
                        productInfo.refreshedExpectedPrice = a1.refreshedPrice
                    end

                    return productInfo
                end

                local refreshedPrice = a1.refreshedPrice

                if refreshedPrice == nil then
                    return productInfo
                end

                for k, v in pairs(refreshedPrice) do
                    productInfo[k] = v
                end

                return productInfo
            end)
        end

        return v1
    end

    if a3 == ProductTypeEnum.Experience then
        return ((a1.getExperienceProductInfo(a2)):andThen(function(a1)
            -- Line: 195
            -- upvalues: a4 (val), FFlagExperiencePurchaseFallbackToGameIcon (upval)
            -- upvalues: getExperienceProductInfoUtil (upval), getExperienceProductImageUrl (upval), a2 (val)
            -- upvalues: Promise (upval), PurchaseError (upval)
            if a1 and a1.data and a1.data[1] and a4.name then
                if not FFlagExperiencePurchaseFallbackToGameIcon and not a4.imageUrl then
                    return Promise.reject(PurchaseError.UnknownFailureNoItemName)
                end

                local v1 = getExperienceProductInfoUtil.fromProduct(a1.data[1])
                local imageUrl = a4.imageUrl

                if FFlagExperiencePurchaseFallbackToGameIcon then
                    imageUrl = getExperienceProductImageUrl(a4.imageUrl, a2)
                end

                return {
                    IsForSale = v1.isForSale,
                    PriceInRobux = v1.price,
                    ProductId = v1.productId,
                    SellerId = v1.sellerId,
                    Name = a4.name,
                    ImageUrl = imageUrl,
                }
            end

            return Promise.reject(PurchaseError.UnknownFailureNoItemName)
        end)):catch(function(a1) -- Line: 219; upvalues: Promise (upval), PurchaseError (upval)
            return Promise.reject(PurchaseError.UnknownFailureNoItemName)
        end)
    end

    if a3 == ProductTypeEnum.Look then
        if FFlagUnifiedPurchaseSupportRefetchingLooksAfterUpsell then
            return ((a1.GetLookDetailsV2ProductInfo(a2)):andThen(function(a1)
                -- Line: 226
                -- upvalues: handleLooksProductInfoResult (upval), a4 (val), Promise (upval), PurchaseError (upval)
                -- upvalues: FFlagRefreshLookPriceOnRetryAfterUpsell (upval)
                local v1 = handleLooksProductInfoResult(a1, a4)

                if not v1 then
                    return Promise.reject(PurchaseError.UnknownFailureNoItemName)
                end

                if FFlagRefreshLookPriceOnRetryAfterUpsell then
                    v1.refreshedExpectedPrice = v1.PriceInRobux
                end

                return v1
            end)):catch(function() -- Line: 237; upvalues: Promise (upval), PurchaseError (upval)
                return Promise.reject(PurchaseError.UnknownFailureNoItemName)
            end)
        end

        return Promise.resolve({IsForSale = true, Name = "Looks", PriceInRobux = a4.expectedPrice})
    end

    if FFlagEnableUnifiedPurchaseFlowForDevSubs and a3 == ProductTypeEnum.DeveloperSubscription then
        return ((a1.getSubscriptionProductInfo(a2)):andThen(function(a1)
            -- Line: 249
            -- upvalues: GetFFlagDiscountInfoForSubscriptionPurchaseModalLua (upval), ProductTypeEnum (upval)
            -- upvalues: Promise (upval), PurchaseError (upval)
            if a1 and a1.Name then
                local v1 = GetFFlagDiscountInfoForSubscriptionPurchaseModalLua()
                local UserBasePriceInRobux = if not v1 then nil else a1.UserBasePriceInRobux
                local PriceDiscountDetails = if not v1 then nil else a1.PriceDiscountDetails

                return {
                    Name = a1.Name,
                    Description = a1.Description,
                    IconImageAssetId = a1.IconImageAssetId,
                    IsForSale = a1.IsForSale,
                    DisplayPrice = a1.DisplayPrice,
                    SubscriptionProviderName = a1.SubscriptionProviderName,
                    PriceInRobux = a1.PriceInRobux,
                    PriceTier = a1.PriceTier,
                    ProductType = ProductTypeEnum.DeveloperSubscription,
                    UserBasePriceInRobux = UserBasePriceInRobux,
                    PriceDiscountDetails = PriceDiscountDetails,
                }
            end

            return Promise.reject(PurchaseError.UnknownFailureNoItemName)
        end)):catch(function(a1) -- Line: 270; upvalues: Promise (upval), PurchaseError (upval)
            return Promise.reject(PurchaseError.UnknownFailureNoItemName)
        end)
    end

    if FFlagLuaAppsEnablePromptVIPServerPurchase and a3 == ProductTypeEnum.VIPServer then
        return (getUniversePrivateServerSettings(a1, a2)):andThen(function(a1_2)
            -- Line: 274
            -- upvalues: IAPExperience (upval), a1 (val), getExperienceProductImageUrl (upval), a2 (val)
            -- upvalues: Promise (upval), PurchaseError (upval)
            local privateServerData = a1_2.privateServerData
            local v1 = 0

            for i, j in privateServerData.discounts or {} do
                if j.source == "RobloxSubscription" and 0 < j.robux then
                    v1 = v1 + j.robux
                end
            end

            local v2 = privateServerData.price or 0
            local u23 = false

            if v2 == 0 then
                u23 = v1 > 0
            end

            local u30 = nil
            local u40 = nil

            if v1 > 0 then
                local v3 = v2 + v1
                u30 = v3
                u40 = {
                    {
                        Type = IAPExperience.DiscountType.RobloxPlusSubscription,
                        AmountInRobux = v1,
                        Percent = math.floor(v1 * 100 / v3),
                    },
                }
            end

            return (((a1.getProductInfo(a1_2.rootPlaceId, Enum.InfoType.Asset)):andThen(function(a1)
                -- Line: 302
                -- upvalues: privateServerData (val), u30 (ref), u40 (ref), getExperienceProductImageUrl (upval)
                -- upvalues: a2 (upval), u23 (val)
                return {
                    IsForSale = true,
                    IsMonthlyPrice = true,
                    PriceInRobux = privateServerData.price,
                    UserBasePriceInRobux = u30,
                    PriceDiscountDetails = u40,
                    ProductId = privateServerData.privateServerProductId,
                    Name = a1.Name,
                    ImageUrl = getExperienceProductImageUrl(nil, a2),
                    IsFreeWithRobloxPlus = u23,
                    Creator = {
                        CreatorType = if game.CreatorType ~= Enum.CreatorType.Group then "User" else "Group",
                        CreatorTargetId = game.CreatorId,
                    },
                }
            end)):catch(function() -- Line: 320; upvalues: Promise (upval), PurchaseError (upval)
                return Promise.reject(PurchaseError.UnknownFailureNoItemName)
            end))
        end)
    end

    return (a1.getProductInfo(a2, a3)):catch(function(a1)
        -- Line: 325
        -- upvalues: Promise (upval), PurchaseError (upval)
        return Promise.reject(PurchaseError.UnknownFailureNoItemName)
    end)
end