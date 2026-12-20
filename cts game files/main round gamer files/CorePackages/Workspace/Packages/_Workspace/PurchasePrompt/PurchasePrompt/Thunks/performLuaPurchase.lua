-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.performLuaPurchase
-- Decompile time: 24.01 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local Parent = PurchasePrompt.Parent
local IAPExperience = require(Parent.IAPExperience)
local isEconomicRestrictionResponse = IAPExperience.Utility.isEconomicRestrictionResponse
local ErrorOccurred = require(PurchasePrompt.Actions.ErrorOccurred)
local SetEconomicRestrictionError = require(PurchasePrompt.Actions.SetEconomicRestrictionError)
local VIPServerCreated = require(PurchasePrompt.Actions.VIPServerCreated)
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)
local Network = require(PurchasePrompt.Services.Network)
local Analytics = require(PurchasePrompt.Services.Analytics)
local Thunk = require(PurchasePrompt.Thunk)
local Promise = require(PurchasePrompt.Promise)
local Constants = require(PurchasePrompt.Misc.Constants)

require(PurchasePrompt.types)

local ProductTypeEnum = require(PurchasePrompt.types).ProductTypeEnum
local completePurchase = require(script.Parent.completePurchase)
local handlePriceChangedError = require(PurchasePrompt.Utils.handlePriceChangedError)
local performDevProductEdpPurchase = require(PurchasePrompt.Network.performDevProductEdpPurchase)
local performExperiencePurchase = require(PurchasePrompt.Network.performExperiencePurchase)
local performLookPurchase = require(PurchasePrompt.Network.performLookPurchase)
local performDeveloperSubscriptionRobuxPurchase = require(PurchasePrompt.Network.performDeveloperSubscriptionRobuxPurchase)
local performDeveloperSubscriptionFiatPurchase = require(PurchasePrompt.Network.performDeveloperSubscriptionFiatPurchase)
local performVIPServerPurchase = require(PurchasePrompt.Network.performVIPServerPurchase)
local deriveSelectedOfferIdsFromCartPricing = require(PurchasePrompt.Utils.deriveSelectedOfferIdsFromCartPricing)
local applyCartPricingOffersToLineItems = require(PurchasePrompt.Utils.applyCartPricingOffersToLineItems)
local selectProductPrice = require(PurchasePrompt.Selectors.selectProductPrice)
local FFlagEnableUnifiedPurchaseFlowForDevSubs = require(Parent.SharedFlags).FFlagEnableUnifiedPurchaseFlowForDevSubs
local FFlagPurchasePromptFetchCartPricingForLooks = require(Parent.SharedFlags).FFlagPurchasePromptFetchCartPricingForLooks
local FFlagEnablePriceChangedErrorHandling = require(PurchasePrompt.Flags.FFlagEnablePriceChangedErrorHandling)
local FFlagEnableRequestLocationTypeForSduiPurchase = require(PurchasePrompt.Flags.FFlagEnableRequestLocationTypeForSduiPurchase)
local FFlagSendIdempotencyKeyForEdpDevProductPurchase = require(PurchasePrompt.Flags.FFlagSendIdempotencyKeyForEdpDevProductPurchase)
local FFlagEnableSearchGameItemOwnershipUpdate = require(Parent.SharedFlags).FFlagEnableSearchGameItemOwnershipUpdate
local FFlagEnableEdpPreviewPurchaseSurface = (require(Parent.SharedFlags)).FFlagEnableEdpPreviewPurchaseSurface
local FFlagEnableExperienceStoreRequestLocationType = require(PurchasePrompt.Flags.FFlagEnableExperienceStoreRequestLocationType)
local FFlagEnableCampaignGameItemPurchaseLocation = require(Parent.SharedFlags).FFlagEnableCampaignGameItemPurchaseLocation
local FFlagAppIaHomeCampaignSubTab = require(Parent.SharedFlags).FFlagAppIaHomeCampaignSubTab
local FFlagEnableGameItemDetailsSdui = require(Parent.SharedFlags).FFlagEnableGameItemDetailsSdui
local FFlagLuaAppsEnablePromptVIPServerPurchase = require(Parent.SharedFlags).FFlagLuaAppsEnablePromptVIPServerPurchase
local RobloxTranslator = require(Parent.RobloxTranslator)
local ProductPurchaseSurface = require(Parent.PurchasePromptLite).Enums.ProductPurchaseSurface
local u163 = {[ProductPurchaseSurface.EDP] = "ExperienceDetailPage"}
local v1 = if not FFlagEnableEdpPreviewPurchaseSurface then nil else "ExperienceDetailPagePreview"
u163[ProductPurchaseSurface.EDPPreview] = v1
v1 = if not FFlagEnableExperienceStoreRequestLocationType then "ExperienceDetailPage" else "ExperienceStore"
u163[ProductPurchaseSurface.ExperienceStore] = v1
u163[ProductPurchaseSurface.HomePageGameItemShop] = "HomePageGameItemShop"
v1 = if not FFlagEnableSearchGameItemOwnershipUpdate then nil else "SearchPageGameItemShop"
u163[ProductPurchaseSurface.SearchPageGameItemShop] = v1
v1 = if not FFlagEnableCampaignGameItemPurchaseLocation then
    if not FFlagAppIaHomeCampaignSubTab then nil else "HomePageGameItemShop"
else
    "CampaignPageGameItemShop"
u163[ProductPurchaseSurface.CampaignPageGameItemShop] = v1
v1 = if not FFlagEnableGameItemDetailsSdui then nil else "GameItemDetailsPage"
u163[ProductPurchaseSurface.GameItemDetailsPage] = v1

local function decodePurchasePayload(a1) -- Line: 86; upvalues: HttpService (val); types: a1: string?
    if type(a1) == "string" and a1 ~= "" then
        local success, err = pcall(HttpService.JSONDecode, HttpService, a1)

        if success and type(err) == "table" and type(err.surface) == "table" then
            return err
        end

        return nil
    end

    return nil
end

local parseEconomicRestrictionsFailureReason = IAPExperience.Utility.parseEconomicRestrictionsFailureReason
local parseEconomicRestrictionsExpirationTimeInMinutes = IAPExperience.Utility.parseEconomicRestrictionsExpirationTimeInMinutes
local u231 = {Network, Analytics}

local function handleGenericPurchaseError(a1, a2, a3)
    -- Line: 108
    -- upvalues: isEconomicRestrictionResponse (val), parseEconomicRestrictionsFailureReason (val)
    -- upvalues: parseEconomicRestrictionsExpirationTimeInMinutes (val), SetEconomicRestrictionError (val)
    -- upvalues: ErrorOccurred (val), PurchaseError (val), handlePriceChangedError (val)
    -- types: a3: string?
    if isEconomicRestrictionResponse(a2) then
        a1:dispatch((SetEconomicRestrictionError(parseEconomicRestrictionsFailureReason(a2), (parseEconomicRestrictionsExpirationTimeInMinutes(a2)))))
        a1:dispatch((ErrorOccurred(PurchaseError.EconomicRestriction)))

        return
    end

    if handlePriceChangedError(a1, a2, a3) then
        return
    end

    if PurchaseError.isMember(a2) then
        a1:dispatch((ErrorOccurred(a2)))
        return
    end

    a1:dispatch((ErrorOccurred(PurchaseError.UnknownFailure)))
end

return function()
    -- Line: 129
    -- upvalues: Thunk (val), u231 (val), Network (val), Analytics (val), Constants (val)
    -- upvalues: FFlagSendIdempotencyKeyForEdpDevProductPurchase (val)
    -- upvalues: FFlagEnableRequestLocationTypeForSduiPurchase (val), u163 (val), HttpService (val)
    -- upvalues: performDevProductEdpPurchase (val), completePurchase (val), Promise (val)
    -- upvalues: handleGenericPurchaseError (val), FFlagEnablePriceChangedErrorHandling (val), ProductTypeEnum (val)
    -- upvalues: performExperiencePurchase (val), FFlagPurchasePromptFetchCartPricingForLooks (val)
    -- upvalues: selectProductPrice (val), deriveSelectedOfferIdsFromCartPricing (val)
    -- upvalues: applyCartPricingOffersToLineItems (val), performLookPurchase (val)
    -- upvalues: FFlagEnableUnifiedPurchaseFlowForDevSubs (val), performDeveloperSubscriptionRobuxPurchase (val)
    -- upvalues: performDeveloperSubscriptionFiatPurchase (val), FFlagLuaAppsEnablePromptVIPServerPurchase (val)
    -- upvalues: RobloxTranslator (val), Players (val), performVIPServerPurchase (val), VIPServerCreated (val)
    return Thunk.new(
        script.Name,
        u231,
        function(a1, a2)
            -- Line: 130
            -- upvalues: Network (upval), Analytics (upval), Constants (upval)
            -- upvalues: FFlagSendIdempotencyKeyForEdpDevProductPurchase (upval)
            -- upvalues: FFlagEnableRequestLocationTypeForSduiPurchase (upval), u163 (upval), HttpService (upval)
            -- upvalues: performDevProductEdpPurchase (upval), completePurchase (upval), Promise (upval)
            -- upvalues: handleGenericPurchaseError (upval), FFlagEnablePriceChangedErrorHandling (upval)
            -- upvalues: ProductTypeEnum (upval), performExperiencePurchase (upval)
            -- upvalues: FFlagPurchasePromptFetchCartPricingForLooks (upval), selectProductPrice (upval)
            -- upvalues: deriveSelectedOfferIdsFromCartPricing (upval), applyCartPricingOffersToLineItems (upval)
            -- upvalues: performLookPurchase (upval), FFlagEnableUnifiedPurchaseFlowForDevSubs (upval)
            -- upvalues: performDeveloperSubscriptionRobuxPurchase (upval)
            -- upvalues: performDeveloperSubscriptionFiatPurchase (upval)
            -- upvalues: FFlagLuaAppsEnablePromptVIPServerPurchase (upval), RobloxTranslator (upval), Players (upval)
            -- upvalues: performVIPServerPurchase (upval), VIPServerCreated (upval)
            local v1, v2
            local v3 = a2[Network]
            local u5 = a2[Analytics]
            local v4 = a1:getState()
            local productInfo = v4.productInfo
            local price = productInfo.price
            local productId = productInfo.productId
            local promptRequest = v4.promptRequest
            local id = v4.promptRequest.id
            local productPayload = v4.productPayload

            if productPayload.kind == "Product" then
                v1 = {
                    expectedCurrency = Constants.Currency.Robux,
                    expectedPrice = price,
                    saleLocationId = productPayload.universeId,
                }

                if FFlagSendIdempotencyKeyForEdpDevProductPurchase then
                    v1.idempotencyKey = promptRequest.idempotencyKey
                end

                if FFlagEnableRequestLocationTypeForSduiPurchase then
                    local purchaseAnalyticsMetadata = v4.purchaseAnalyticsMetadata
                        and v4.purchaseAnalyticsMetadata.surface
                    v1.requestLocationType = not (purchaseAnalyticsMetadata == nil)
                        and u163[purchaseAnalyticsMetadata]
                        or ""
                end

                local purchasePayload = productPayload.purchasePayload

                if type(purchasePayload) ~= "string" then
                    v2 = nil
                elseif purchasePayload ~= "" then
                    local v5 = HttpService
                    local success, err = pcall(HttpService.JSONDecode, v5, purchasePayload)
                    v2 = if not success or type(err) ~= "table" then
                        nil
                    else
                        if type(err.surface) == "table" then err else nil
                else
                    v2 = nil
                end

                v1.purchasePayload = v2

                return ((performDevProductEdpPurchase(v3, productId, v1)):andThen(function(a1_2)
                    -- Line: 179
                    -- upvalues: a1 (val), completePurchase (upval), u5 (val), id (val), Promise (upval)
                    a1:dispatch((completePurchase(a1_2)))
                    u5.signalPurchaseSuccess(id, Enum.InfoType.Product, nil, a1_2)

                    return Promise.resolve(a1_2)
                end)):catch(function(a1_2)
                    -- Line: 186
                    -- upvalues: handleGenericPurchaseError (upval), a1 (val)
                    -- upvalues: FFlagEnablePriceChangedErrorHandling (upval), productPayload (val)
                    handleGenericPurchaseError(a1, a1_2, if not FFlagEnablePriceChangedErrorHandling then nil else productPayload.kind)
                end)
            end

            if productPayload.kind == ProductTypeEnum.Experience then
                v1 = {
                    expectedCurrency = Constants.Currency.Robux,
                    expectedPrice = price,
                    sellerId = productInfo.sellerId,
                }
                return ((performExperiencePurchase(v3, productId, v1)):andThen(function(a1_2)
                    -- Line: 200
                    -- upvalues: a1 (val), completePurchase (upval), Promise (upval)
                    a1:dispatch((completePurchase(a1_2)))
                    return Promise.resolve(a1_2)
                end)):catch(function(a1_2)
                    -- Line: 205
                    -- upvalues: handleGenericPurchaseError (upval), a1 (val)
                    -- upvalues: FFlagEnablePriceChangedErrorHandling (upval), productPayload (val)
                    handleGenericPurchaseError(a1, a1_2, if not FFlagEnablePriceChangedErrorHandling then nil else productPayload.kind)
                end)
            end

            if productPayload.kind == ProductTypeEnum.Look then
                local expectedPrice = productPayload.expectedPrice
                v2 = nil
                local bulkPurchaseLineItems = nil

                if FFlagPurchasePromptFetchCartPricingForLooks then
                    bulkPurchaseLineItems = productPayload.bulkPurchaseLineItems
                    local cartPricing = v4.cartPricing
                    local response = cartPricing and cartPricing.response

                    if response == nil then
                        v2 = {}
                    else
                        expectedPrice = selectProductPrice(v4) or expectedPrice
                        v2 = deriveSelectedOfferIdsFromCartPricing(response)

                        if bulkPurchaseLineItems ~= nil then
                            bulkPurchaseLineItems = applyCartPricingOffersToLineItems(bulkPurchaseLineItems, response, v2)
                        end
                    end
                end

                local v6 = {
                    lookId = productPayload.id,
                    idempotencyKey = HttpService:GenerateGUID(false),
                    expectedPrice = expectedPrice,
                    salesLocationId = productPayload.salesLocationId,
                    excludedAssets = productPayload.excludedAssetIds,
                    excludedBundles = productPayload.excludedBundleIds,
                    timedOptions = productPayload.timedOptions,
                    selectedOfferIds = v2,
                    bulkPurchaseLineItems = if not FFlagPurchasePromptFetchCartPricingForLooks then nil else bulkPurchaseLineItems,
                }

                return ((performLookPurchase(v3, productPayload.id, v6)):andThen(function(a1_2)
                    -- Line: 261
                    -- upvalues: a1 (val), completePurchase (upval), Promise (upval)
                    a1:dispatch((completePurchase(a1_2)))
                    return Promise.resolve(a1_2)
                end)):catch(function(a1_2)
                    -- Line: 266
                    -- upvalues: handleGenericPurchaseError (upval), a1 (val)
                    -- upvalues: FFlagEnablePriceChangedErrorHandling (upval), productPayload (val)
                    handleGenericPurchaseError(a1, a1_2, if not FFlagEnablePriceChangedErrorHandling then nil else productPayload.kind)
                end)
            end

            if FFlagEnableUnifiedPurchaseFlowForDevSubs
                and productPayload.kind == ProductTypeEnum.DeveloperSubscription then
                local subscriptionId = productPayload.subscriptionId

                if not productPayload.isSubscriptionInRobux then
                    v2 = performDeveloperSubscriptionFiatPurchase(v3, subscriptionId)
                else
                    local expectedPrice_2 = productPayload.expectedPrice
                    v2 = performDeveloperSubscriptionRobuxPurchase(v3, subscriptionId, expectedPrice_2)
                end

                return (v2:andThen(function()
                    -- Line: 289
                    -- upvalues: a1 (val), completePurchase (upval), Promise (upval)
                    a1:dispatch((completePurchase()))
                    return Promise.resolve()
                end)):catch(function(a1_2)
                    -- Line: 293
                    -- upvalues: handleGenericPurchaseError (upval), a1 (val)
                    -- upvalues: FFlagEnablePriceChangedErrorHandling (upval), productPayload (val)
                    handleGenericPurchaseError(a1, a1_2, if not FFlagEnablePriceChangedErrorHandling then nil else productPayload.kind)
                end)
            end

            if FFlagLuaAppsEnablePromptVIPServerPurchase
                and productPayload.kind == ProductTypeEnum.VIPServer then
                local u251 = {}
                u251.name = RobloxTranslator:FormatByKey(
                    "Feature.PrivateServers.Label.OwnersServer",
                    {displayName = Players.LocalPlayer.DisplayName}
                )
                u251.expectedPrice = price
                u251.idempotencyKey = promptRequest.idempotencyKey

                return ((performVIPServerPurchase(v3, productPayload.universeId, u251)):andThen(function(a1_2)
                    -- Line: 311
                    -- upvalues: u251 (val), a1 (val), VIPServerCreated (upval), completePurchase (upval)
                    -- upvalues: Promise (upval)
                    local name_2 = if type(a1_2.name) ~= "string" then
                        u251.name
                    else
                        a1_2.name
                    local accessCode_2 = if type(a1_2.accessCode) ~= "string" then
                        nil
                    else
                        a1_2.accessCode

                    a1:dispatch((VIPServerCreated(a1_2.vipServerId, name_2, accessCode_2)))
                    a1:dispatch((completePurchase(a1_2)))

                    return Promise.resolve(a1_2)
                end)):catch(function(a1_2)
                    -- Line: 319
                    -- upvalues: handleGenericPurchaseError (upval), a1 (val)
                    -- upvalues: FFlagEnablePriceChangedErrorHandling (upval), productPayload (val)
                    handleGenericPurchaseError(a1, a1_2, if not FFlagEnablePriceChangedErrorHandling then nil else productPayload.kind)
                end)
            end
        end
    )
end