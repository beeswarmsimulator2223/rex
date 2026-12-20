-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Actions.completeRobloxSubscriptionUpsellFlow
-- Decompile time: 3.09 ms

local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local MarketplaceService = game:GetService("MarketplaceService")
local RobloxSubscriptionStore = require(RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionStore)
local PromptState = require(RobloxSubscriptionPurchaseApp.Enums.PromptState)

require(RobloxSubscriptionPurchaseApp.Models.GetRobloxSubscriptionProductsModel)

local finalizeRobloxSubscriptionUpsellFlow = require(RobloxSubscriptionPurchaseApp.Actions.finalizeRobloxSubscriptionUpsellFlow)
local FFlagFixSignalFinishedOnError = require(RobloxSubscriptionPurchaseApp.Flags.FFlagFixSignalFinishedOnError)
local EngineFeature = game:GetEngineFeature("EnablePromptSignalRobloxSubscriptionPurchaseFinished")

return function()
    -- Line: 16
    -- upvalues: RobloxSubscriptionStore (val), PromptState (val), FFlagFixSignalFinishedOnError (val)
    -- upvalues: EngineFeature (val), MarketplaceService (val), finalizeRobloxSubscriptionUpsellFlow (val)
    local v1 = RobloxSubscriptionStore.get()
    local v2 = v1.getDidTryPurchasing()
    local v3 = v1.getRobloxSubscriptionProductId()
    local skipWaitingForPurchaseResult = v1.getPurchaseFlowOptions().skipWaitingForPurchaseResult
    local v4 = v1.getPromptState()

    if v4 ~= PromptState.Error and v4 ~= PromptState.SubscriptionStatusPolling then
        v1.setPromptState(PromptState.SubscriptionPurchaseCompleted)

        if EngineFeature then
            MarketplaceService:signalPromptRobloxSubscriptionPurchaseFinished(v3, v2)
        end

        if not skipWaitingForPurchaseResult and v2 then
            v1.setPromptState(PromptState.SubscriptionStatusPolling)
            return
        end

        finalizeRobloxSubscriptionUpsellFlow(false)

        return
    end

    if v4 == PromptState.Error and FFlagFixSignalFinishedOnError and EngineFeature then
        MarketplaceService:signalPromptRobloxSubscriptionPurchaseFinished(v3, v2)
    end

    finalizeRobloxSubscriptionUpsellFlow(false)
end