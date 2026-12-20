-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.getBundleDetails
-- Decompile time: 16.21 ms

local Parent = script.Parent.Parent
local PurchaseError = require(Parent.Enums.PurchaseError)
local Promise = require(Parent.Promise)

require(Parent.Parent.LuauPolyfill)

local FFlagRefreshPriceOnRetryAfterUpsell = require(Parent.Flags.FFlagRefreshPriceOnRetryAfterUpsell)
local FFlagEnableFetchCartPricingDuringInExperience = require(Parent.Parent.SharedFlags).FFlagEnableFetchCartPricingDuringInExperience
local getCatalogItemDetails = require(Parent.Network.getCatalogItemDetails)
local getResellers = require(Parent.Network.getResellers)
local resolveRefreshedExpectedPrice = require(Parent.Utils.resolveRefreshedExpectedPrice)
local FFlagFixTimedOptionRefresh = require(Parent.Flags.FFlagFixTimedOptionRefresh)
local resolveRefreshedProductInfo = require(Parent.Utils.resolveRefreshedProductInfo)

local function convertDiscountInfoToPriceDiscountDetails(a1) -- Line: 26
    if a1 and type(a1.discounts) == "table" then
        local v1 = {}

        for i, v in ipairs(a1.discounts) do
            table.insert(
                v1,
                {
                    Type = v.discountCampaign,
                    AmountInRobux = v.robuxDiscountAmount,
                    Percent = v.robuxDiscountPercentage,
                }
            )
        end

        return v1
    end

    return nil
end

local function normalizeBundleFields(a1) -- Line: 41; upvalues: convertDiscountInfoToPriceDiscountDetails (val)
    if not a1.UserBasePriceInRobux then
        local discountInformation = a1.discountInformation
        local BasePriceInRobux = a1.BasePriceInRobux
            or (if not discountInformation then nil else discountInformation.originalPrice)
                or a1.PriceInRobux
                    or (if not a1.product then nil else a1.product.priceInRobux) or 0
        a1.UserBasePriceInRobux = BasePriceInRobux
    end

    if not a1.PriceDiscountDetails and a1.discountInformation then
        a1.PriceDiscountDetails = convertDiscountInfoToPriceDiscountDetails(a1.discountInformation)
    end

    return a1
end

return function(a1, a2, a3, a4)
    -- Line: 58
    -- upvalues: FFlagEnableFetchCartPricingDuringInExperience (val), normalizeBundleFields (val), Promise (val)
    -- upvalues: PurchaseError (val), FFlagRefreshPriceOnRetryAfterUpsell (val), getCatalogItemDetails (val)
    -- upvalues: getResellers (val), FFlagFixTimedOptionRefresh (val), resolveRefreshedProductInfo (val)
    -- upvalues: resolveRefreshedExpectedPrice (val)
    -- types: a3: table?, a4: function?
    local v1 = ((a1.getBundleDetails(a2)):andThen(function(a1)
        -- Line: 66
        -- upvalues: FFlagEnableFetchCartPricingDuringInExperience (upval), a4 (val), normalizeBundleFields (upval)
        -- upvalues: Promise (upval)
        if FFlagEnableFetchCartPricingDuringInExperience
            and a1.collectibleItemDetail
            and a1.collectibleItemDetail.collectibleItemId
            and a4 then
            return ((a4(a1.collectibleItemDetail.collectibleItemId)):andThen(function()
                -- Line: 74
                -- upvalues: normalizeBundleFields (upval), a1 (val)
                return (normalizeBundleFields(a1))
            end)):catch(function() -- Line: 77; upvalues: normalizeBundleFields (upval), a1 (val)
                return (normalizeBundleFields(a1))
            end)
        end

        return Promise.resolve((normalizeBundleFields(a1)))
    end)):catch(function(a1) -- Line: 83; upvalues: Promise (upval), PurchaseError (upval)
        return Promise.reject(PurchaseError.UnknownFailure)
    end)

    if FFlagRefreshPriceOnRetryAfterUpsell and a3 then
        local collectibleItemId = a3.collectibleItemId
        local collectibleItemInstanceId = a3.collectibleItemInstanceId
        local all = Promise.all
        local v2 = {
            catalogItemDetails = (getCatalogItemDetails(a1, a2, "bundle")):catch(function() -- Line: 96
                return nil
            end),
        }
        local v3 = if not collectibleItemInstanceId
            or collectibleItemInstanceId == "" or not collectibleItemId or collectibleItemId == "" then
            Promise.resolve(nil)
        else
            (getResellers(a1, collectibleItemId, 10)):catch(function() -- Line: 103
                return nil
            end)
        v2.resellersData = v3
        local v4 = (all(v2)):andThen(function(a1)
            -- Line: 107
            -- upvalues: FFlagFixTimedOptionRefresh (upval), resolveRefreshedProductInfo (upval)
            -- upvalues: collectibleItemInstanceId (val), a3 (val), resolveRefreshedExpectedPrice (upval)
            if FFlagFixTimedOptionRefresh then
                return resolveRefreshedProductInfo(a1.catalogItemDetails, a1.resellersData, collectibleItemInstanceId, a3.timedOptionDays)
            end

            return (resolveRefreshedExpectedPrice(a1.catalogItemDetails, a1.resellersData, collectibleItemInstanceId, a3.timedOptionDays))
        end)

        return (Promise.all({bundleDetails = v1, refreshedExpectedPrice = v4})):andThen(function(a1)
            -- Line: 127
            -- upvalues: FFlagFixTimedOptionRefresh (upval)
            local bundleDetails = a1.bundleDetails

            if not FFlagFixTimedOptionRefresh then
                bundleDetails.refreshedExpectedPrice = a1.refreshedExpectedPrice
                return bundleDetails
            end

            local refreshedExpectedPrice = a1.refreshedExpectedPrice

            if refreshedExpectedPrice == nil then
                return bundleDetails
            end

            for k, v in pairs(refreshedExpectedPrice) do
                bundleDetails[k] = v
            end

            return bundleDetails
        end)
    end

    return v1
end