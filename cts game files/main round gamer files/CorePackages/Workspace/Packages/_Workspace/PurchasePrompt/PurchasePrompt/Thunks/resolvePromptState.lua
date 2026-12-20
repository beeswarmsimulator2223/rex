-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.resolvePromptState
-- Decompile time: 28.10 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local UserInputService = game:GetService("UserInputService")
local SetPurchaseFlow = require(PurchasePrompt.Actions.SetPurchaseFlow)
local SetPromptState = require(PurchasePrompt.Actions.SetPromptState)
local ProductInfoReceived = require(PurchasePrompt.Actions.ProductInfoReceived)
local AccountInfoReceived = require(PurchasePrompt.Actions.AccountInfoReceived)
local BalanceInfoRecieved = require(PurchasePrompt.Actions.BalanceInfoRecieved)
local PromptNativeUpsellSuggestions = require(PurchasePrompt.Actions.PromptNativeUpsellSuggestions)
local ErrorOccurred = require(PurchasePrompt.Actions.ErrorOccurred)
local CompleteRequest = require(PurchasePrompt.Actions.CompleteRequest)
local PurchaseFlow = require(PurchasePrompt.Enums.PurchaseFlow)
local PromptState = require(PurchasePrompt.Enums.PromptState)
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)
local PaymentPlatform = require(PurchasePrompt.Enums.PaymentPlatform)
local RequestType = require(PurchasePrompt.Enums.RequestType)

require(PurchasePrompt.Models.RobuxUpsell)

local getRobuxUpsellSuggestions = require(PurchasePrompt.Network.getRobuxUpsellSuggestions)
local ABTest = require(PurchasePrompt.Services.ABTest)
local Analytics = require(PurchasePrompt.Services.Analytics)
local ExternalSettings = require(PurchasePrompt.Services.ExternalSettings)
local Network = require(PurchasePrompt.Services.Network)
local Counter = require(PurchasePrompt.Enums.Counter)
local sendCounter = require(PurchasePrompt.Thunks.sendCounter)
local completeRequest = require(PurchasePrompt.Thunks.completeRequest)
local meetsPrerequisites = require(PurchasePrompt.Utils.meetsPrerequisites)
local isEligibleForRobuxUpsellPlusButton = require(PurchasePrompt.Utils.isEligibleForRobuxUpsellPlusButton)
local getPlayerProductInfoPrice = require(PurchasePrompt.Utils.getPlayerProductInfoPrice)
local getPaymentPlatform = require(PurchasePrompt.Utils.getPaymentPlatform)

require(PurchasePrompt.Utils.getPaymentFromPlatformLegacy)
require(PurchasePrompt.Utils.getHasAmazonUserAgent)

local hasPendingRequest = require(PurchasePrompt.Utils.hasPendingRequest)
local SetPurchaseAnalyticsMetadata = require(PurchasePrompt.Actions.SetPurchaseAnalyticsMetadata)
local getPurchaseSurface = require(PurchasePrompt.Utils.getPurchaseSurface)
local Thunk = require(PurchasePrompt.Thunk)
local getProductTypeFromRequestType = require(PurchasePrompt.Utils.getProductTypeFromRequestType)

require(PurchasePrompt.Flags.GetFFlagEnableLuobuInGameUpsell)

local GetFStringLargerRobuxUpsellIxpLayer = require(Parent.SharedFlags).GetFStringLargerRobuxUpsellIxpLayer
local LargerRobuxUpsellTest = require(PurchasePrompt.Flags.LargerRobuxUpsellTest)
local SetIsUserEligibleForUnifiedPurchaseFlow = require(PurchasePrompt.Actions.SetIsUserEligibleForUnifiedPurchaseFlow)
local SetPostPurchaseActions = require(PurchasePrompt.Actions.SetPostPurchaseActions)
local FFlagUpdatePriceTelemetry = require(Parent.SharedFlags).FFlagUpdatePriceTelemetry
local selectPrice = require(PurchasePrompt.Selectors.selectPrice)

require(Parent.RobloxSubscriptionPurchaseApp)

local SetRobloxSubscriptionProducts = require(PurchasePrompt.Actions.SetRobloxSubscriptionProducts)
local selectCartPricingOverride = require(PurchasePrompt.Selectors.selectCartPricingOverride)
local u181 = {ABTest, Analytics, ExternalSettings, Network}
local FFlagEnableUpsellSuggestionsAnalyticsId = (require(Parent.SharedFlags)).FFlagEnableUpsellSuggestionsAnalyticsId

local function handleSuccessfulUpsellSuggestions(a1, a2)
    -- Line: 67
    -- upvalues: hasPendingRequest (val), PromptNativeUpsellSuggestions (val), sendCounter (val), Counter (val)
    if not hasPendingRequest(a1:getState()) then
        return
    end

    a1:dispatch((PromptNativeUpsellSuggestions(a2.products, 1, a2.virtualItemBadgeType, a2.experimentVariant)))
    a1:dispatch((sendCounter(Counter.UpsellModalShown)))
end

local function handleFailedUpsellProduct(a1, a2)
    -- Line: 84
    -- upvalues: hasPendingRequest (val), PurchaseFlow (val), SetPromptState (val), PromptState (val), sendCounter (val)
    -- upvalues: Counter (val), ErrorOccurred (val), PurchaseError (val)
    if not hasPendingRequest(a1:getState()) then
        return
    end

    if a1:getState().purchaseFlow == PurchaseFlow.LargeRobuxUpsell then
        a1:dispatch((SetPromptState(PromptState.LargeRobuxUpsell)))
        a1:dispatch((sendCounter(Counter.UpsellModalShown)))

        return
    end

    a1:dispatch((ErrorOccurred(PurchaseError.NotEnoughRobuxXbox)))
    a1:dispatch((sendCounter(Counter.UpsellGenericModalShown)))
end

return function(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 100
    -- upvalues: Thunk (val), u181 (val), ABTest (val), Analytics (val), ExternalSettings (val), Network (val)
    -- upvalues: ProductInfoReceived (val), AccountInfoReceived (val), BalanceInfoRecieved (val)
    -- upvalues: SetIsUserEligibleForUnifiedPurchaseFlow (val), SetPurchaseAnalyticsMetadata (val)
    -- upvalues: getPurchaseSurface (val), getProductTypeFromRequestType (val), FFlagUpdatePriceTelemetry (val)
    -- upvalues: selectPrice (val), SetRobloxSubscriptionProducts (val), meetsPrerequisites (val), PurchaseError (val)
    -- upvalues: CompleteRequest (val), ErrorOccurred (val), getPlayerProductInfoPrice (val), UserInputService (val)
    -- upvalues: selectCartPricingOverride (val), getPaymentPlatform (val), PaymentPlatform (val), SetPurchaseFlow (val)
    -- upvalues: PurchaseFlow (val), SetPostPurchaseActions (val), LargerRobuxUpsellTest (val)
    -- upvalues: GetFStringLargerRobuxUpsellIxpLayer (val), FFlagEnableUpsellSuggestionsAnalyticsId (val)
    -- upvalues: getRobuxUpsellSuggestions (val), isEligibleForRobuxUpsellPlusButton (val)
    -- upvalues: handleSuccessfulUpsellSuggestions (val), handleFailedUpsellProduct (val), RequestType (val)
    -- upvalues: completeRequest (val), SetPromptState (val), PromptState (val)
    return Thunk.new(
        script.Name,
        u181,
        function(a1_2, a2_2)
            -- Line: 110
            -- upvalues: ABTest (upval), Analytics (upval), ExternalSettings (upval), Network (upval)
            -- upvalues: ProductInfoReceived (upval), a1 (val), AccountInfoReceived (upval), a2 (val)
            -- upvalues: BalanceInfoRecieved (upval), a3 (val), a7 (val)
            -- upvalues: SetIsUserEligibleForUnifiedPurchaseFlow (upval), SetPurchaseAnalyticsMetadata (upval)
            -- upvalues: getPurchaseSurface (upval), getProductTypeFromRequestType (upval)
            -- upvalues: FFlagUpdatePriceTelemetry (upval), selectPrice (upval), a6 (val), a8 (val)
            -- upvalues: SetRobloxSubscriptionProducts (upval), a5 (val), meetsPrerequisites (upval), a4 (val)
            -- upvalues: PurchaseError (upval), CompleteRequest (upval), ErrorOccurred (upval)
            -- upvalues: getPlayerProductInfoPrice (upval), UserInputService (upval), selectCartPricingOverride (upval)
            -- upvalues: getPaymentPlatform (upval), PaymentPlatform (upval), SetPurchaseFlow (upval)
            -- upvalues: PurchaseFlow (upval), SetPostPurchaseActions (upval), LargerRobuxUpsellTest (upval)
            -- upvalues: GetFStringLargerRobuxUpsellIxpLayer (upval), FFlagEnableUpsellSuggestionsAnalyticsId (upval)
            -- upvalues: getRobuxUpsellSuggestions (upval), isEligibleForRobuxUpsellPlusButton (upval)
            -- upvalues: handleSuccessfulUpsellSuggestions (upval), handleFailedUpsellProduct (upval)
            -- upvalues: RequestType (upval), completeRequest (upval), SetPromptState (upval), PromptState (upval)
            local v1
            local u4 = a1_2:getState()
            local v2 = a2_2[ABTest]
            local v3 = a2_2[Analytics]
            local v4 = a2_2[ExternalSettings]
            local v5 = a2_2[Network]

            a1_2:dispatch((ProductInfoReceived(a1)))
            a1_2:dispatch((AccountInfoReceived(a2)))
            a1_2:dispatch((BalanceInfoRecieved(a3)))

            if not a7 then
                a1_2:dispatch((SetIsUserEligibleForUnifiedPurchaseFlow(false)))
            else
                a1_2:dispatch((SetIsUserEligibleForUnifiedPurchaseFlow(true)))

                v1 = a1_2:getState()
                a1_2:dispatch(
                    (SetPurchaseAnalyticsMetadata({
                        purchaseFlowUUID = v1.purchaseFlowUUID,
                        surface = getPurchaseSurface(v1.purchaseAnalyticsMetadata),
                        productType = getProductTypeFromRequestType(v1.promptRequest.requestType),
                        productId = v1.productInfo.productId,
                        productTargetId = v1.productInfo.productTargetId,
                        saleLocationUniverseId = game.GameId or 0,
                        price = if not FFlagUpdatePriceTelemetry then
                            if not v1.productInfo.price then a6 else v1.productInfo.price
                        else
                            selectPrice(v1).priceInRobux,
                        productUniverseId = v1.purchaseAnalyticsMetadata.productUniverseId,
                        userRobuxBalance = v1.accountInfo.balance,
                    }))
                )

                if a8 then
                    a1_2:dispatch((SetRobloxSubscriptionProducts(a8)))
                end
            end

            v1 = if not v4.getFlagBypassThirdPartySettingForRobloxPurchase() then
                v4.getLuaUseThirdPartyPermissions() or v4.getFlagRestrictSales2()
            else
                not a5 and (v4.getLuaUseThirdPartyPermissions() or v4.getFlagRestrictSales2())
            local v6, v7 = meetsPrerequisites(a1, a4, v1, v4, a6)

            if not v6 then
                if not v4.isStudio() and v7 == PurchaseError.ThirdPartyDisabled then
                    return a1_2:dispatch((CompleteRequest()))
                end

                return a1_2:dispatch((ErrorOccurred(v7)))
            end

            local robux = a3.robux
            local hasFailed = a3.hasFailed
            local isPremium = a2.isPremium
            local v8 = getPlayerProductInfoPrice(a1, isPremium)

            if a6 ~= nil then
                v8 = a6
            end

            local Platform = UserInputService:GetPlatform()
            local v9 = selectCartPricingOverride((a1_2:getState()))
            local priceInRobux_2 = if v9 == nil then v8 else v9.priceInRobux

            if not hasFailed and robux < priceInRobux_2 then
                if v4.getFFlagDisableRobuxUpsell() then
                    return a1_2:dispatch((ErrorOccurred(PurchaseError.NotEnoughRobuxNoUpsell)))
                end

                local v10 = getPaymentPlatform(Platform)

                if a7 or v10 ~= PaymentPlatform.Web then
                    a1_2:dispatch((SetPurchaseFlow(PurchaseFlow.RobuxUpsellV2)))
                end

                if a7 then
                    a1_2:dispatch(
                        (SetPostPurchaseActions({}))
                    )
                end

                if LargerRobuxUpsellTest.isEnabled() then
                    local v11 = GetFStringLargerRobuxUpsellIxpLayer()
                    local v12 = v2.getLayerData(v11)

                    if v12 then
                        v2.logUserLayerExposure(v11)

                        if LargerRobuxUpsellTest.isUserEnrolled(v12) then
                            a1_2:dispatch((SetPurchaseFlow(PurchaseFlow.LargeRobuxUpsell)))
                        end
                    end
                end

                local GameId = game.GameId
                local ProductId = a1.ProductId
                local DisplayName = a1.DisplayName
                local purchaseFlowUUID = FFlagEnableUpsellSuggestionsAnalyticsId and u4.purchaseFlowUUID
                    or nil
                local v13 = a1_2:getState()

                return (getRobuxUpsellSuggestions(v8, robux, v10, isEligibleForRobuxUpsellPlusButton(v13.isUserEligibleForUnifiedPurchaseFlow, v13.robloxSubscriptionProducts, v13.productPayload, selectPrice(v13), v13.promptRequest.requestType), ProductId, DisplayName, GameId, purchaseFlowUUID)):andThen(
                    function(a1) -- Line: 236; upvalues: handleSuccessfulUpsellSuggestions (upval), a1_2 (val)
                        return handleSuccessfulUpsellSuggestions(a1_2, a1)
                    end,
                    function() -- Line: 240; upvalues: handleFailedUpsellProduct (upval), a1_2 (val), u4 (val)
                        return handleFailedUpsellProduct(a1_2, u4)
                    end
                )
            end

            if v8 <= robux and u4.promptRequest.requestType == RequestType.RobuxUpsell then
                return a1_2:dispatch((completeRequest()))
            end

            if u4.requestType ~= RequestType.AvatarCreationFee then
                v3.signalProductPurchaseShown(a1.productId, u4.requestType)
            end

            return a1_2:dispatch((SetPromptState(PromptState.PromptPurchase)))
        end
    )
end