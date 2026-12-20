-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.initiateBundlePurchase
-- Decompile time: 24.65 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local ErrorOccurred = require(PurchasePrompt.Actions.ErrorOccurred)
local RequestBundlePurchase = require(PurchasePrompt.Actions.RequestBundlePurchase)
local SetProductPayload = require(PurchasePrompt.Actions.SetProductPayload)
local buildProductPayloadFromInitiateArgs = require(PurchasePrompt.Utils.buildProductPayloadFromInitiateArgs)
local SetPurchaseFlowUUID = require(PurchasePrompt.Actions.SetPurchaseFlowUUID)
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)
local getBundleDetails = require(PurchasePrompt.Network.getBundleDetails)
local getProductPurchasableDetails = require(PurchasePrompt.Network.getProductPurchasableDetails)
local getBalanceInfo = require(PurchasePrompt.Network.getBalanceInfo)
local getIsAlreadyOwned = require(PurchasePrompt.Network.getIsAlreadyOwned)
local Network = require(PurchasePrompt.Services.Network)
local ExternalSettings = require(PurchasePrompt.Services.ExternalSettings)
local hasPendingRequest = require(PurchasePrompt.Utils.hasPendingRequest)
local Promise = require(PurchasePrompt.Promise)
local Thunk = require(PurchasePrompt.Thunk)
local IXPServiceWrapper = require(Parent.IxpServiceWrapper).IXPServiceWrapper
local Logging = require(Parent.AppCommonLib).Logging
local LoggingProtocol = require(Parent.LoggingProtocol)
local FFlagEnableFetchCartPricingDuringInExperience = require(PurchasePrompt.Parent.SharedFlags).FFlagEnableFetchCartPricingDuringInExperience
local FFlagAXFetchCartPricingDuringInExperienceExposure = require(PurchasePrompt.Parent.SharedFlags).FFlagAXFetchCartPricingDuringInExperienceExposure
local FStringAXFetchCartPricingDuringInExperienceLayerName = require(PurchasePrompt.Parent.SharedFlags).FStringAXFetchCartPricingDuringInExperienceLayerName
local getUnifiedPurchaseFlowEligibility = require(PurchasePrompt.Network.getUnifiedPurchaseFlowEligibility)
local resolveBundlePromptState = require(script.Parent.resolveBundlePromptState)
local fetchCartPricing = require(script.Parent.fetchCartPricing)
local FFlagEnableInExperiencePurchaseModalMetrics = require(PurchasePrompt.Flags.FFlagEnableInExperiencePurchaseModalMetrics)
local trackInExperiencePurchaseStart = require(PurchasePrompt.Utils.trackInExperiencePurchaseStart)
local FFlagEnablePurchaseFlowUUIDMigration = require(PurchasePrompt.Flags.FFlagEnablePurchaseFlowUUIDMigration)
local FFlagUnifiedPurchaseOptimizeTTIMarketplace = require(PurchasePrompt.Parent.SharedFlags).FFlagUnifiedPurchaseOptimizeTTIMarketplace
local FFlagRefreshPriceOnRetryAfterUpsell = require(PurchasePrompt.Flags.FFlagRefreshPriceOnRetryAfterUpsell)
local applyRefreshedPrice = if not FFlagRefreshPriceOnRetryAfterUpsell then
    nil
else
    require(PurchasePrompt.Utils.applyRefreshedPrice)
local getRobloxSubscriptionProducts = require(Parent.RobloxSubscriptionPurchaseApp).Network.getRobloxSubscriptionProducts
local PurchaseFlowUUIDTelemetry = require(PurchasePrompt.Events.PurchaseFlowUUIDTelemetry)
local u151 = {Network, ExternalSettings}

return function(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 57
    -- upvalues: Thunk (val), u151 (val), Network (val), ExternalSettings (val), hasPendingRequest (val)
    -- upvalues: buildProductPayloadFromInitiateArgs (val), SetProductPayload (val)
    -- upvalues: FFlagEnablePurchaseFlowUUIDMigration (val), HttpService (val), SetPurchaseFlowUUID (val)
    -- upvalues: LoggingProtocol (val), PurchaseFlowUUIDTelemetry (val), RequestBundlePurchase (val)
    -- upvalues: ErrorOccurred (val), PurchaseError (val), FFlagEnableInExperiencePurchaseModalMetrics (val)
    -- upvalues: trackInExperiencePurchaseStart (val), FFlagUnifiedPurchaseOptimizeTTIMarketplace (val)
    -- upvalues: FFlagRefreshPriceOnRetryAfterUpsell (val), FFlagEnableFetchCartPricingDuringInExperience (val)
    -- upvalues: fetchCartPricing (val), FFlagAXFetchCartPricingDuringInExperienceExposure (val)
    -- upvalues: IXPServiceWrapper (val), FStringAXFetchCartPricingDuringInExperienceLayerName (val), Promise (val)
    -- upvalues: getBundleDetails (val), Players (val), getBalanceInfo (val), getIsAlreadyOwned (val)
    -- upvalues: getUnifiedPurchaseFlowEligibility (val), getRobloxSubscriptionProducts (val), applyRefreshedPrice (val)
    -- upvalues: resolveBundlePromptState (val), getProductPurchasableDetails (val)
    -- types: a8: boolean?
    return Thunk.new(
        script.Name,
        u151,
        function(a1_2, a2_2)
            -- Line: 67
            -- upvalues: Network (upval), ExternalSettings (upval), hasPendingRequest (upval), a8 (val)
            -- upvalues: buildProductPayloadFromInitiateArgs (upval), a1 (val), a2 (val), a3 (val), a4 (val), a5 (val)
            -- upvalues: a6 (val), a7 (val), SetProductPayload (upval), FFlagEnablePurchaseFlowUUIDMigration (upval)
            -- upvalues: HttpService (upval), SetPurchaseFlowUUID (upval), LoggingProtocol (upval)
            -- upvalues: PurchaseFlowUUIDTelemetry (upval), RequestBundlePurchase (upval), ErrorOccurred (upval)
            -- upvalues: PurchaseError (upval), FFlagEnableInExperiencePurchaseModalMetrics (upval)
            -- upvalues: trackInExperiencePurchaseStart (upval), FFlagUnifiedPurchaseOptimizeTTIMarketplace (upval)
            -- upvalues: FFlagRefreshPriceOnRetryAfterUpsell (upval)
            -- upvalues: FFlagEnableFetchCartPricingDuringInExperience (upval), fetchCartPricing (upval)
            -- upvalues: FFlagAXFetchCartPricingDuringInExperienceExposure (upval), IXPServiceWrapper (upval)
            -- upvalues: FStringAXFetchCartPricingDuringInExperienceLayerName (upval), Promise (upval)
            -- upvalues: getBundleDetails (upval), Players (upval), getBalanceInfo (upval), getIsAlreadyOwned (upval)
            -- upvalues: getUnifiedPurchaseFlowEligibility (upval), getRobloxSubscriptionProducts (upval)
            -- upvalues: applyRefreshedPrice (upval), resolveBundlePromptState (upval)
            -- upvalues: getProductPurchasableDetails (upval)
            local v1, v2
            local u3 = a2_2[Network]
            local v3 = a2_2[ExternalSettings]

            if hasPendingRequest(a1_2:getState()) and not a8 then
                return nil
            end

            local productPayload = a1_2:getState().productPayload

            if not productPayload or not productPayload.kind then
                v1 = buildProductPayloadFromInitiateArgs(a1, Enum.InfoType.Bundle, nil, nil, a2, a3, a4, a5, a6, a7, nil)

                if v1 then
                    a1_2:dispatch((SetProductPayload(v1)))
                end
            end

            if FFlagEnablePurchaseFlowUUIDMigration then
                v1 = HttpService:GenerateGUID(false)
                a1_2:dispatch((SetPurchaseFlowUUID(v1)))

                LoggingProtocol.default:logRobloxTelemetryCounter(
                    PurchaseFlowUUIDTelemetry.InitiatePurchaseCounter,
                    1,
                    {method = "initiateBundlePurchase"}
                )
            end

            a1_2:dispatch((RequestBundlePurchase(a1, a2, a3, a4, a5, a6, a7)))

            if v3.getFlagOrder66() then
                a1_2:dispatch((ErrorOccurred(PurchaseError.PurchaseDisabled)))
                return nil
            end

            if FFlagEnableInExperiencePurchaseModalMetrics and not a8 then
                trackInExperiencePurchaseStart(a1_2)
            end

            v1 = nil
            local providedRobuxBalance = nil
            local fetchProductInfo = nil

            if FFlagUnifiedPurchaseOptimizeTTIMarketplace then
                v2 = a1_2:getState()
                local purchaseOptions = v2.purchaseOptions
                local purchaseCallbacks = v2.purchaseCallbacks

                if purchaseOptions ~= nil and purchaseOptions.shouldSkipOwnershipCheck == true then
                    v1 = true
                end

                if purchaseOptions ~= nil and purchaseOptions.providedRobuxBalance ~= nil then
                    providedRobuxBalance = purchaseOptions.providedRobuxBalance
                end

                if purchaseCallbacks ~= nil and purchaseCallbacks.fetchProductInfo ~= nil then
                    fetchProductInfo = purchaseCallbacks.fetchProductInfo
                end
            end

            v2 = nil

            if FFlagRefreshPriceOnRetryAfterUpsell and a8 then
                local productPayload_2 = a1_2:getState().productPayload
                v2 = {
                    collectibleItemId = a4,
                    collectibleItemInstanceId = a5,
                    timedOptionDays = if not productPayload_2 then nil else productPayload_2.timedOptionDays,
                }
            end

            local v4 = if not FFlagEnableFetchCartPricingDuringInExperience then
                a1_2:dispatch((fetchCartPricing()))
            else
                if not a1_2:getState().purchaseOptions.shouldFetchCartPricing then
                    nil
                else
                    a1_2:dispatch((fetchCartPricing()))

            if FFlagAXFetchCartPricingDuringInExperienceExposure
                and not a1_2:getState().purchaseOptions.shouldFetchCartPricing
                and not a8 then
                IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringAXFetchCartPricingDuringInExperienceLayerName)
            end

            local v5 = if not FFlagEnableFetchCartPricingDuringInExperience then
                nil
            else
                if a1_2:getState().purchaseOptions.shouldFetchCartPricing then
                    nil
                else
                    if a8 then
                        nil
                    else
                        function(a1) -- Line: 182; upvalues: a1_2 (val), fetchCartPricing (upval)
                            return a1_2:dispatch((fetchCartPricing(nil, a1)))
                        end
            local all = Promise.all
            local v6 = {}
            local v7 = if not FFlagUnifiedPurchaseOptimizeTTIMarketplace
                or fetchProductInfo == nil or a8 then
                getBundleDetails(u3, a1, if not FFlagRefreshPriceOnRetryAfterUpsell then nil else v2, if not FFlagEnableFetchCartPricingDuringInExperience then nil else v5)
            else
                fetchProductInfo()
            v6.bundleDetails = v7
            v6.accountInfo = Promise.resolve({
                isPremium = Players.LocalPlayer.MembershipType == Enum.MembershipType.Premium,
            })
            v6.balanceInfo = getBalanceInfo(u3, v3, false, nil, if not FFlagUnifiedPurchaseOptimizeTTIMarketplace then nil else providedRobuxBalance)
            v6.alreadyOwned = getIsAlreadyOwned(u3, a1, Enum.InfoType.Bundle, if not FFlagUnifiedPurchaseOptimizeTTIMarketplace then nil else v1)
            v6.isUserEligibleForUnifiedPurchaseFlow = getUnifiedPurchaseFlowEligibility(u3)
            v6.robloxSubscriptionProducts = getRobloxSubscriptionProducts(u3):catch(function() -- Line: 215
                return nil
            end)
            v6.cartPricingResponse = v4

            return ((all(v6)):andThen(function(a1)
                -- Line: 221
                -- upvalues: a7 (upval), FFlagRefreshPriceOnRetryAfterUpsell (upval), a8 (upval)
                -- upvalues: applyRefreshedPrice (upval), a1_2 (val), FFlagUnifiedPurchaseOptimizeTTIMarketplace (upval)
                -- upvalues: resolveBundlePromptState (upval), getProductPurchasableDetails (upval), u3 (val)
                -- upvalues: ErrorOccurred (upval), PurchaseError (upval)
                local u6 = a7

                if FFlagRefreshPriceOnRetryAfterUpsell and a8 then
                    local refreshedExpectedPrice = a1.bundleDetails.refreshedExpectedPrice

                    if refreshedExpectedPrice ~= nil then
                        u6 = refreshedExpectedPrice
                        applyRefreshedPrice(a1_2, refreshedExpectedPrice)
                    end
                end

                if not a1.bundleDetails.product then
                    a1_2:dispatch((ErrorOccurred(PurchaseError.NotForSale)))
                    return
                end

                if not FFlagUnifiedPurchaseOptimizeTTIMarketplace then
                    local id = a1.bundleDetails.product.id
                    ;(getProductPurchasableDetails(u3, id)):andThen(function(a1_3)
                        -- Line: 249
                        -- upvalues: a1_2 (upval), resolveBundlePromptState (upval), a1 (val), u6 (ref)
                        a1_2:dispatch((resolveBundlePromptState(a1_3, a1.bundleDetails, a1.accountInfo, a1.balanceInfo, u6, a1.alreadyOwned, a1.isUserEligibleForUnifiedPurchaseFlow, a1.robloxSubscriptionProducts)))
                    end)

                    return
                end

                local v1 = a1_2
                local v2 = resolveBundlePromptState
                local bundleDetails = a1.bundleDetails
                local accountInfo = a1.accountInfo
                local balanceInfo = a1.balanceInfo
                local alreadyOwned = a1.alreadyOwned
                local isUserEligibleForUnifiedPurchaseFlow = a1.isUserEligibleForUnifiedPurchaseFlow
                local robloxSubscriptionProducts = a1.robloxSubscriptionProducts
                v2 = v2(nil, bundleDetails, accountInfo, balanceInfo, u6, alreadyOwned, isUserEligibleForUnifiedPurchaseFlow, robloxSubscriptionProducts)

                v1:dispatch(v2)
            end)):catch(function(a1) -- Line: 268; upvalues: a1_2 (val), ErrorOccurred (upval)
                a1_2:dispatch((ErrorOccurred(a1)))
            end)
        end
    )
end