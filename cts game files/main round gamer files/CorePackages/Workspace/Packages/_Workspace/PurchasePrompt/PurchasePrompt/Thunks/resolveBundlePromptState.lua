-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.resolveBundlePromptState
-- Decompile time: 17.27 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local SetPromptState = require(PurchasePrompt.Actions.SetPromptState)
local ErrorOccurred = require(PurchasePrompt.Actions.ErrorOccurred)
local BundleProductInfoReceived = require(PurchasePrompt.Actions.BundleProductInfoReceived)
local AccountInfoReceived = require(PurchasePrompt.Actions.AccountInfoReceived)
local BalanceInfoRecieved = require(PurchasePrompt.Actions.BalanceInfoRecieved)
local PromptNativeUpsellSuggestions = require(PurchasePrompt.Actions.PromptNativeUpsellSuggestions)
local SetPurchaseFlow = require(PurchasePrompt.Actions.SetPurchaseFlow)
local PromptState = require(PurchasePrompt.Enums.PromptState)
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)
local PurchaseFlow = require(PurchasePrompt.Enums.PurchaseFlow)

require(PurchasePrompt.Models.RobuxUpsell)

local getRobuxUpsellSuggestions = require(PurchasePrompt.Network.getRobuxUpsellSuggestions)
local Analytics = require(PurchasePrompt.Services.Analytics)
local Network = require(PurchasePrompt.Services.Network)
local getPaymentPlatform = require(PurchasePrompt.Utils.getPaymentPlatform)

require(PurchasePrompt.Utils.getPaymentFromPlatformLegacy)
require(PurchasePrompt.Utils.getHasAmazonUserAgent)

local isEligibleForRobuxUpsellPlusButton = require(PurchasePrompt.Utils.isEligibleForRobuxUpsellPlusButton)
local GetFFlagRespectBalanceInfoForBundleUpsellInStudio = require(PurchasePrompt.Flags.GetFFlagRespectBalanceInfoForBundleUpsellInStudio)
local Thunk = require(PurchasePrompt.Thunk)
local getPurchaseSurface = require(PurchasePrompt.Utils.getPurchaseSurface)

require(PurchasePrompt.Flags.GetFFlagEnableLuobuInGameUpsell)

local SetIsUserEligibleForUnifiedPurchaseFlow = require(PurchasePrompt.Actions.SetIsUserEligibleForUnifiedPurchaseFlow)
local SetPurchaseAnalyticsMetadata = require(PurchasePrompt.Actions.SetPurchaseAnalyticsMetadata)
local AppContext = require(PurchasePrompt.Utils.AppContext)
local getProductTypeFromRequestType = require(PurchasePrompt.Utils.getProductTypeFromRequestType)
local meetsBundlePrerequisites = require(PurchasePrompt.Utils.meetsBundlePrerequisites)
local FFlagEnableRestrictedBundleSaleLocationPurchasePrompt = require(PurchasePrompt.Flags.FFlagEnableRestrictedBundleSaleLocationPurchasePrompt)
local SetPostPurchaseActions = require(PurchasePrompt.Actions.SetPostPurchaseActions)
local FFlagUpdatePriceTelemetry = require(PurchasePrompt.Parent.SharedFlags).FFlagUpdatePriceTelemetry
local selectPrice = require(PurchasePrompt.Selectors.selectPrice)
local selectCartPricingOverride = require(PurchasePrompt.Selectors.selectCartPricingOverride)

require(PurchasePrompt.Parent.RobloxSubscriptionPurchaseApp)

local SetRobloxSubscriptionProducts = require(PurchasePrompt.Actions.SetRobloxSubscriptionProducts)

local function getBundlePriceFromProductInfo(a1, a2) -- Line: 53
    if a1 and a1.product ~= nil then
        if a2 and a1.product.premiumPricing ~= nil then
            return a1.product.premiumPricing.premiumPriceInRobux or 0
        end

        return a1.product.priceInRobux or 0
    end

    return 0
end

local u152 = {Analytics, Network}

return function(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 71
    -- upvalues: Thunk (val), u152 (val), Analytics (val), Network (val), BundleProductInfoReceived (val)
    -- upvalues: AccountInfoReceived (val), BalanceInfoRecieved (val), SetIsUserEligibleForUnifiedPurchaseFlow (val)
    -- upvalues: SetPurchaseAnalyticsMetadata (val), getPurchaseSurface (val), getProductTypeFromRequestType (val)
    -- upvalues: FFlagUpdatePriceTelemetry (val), selectPrice (val), SetRobloxSubscriptionProducts (val)
    -- upvalues: selectCartPricingOverride (val), meetsBundlePrerequisites (val)
    -- upvalues: FFlagEnableRestrictedBundleSaleLocationPurchasePrompt (val), AppContext (val), UserInputService (val)
    -- upvalues: PurchaseError (val), RunService (val), GetFFlagRespectBalanceInfoForBundleUpsellInStudio (val)
    -- upvalues: SetPurchaseFlow (val), PurchaseFlow (val), SetPostPurchaseActions (val), getPaymentPlatform (val)
    -- upvalues: getRobuxUpsellSuggestions (val), isEligibleForRobuxUpsellPlusButton (val)
    -- upvalues: PromptNativeUpsellSuggestions (val), ErrorOccurred (val), SetPromptState (val), PromptState (val)
    return (Thunk.new(
        script.Name,
        u152,
        function(a1, a2_2)
            -- Line: 81
            -- upvalues: Analytics (upval), Network (upval), BundleProductInfoReceived (upval), a2 (val)
            -- upvalues: AccountInfoReceived (upval), a3 (val), BalanceInfoRecieved (upval), a4 (val), a7 (val)
            -- upvalues: SetIsUserEligibleForUnifiedPurchaseFlow (upval), SetPurchaseAnalyticsMetadata (upval)
            -- upvalues: getPurchaseSurface (upval), getProductTypeFromRequestType (upval)
            -- upvalues: FFlagUpdatePriceTelemetry (upval), selectPrice (upval), a5 (ref), a8 (val)
            -- upvalues: SetRobloxSubscriptionProducts (upval), selectCartPricingOverride (upval)
            -- upvalues: meetsBundlePrerequisites (upval), a6 (val)
            -- upvalues: FFlagEnableRestrictedBundleSaleLocationPurchasePrompt (upval), AppContext (upval)
            -- upvalues: UserInputService (upval), PurchaseError (upval), RunService (upval)
            -- upvalues: GetFFlagRespectBalanceInfoForBundleUpsellInStudio (upval), SetPurchaseFlow (upval)
            -- upvalues: PurchaseFlow (upval), SetPostPurchaseActions (upval), getPaymentPlatform (upval)
            -- upvalues: getRobuxUpsellSuggestions (upval), isEligibleForRobuxUpsellPlusButton (upval)
            -- upvalues: PromptNativeUpsellSuggestions (upval), ErrorOccurred (upval), SetPromptState (upval)
            -- upvalues: PromptState (upval)
            local v1, v2, v3
            a1:getState()

            local v4 = a2_2[Analytics]
            local v5 = a2_2[Network]

            a1:dispatch((BundleProductInfoReceived(a2)))
            a1:dispatch((AccountInfoReceived(a3)))
            a1:dispatch((BalanceInfoRecieved(a4)))

            if not a7 then
                a1:dispatch((SetIsUserEligibleForUnifiedPurchaseFlow(false)))
            else
                a1:dispatch((SetIsUserEligibleForUnifiedPurchaseFlow(true)))

                v1 = a1:getState()
                a1:dispatch(
                    (SetPurchaseAnalyticsMetadata({
                        purchaseFlowUUID = v1.purchaseFlowUUID,
                        surface = getPurchaseSurface(v1.purchaseAnalyticsMetadata),
                        productType = getProductTypeFromRequestType(v1.promptRequest.requestType),
                        productId = v1.productInfo.productId,
                        productTargetId = v1.productInfo.productTargetId,
                        saleLocationUniverseId = game.GameId or 0,
                        price = if not FFlagUpdatePriceTelemetry then
                            if not v1.productInfo.price then a5 else v1.productInfo.price
                        else
                            selectPrice(v1).priceInRobux,
                        productUniverseId = v1.purchaseAnalyticsMetadata.productUniverseId,
                        userRobuxBalance = v1.accountInfo.balance,
                    }))
                )

                if a8 then
                    a1:dispatch((SetRobloxSubscriptionProducts(a8)))
                end
            end

            if a5 == nil then
                v2 = a2
                a5 = if not v2 then
                    0
                else
                    if v2.product == nil then
                        0
                    else
                        if not a3.isPremium then
                            v2.product.priceInRobux or 0
                        else
                            if v2.product.premiumPricing == nil then
                                v2.product.priceInRobux or 0
                            else
                                v2.product.premiumPricing.premiumPriceInRobux or 0
            end

            v1 = selectCartPricingOverride(a1:getState())
            local priceInRobux_2 = if v1 == nil then a5 else v1.priceInRobux
            v2, v3 = meetsBundlePrerequisites(
                a2,
                a4,
                priceInRobux_2,
                a6,
                if not FFlagEnableRestrictedBundleSaleLocationPurchasePrompt
                    or AppContext.get() ~= AppContext.Enum.IN_EXPERIENCE then
                    nil
                else
                    {universeId = game.GameId}
            )
            local v6 = a5
            local Platform = UserInputService:GetPlatform()
            local v7 = v3 == PurchaseError.NotEnoughRobux

            if RunService:IsStudio() and GetFFlagRespectBalanceInfoForBundleUpsellInStudio() and v7 then
                v7 = a4.robux < v6

                if not v2 then
                    v2 = not v7
                end
            end

            if v2 then
                return a1:dispatch((SetPromptState(PromptState.PromptPurchase)))
            end

            if not v7 then
                return a1:dispatch((ErrorOccurred(v3)))
            end

            if a7 then
                a1:dispatch((SetPurchaseFlow(PurchaseFlow.RobuxUpsellV2)))
            end

            if a7 then
                a1:dispatch(
                    (SetPostPurchaseActions({}))
                )
            end

            local v8 = v6 - a4.robux
            local isPremium_2 = a3.isPremium
            local v9 = getPaymentPlatform(Platform)
            local robux = a4.robux
            local v10 = a1:getState()

            return (getRobuxUpsellSuggestions(v6, robux, v9, isEligibleForRobuxUpsellPlusButton(v10.isUserEligibleForUnifiedPurchaseFlow, v10.robloxSubscriptionProducts, v10.productPayload, selectPrice(v10), v10.promptRequest.requestType))):andThen(
                function(a1_2) -- Line: 187; upvalues: a1 (val), PromptNativeUpsellSuggestions (upval)
                    a1:dispatch((PromptNativeUpsellSuggestions(a1_2.products, 1, a1_2.virtualItemBadgeType, a1_2.experimentVariant)))
                end,
                function() -- Line: 198; upvalues: a1 (val), ErrorOccurred (upval), PurchaseError (upval)
                    a1:dispatch((ErrorOccurred(PurchaseError.NotEnoughRobuxXbox)))
                end
            )
        end
    ))
end