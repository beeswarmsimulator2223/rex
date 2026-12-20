-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Actions.performRobloxSubscriptionPurchase
-- Decompile time: 15.88 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local MarketplaceService = game:GetService("MarketplaceService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local RobloxSubscriptionStore = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local getSubscriptionPurchaseUrl = require(RobloxSubscriptionPurchaseApp.Utils.getSubscriptionPurchaseUrl)
local WebViewServiceWrapper = require(RobloxSubscriptionPurchaseApp.Utils.WebViewServiceWrapper)
local PromptState = require(RobloxSubscriptionPurchaseApp.Enums.PromptState)
local Constants = require(RobloxSubscriptionPurchaseApp.Constants)

require(RobloxSubscriptionPurchaseApp.Models.GetRobloxSubscriptionProductsModel)

local completeRobloxSubscriptionUpsellFlow = require(RobloxSubscriptionPurchaseApp.Actions.completeRobloxSubscriptionUpsellFlow)
local transitionToError = require(RobloxSubscriptionPurchaseApp.Actions.transitionToError)
local ErrorReason = require(RobloxSubscriptionPurchaseApp.Enums.ErrorReason)
local claimEventSubscription = require(RobloxSubscriptionPurchaseApp.Network.claimEventSubscription)
local RobloxPlusSheetKind = require(RobloxSubscriptionPurchaseApp.Enums.RobloxPlusSheetKind)
local RobloxSubscriptionUpsellTelemetry = require(RobloxSubscriptionPurchaseApp.Events.RobloxSubscriptionUpsellTelemetry)
local logRobloxSubscriptionUpsellCounter = require(RobloxSubscriptionPurchaseApp.Utils.logRobloxSubscriptionUpsellCounter)
local logSubscriptionPurchaseFlowEvent = require(RobloxSubscriptionPurchaseApp.Utils.logSubscriptionPurchaseFlowEvent)
local FFlagTTOnboardingSheet = require(RobloxSubscriptionPurchaseApp.Flags.FFlagTTOnboardingSheet)
local FFlagEnableSubscriptionPurchaseFlowEventIngest = require(RobloxSubscriptionPurchaseApp.Flags.FFlagEnableSubscriptionPurchaseFlowEventIngest)
local FFlagEnableStudioMockPurchaseRobloxSubscription = require(RobloxSubscriptionPurchaseApp.Flags.FFlagEnableStudioMockPurchaseRobloxSubscription)
local Parent = RobloxSubscriptionPurchaseApp.Parent
local FFlagEnablePlusReferralLandingSheet = require(Parent.SharedFlags).FFlagEnablePlusReferralLandingSheet
local u97 = game:DefineFastString("FStringBlackbirdWebviewHeaderName", "Black bird")
local EngineFeature = game:GetEngineFeature("EnableSubscriptionPurchaseReferrerId")

local function getPaymentProviderForPlatform(a1) -- Line: 39
    if a1 == Enum.Platform.IOS then
        return "AppleAppStore"
    end

    if a1 == Enum.Platform.Android then
        return "GooglePlayStore"
    end

    return "Unknown"
end

function performRobloxSubscriptionPurchase()
    -- Line: 49
    -- upvalues: RobloxSubscriptionStore (val), FFlagEnableStudioMockPurchaseRobloxSubscription (val), RunService (val)
    -- upvalues: MarketplaceService (val), completeRobloxSubscriptionUpsellFlow (val)
    -- upvalues: FFlagEnableSubscriptionPurchaseFlowEventIngest (val), logSubscriptionPurchaseFlowEvent (val)
    -- upvalues: FFlagTTOnboardingSheet (val), RobloxPlusSheetKind (val), PromptState (val)
    -- upvalues: claimEventSubscription (val), transitionToError (val), ErrorReason (val)
    -- upvalues: logRobloxSubscriptionUpsellCounter (val), RobloxSubscriptionUpsellTelemetry (val)
    -- upvalues: UserInputService (val), FFlagEnablePlusReferralLandingSheet (val), WebViewServiceWrapper (val)
    -- upvalues: getSubscriptionPurchaseUrl (val), u97 (val), EngineFeature (val), Constants (val)
    local u2 = RobloxSubscriptionStore.get()
    local u4 = u2.getRobloxSubscriptionProductId()
    local u6 = u2.getPaymentSessionId()

    if u4 == nil then
        return
    end

    if FFlagEnableStudioMockPurchaseRobloxSubscription and RunService:IsStudio() then
        MarketplaceService:SignalMockPurchaseRobloxSubscription()
        u2.setDidTryPurchasing(true)
        completeRobloxSubscriptionUpsellFlow()

        return
    end

    if FFlagEnableSubscriptionPurchaseFlowEventIngest then
        logSubscriptionPurchaseFlowEvent("SubscriptionPurchaseAttempted")
    end

    if FFlagTTOnboardingSheet and u2.getPurchaseUIOptions().sheetKind == RobloxPlusSheetKind.TT then
        u2.setIsNativePurchase(false)
        u2.setPromptState(PromptState.SubscriptionPurchaseInProgress)

        ;(claimEventSubscription()):andThen(
            function() -- Line: 74; upvalues: u2 (val), completeRobloxSubscriptionUpsellFlow (upval)
                u2.setDidTryPurchasing(true)
                completeRobloxSubscriptionUpsellFlow()
            end,
            function()
                -- Line: 77
                -- upvalues: transitionToError (upval), ErrorReason (upval), logRobloxSubscriptionUpsellCounter (upval)
                -- upvalues: RobloxSubscriptionUpsellTelemetry (upval)
                transitionToError(ErrorReason.GenericError, "performRobloxSubscriptionPurchase")
                logRobloxSubscriptionUpsellCounter(RobloxSubscriptionUpsellTelemetry.RobloxSubscriptionUpsellPurchaseFailedCounter)
            end
        )

        return
    end

    local Platform = UserInputService:GetPlatform()
    local v1 = true

    if Platform ~= Enum.Platform.Windows then
        v1 = true

        if Platform ~= Enum.Platform.OSX then
            v1 = Platform == Enum.Platform.Linux
        end
    end

    local u63 = if not FFlagEnablePlusReferralLandingSheet then nil else u2.getReferrerId()

    if v1 then
        u2.setIsNativePurchase(false)
        u2.setPromptState(PromptState.SubscriptionPurchaseUIReady)

        WebViewServiceWrapper.new({
            url = getSubscriptionPurchaseUrl(u4, u6, u63),
            title = u97,
            closeCallback = function() -- Line: 100; upvalues: u2 (val), completeRobloxSubscriptionUpsellFlow (upval)
                u2.setDidTryPurchasing(true)
                completeRobloxSubscriptionUpsellFlow()
            end,
            onOpenCallback = function() -- Line: 106; upvalues: u2 (val), PromptState (upval)
                u2.setPromptState(PromptState.SubscriptionPurchaseInProgress)
            end,
        }):open()

        return
    end

    u2.setPromptState(PromptState.SubscriptionPurchaseInProgress)

    local u110 = if Platform ~= Enum.Platform.IOS then
        if Platform ~= Enum.Platform.Android then "Unknown" else "GooglePlayStore"
    else
        "AppleAppStore"
    u2.setIsNativePurchase(true)

    if not (pcall(function()
        -- Line: 120
        -- upvalues: FFlagEnablePlusReferralLandingSheet (upval), EngineFeature (upval), u63 (val)
        -- upvalues: MarketplaceService (upval), Constants (upval), u4 (val), u110 (val), u6 (val)
        if FFlagEnablePlusReferralLandingSheet then
            if EngineFeature then
                if u63 then
                    MarketplaceService:PerformSubscriptionPurchaseV3Async(Constants.ROBLOX_SUBSCRIPTION_PRODUCT_TYPE, u4, u110, u6, u63)
                    return
                end
            end
        end

        MarketplaceService:PerformSubscriptionPurchaseV3Async(Constants.ROBLOX_SUBSCRIPTION_PRODUCT_TYPE, u4, u110, u6)
    end)) then
        transitionToError(ErrorReason.GenericError, "performRobloxSubscriptionPurchase")
        logRobloxSubscriptionUpsellCounter(RobloxSubscriptionUpsellTelemetry.RobloxSubscriptionUpsellPurchaseFailedCounter)
    end
end

return performRobloxSubscriptionPurchase