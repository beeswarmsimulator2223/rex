-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.performLookPurchase
-- Decompile time: 8.73 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)
local Http = require(Parent.Http)
local Promise = require(PurchasePrompt.Promise)

require(PurchasePrompt.Enums.ItemType)

local IAPExperience = require(Parent.IAPExperience)
local Logging = require(Parent.AppCommonLib).Logging
local PerformFetch = Http.PerformFetch
local isEconomicRestrictionResponse = IAPExperience.Utility.isEconomicRestrictionResponse

require(PurchasePrompt.types)
require(Parent.AvatarExperienceCommon.PurchaseItemsTypes)

local Constants = require(PurchasePrompt.Misc.Constants)
local FFlagPurchasePromptFetchCartPricingForLooks = (require(PurchasePrompt.Parent.SharedFlags)).FFlagPurchasePromptFetchCartPricingForLooks
local FFlagMomentsAvatarRecommendationActions = (require(PurchasePrompt.Parent.SharedFlags)).FFlagMomentsAvatarRecommendationActions

if not FFlagPurchasePromptFetchCartPricingForLooks then
    return function(a1, a2, a3)
        -- Line: 130
        -- upvalues: Logging (val), Promise (val), PurchaseError (val), isEconomicRestrictionResponse (val)
        -- types: a2: string
        return (a1.performLookPurchase(a2, a3)):andThen(
            function(a1)
                -- Line: 131
                -- upvalues: Logging (upval), Promise (upval), PurchaseError (upval)
                -- upvalues: isEconomicRestrictionResponse (upval)
                if type(a1) ~= "table" then
                    Logging.warn("Response from performLookPurchase is malformed!")
                    return Promise.reject(PurchaseError.UnknownFailure)
                end

                if isEconomicRestrictionResponse(a1) then
                    return Promise.reject(a1)
                end

                if a1.purchaseLookStatus ~= "Success" and a1.purchaseLookStatus ~= "PartialSuccess" then
                    return Promise.reject(PurchaseError.UnknownFailure)
                end

                return Promise.resolve(a1)
            end,
            function(a1) -- Line: 149; upvalues: Promise (upval)
                return Promise.reject(a1)
            end
        )
    end
end

local function toLegacyLookPurchaseResult(a1, a2)
    -- Line: 34
    -- upvalues: Constants (val), FFlagMomentsAvatarRecommendationActions (val)
    -- types: a2: table
    local _ipairs_2, lineItems, v1, v2, v3
    local v4 = {}
    local v5 = {}
    local v6 = 0
    local v7 = 0
    local _ipairs = ipairs
    local fulfillmentGroups = a1.fulfillmentGroups or {}
    local v8 = a1

    for i, v in _ipairs(fulfillmentGroups) do
        _ipairs_2 = ipairs
        lineItems = v.lineItems or {}

        for i2, i3 in _ipairs_2(lineItems) do
            v2 = v1[i3.collectibleProductId]

            if v2 ~= nil then
                v3 = if i3.status ~= "SUCCEEDED" then "Failure" else "Success"
                v7 = v7 + 1

                if v3 == "Success" then
                    v6 = v6 + 1
                end

                if v2.itemType ~= Constants.ProductType.Asset then
                    v5[v2.itemId] = v3
                else
                    v4[v2.itemId] = v3
                end
            end
        end
    end

    local v9 = {
        purchaseLookStatus = if not (v7 > 0) then
            if not (v6 > 0) then "Failure" else "PartialSuccess"
        else
            if v6 ~= v7 then if not (v6 > 0) then "Failure" else "PartialSuccess" else "Success",
        assetPurchaseStatus = v4,
        bundlePurchaseStatus = v5,
    }
    v9.robuxSpent = if not FFlagMomentsAvatarRecommendationActions then
        nil
    else
        if v8.receipt == nil then nil else v8.receipt.totalSpentRobux

    return v9
end

return function(a1, a2, a3)
    -- Line: 82
    -- upvalues: Promise (val), PurchaseError (val), Logging (val), isEconomicRestrictionResponse (val)
    -- upvalues: toLegacyLookPurchaseResult (val)
    -- types: a2: string
    local v1
    local u74 = {}
    local v2 = {}
    local _ipairs = ipairs
    local bulkPurchaseLineItems = a3.bulkPurchaseLineItems or {}
    local v3, v4, v5 = a1, a2, a3

    for i, v in _ipairs(bulkPurchaseLineItems) do
        u74[v.collectibleProductId] = v
        v1 = {
            collectibleProductId = v.collectibleProductId,
            collectibleItemId = v.collectibleItemId,
            agreedPriceRobux = v.agreedPriceRobux,
        }
        v1.rentalOption = if not v.rentalDays or not (0 < v.rentalDays) then
            nil
        else
            {durationDays = v.rentalDays}
        v1.offerIds = v.offerIds

        table.insert(v2, v1)
    end

    if #v2 == 0 then
        return Promise.reject(PurchaseError.UnknownFailure)
    end

    return (v3.performLookPurchaseBulkPurchase(v4, v5.idempotencyKey, v2)):andThen(
        function(a1)
            -- Line: 104
            -- upvalues: Logging (upval), Promise (upval), PurchaseError (upval), isEconomicRestrictionResponse (upval)
            -- upvalues: toLegacyLookPurchaseResult (upval), u74 (val)
            if type(a1) ~= "table" then
                Logging.warn("Response from performLookPurchase is malformed!")
                return Promise.reject(PurchaseError.UnknownFailure)
            end

            if isEconomicRestrictionResponse(a1) then
                return Promise.reject(a1)
            end

            local v1 = toLegacyLookPurchaseResult(a1, u74)

            if v1.purchaseLookStatus ~= "Success" and v1.purchaseLookStatus ~= "PartialSuccess" then
                return Promise.reject(PurchaseError.UnknownFailure)
            end

            return Promise.resolve(v1)
        end,
        function(a1) -- Line: 123; upvalues: Promise (upval)
            return Promise.reject(a1)
        end
    )
end