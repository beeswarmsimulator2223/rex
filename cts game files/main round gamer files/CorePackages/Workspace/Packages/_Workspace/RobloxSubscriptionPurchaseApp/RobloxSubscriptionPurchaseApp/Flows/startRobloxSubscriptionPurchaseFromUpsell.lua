-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Flows.startRobloxSubscriptionPurchaseFromUpsell
-- Decompile time: 11.17 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local Parent = RobloxSubscriptionPurchaseApp.Parent
local RobloxSubscriptionStore = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)

require(RobloxSubscriptionPurchaseApp.Models.GetRobloxSubscriptionProductsModel)

local PromptState = require(RobloxSubscriptionPurchaseApp.Enums.PromptState)
require(RobloxSubscriptionPurchaseApp.types)

local createPaymentSession = require(RobloxSubscriptionPurchaseApp.Network.createPaymentSession)
local performRobloxSubscriptionPurchase = require(RobloxSubscriptionPurchaseApp.Actions.performRobloxSubscriptionPurchase)
local RobloxSubscriptionHeadlessOverlayController = require(RobloxSubscriptionPurchaseApp.Flows.RobloxSubscriptionHeadlessOverlayController)
local transitionToError = require(RobloxSubscriptionPurchaseApp.Actions.transitionToError)
local ErrorReason = require(RobloxSubscriptionPurchaseApp.Enums.ErrorReason)
local logRobloxSubscriptionUpsellCounter = require(RobloxSubscriptionPurchaseApp.Utils.logRobloxSubscriptionUpsellCounter)
local RobloxSubscriptionUpsellTelemetry = require(RobloxSubscriptionPurchaseApp.Events.RobloxSubscriptionUpsellTelemetry)
local logSubscriptionPurchaseFlowEvent = require(RobloxSubscriptionPurchaseApp.Utils.logSubscriptionPurchaseFlowEvent)
local FFlagEnableSubscriptionPurchaseFlowEventIngest = require(RobloxSubscriptionPurchaseApp.Flags.FFlagEnableSubscriptionPurchaseFlowEventIngest)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local FFlagEnableBuyRobuxSdui = require(Parent.SharedFlags).FFlagEnableBuyRobuxSdui
local getAppFeaturePolicies = UniversalAppPolicy.getAppFeaturePolicies

require(RobloxSubscriptionPurchaseApp.Enums.RobloxSubscriptionFlowCompleteReason)

local Constants = require(RobloxSubscriptionPurchaseApp.Constants)

local function createProductFromParams(a1) -- Line: 47; upvalues: Constants (val); types: a1: table
    return {
        PeriodType = "",
        EligibleOffers = if not a1.isFreeTrial then {} else {{Duration = 0, OfferType = "FreeTrial", PeriodType = ""}},
        LocalizedPrice = {CurrencyCode = "", Nanos = 0, Units = 0},
        LocalizedPriceDisplayString = a1.displayPrice,
        ProductKey = {Id = a1.subscriptionProductId, Type = Constants.ROBLOX_SUBSCRIPTION_PRODUCT_TYPE},
        ProductTypeDetails = {
            RobloxSubscriptionProductDetails = {
                FeatureConfig = {
                    IsRobuxTransferEnabled = false,
                    IsTradingEnabled = false,
                    IsUgcPublishingEnabled = false,
                },
            },
        },
    }
end

return function(a1)
    -- Line: 70
    -- upvalues: RobloxSubscriptionStore (val), createProductFromParams (val), logRobloxSubscriptionUpsellCounter (val)
    -- upvalues: RobloxSubscriptionUpsellTelemetry (val), getAppFeaturePolicies (val)
    -- upvalues: RobloxSubscriptionHeadlessOverlayController (val), transitionToError (val), ErrorReason (val)
    -- upvalues: PromptState (val), FFlagEnableSubscriptionPurchaseFlowEventIngest (val)
    -- upvalues: logSubscriptionPurchaseFlowEvent (val), FFlagEnableBuyRobuxSdui (val)
    -- upvalues: performRobloxSubscriptionPurchase (val), createPaymentSession (val)
    -- types: a1: table
    local u3 = RobloxSubscriptionStore.get()
    local entryContext = a1.entryContext

    u3.setRobloxSubscriptionProduct(a1.productDetails or createProductFromParams(a1))
    u3.setOnFlowComplete(a1.onFlowComplete)
    u3.setPurchaseFlowOptions({skipWaitingForPurchaseResult = a1.skipWaitingForPurchaseResult == true})

    if entryContext then
        u3.setEntryContext(entryContext)
    end

    logRobloxSubscriptionUpsellCounter(RobloxSubscriptionUpsellTelemetry.RobloxSubscriptionUpsellModalInitiatedCounter)

    local v1 = (getAppFeaturePolicies()).getDisableBlackbirdEntrypoints()
    local v2 = RobloxSubscriptionHeadlessOverlayController.render()

    if v1 then
        transitionToError(ErrorReason.UnsupportedPlatform, "startRobloxSubscriptionPurchaseFromUpsell")
        return v2
    end

    u3.setPromptState(PromptState.SubscriptionPurchaseRequested)

    if FFlagEnableSubscriptionPurchaseFlowEventIngest then
        logSubscriptionPurchaseFlowEvent("SubscriptionUpsellModalOpen")
    end

    if FFlagEnableBuyRobuxSdui and a1.paymentSessionId ~= nil then
        u3.setPaymentSessionId(a1.paymentSessionId)
        performRobloxSubscriptionPurchase()

        return v2
    end

    ;(createPaymentSession(entryContext)):andThen(function(a1)
        -- Line: 112
        -- upvalues: u3 (val), performRobloxSubscriptionPurchase (upval)
        -- types: a1: string
        u3.setPaymentSessionId(a1)
        performRobloxSubscriptionPurchase()
    end)

    return v2
end