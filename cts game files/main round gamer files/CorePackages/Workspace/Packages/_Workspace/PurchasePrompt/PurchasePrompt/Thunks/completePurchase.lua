-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.completePurchase
-- Decompile time: 7.36 ms

local Parent = script.Parent.Parent
local Workspace = game:GetService("Workspace")

require(Parent.types)

local SetPromptState = require(Parent.Actions.SetPromptState)
local PurchaseCompleteRecieved = require(Parent.Actions.PurchaseCompleteRecieved)
local PromptState = require(Parent.Enums.PromptState)
local Thunk = require(Parent.Thunk)
local completeRequest = require(Parent.Thunks.completeRequest)
local FFlagSkipCompletionModalForMarketplace = require(Parent.Parent.SharedFlags).FFlagSkipCompletionModalForMarketplace
local logUnifiedPurchaseTelemetryCounter = require(Parent.Utils.logUnifiedPurchaseTelemetryCounter)
local UnifiedPurchaseTelemetry = require(Parent.Events.UnifiedPurchaseTelemetry)
local sendUnifiedPurchaseEventLog = require(Parent.Utils.sendUnifiedPurchaseEventLog)
local UnifiedPurchaseEventNameEnum = require(Parent.Enums.UnifiedPurchaseEventNameEnum)
local getFeatureKeyForSurface = require(Parent.Utils.getFeatureKeyForSurface)
local FFlagRefetchBothOfferKeysAfterPurchase = require(Parent.Flags.FFlagRefetchBothOfferKeysAfterPurchase)
local FFlagCompletePurchaseLogProductUniverseId = require(Parent.Flags.FFlagCompletePurchaseLogProductUniverseId)
local InExperienceOffers = require(Parent.Parent.InExperienceOffers)

return function(a1)
    -- Line: 32
    -- upvalues: Thunk (val), Workspace (val), PurchaseCompleteRecieved (val), InExperienceOffers (val)
    -- upvalues: FFlagRefetchBothOfferKeysAfterPurchase (val), getFeatureKeyForSurface (val)
    -- upvalues: logUnifiedPurchaseTelemetryCounter (val), UnifiedPurchaseTelemetry (val)
    -- upvalues: sendUnifiedPurchaseEventLog (val), UnifiedPurchaseEventNameEnum (val)
    -- upvalues: FFlagCompletePurchaseLogProductUniverseId (val), FFlagSkipCompletionModalForMarketplace (val)
    -- upvalues: SetPromptState (val), PromptState (val), completeRequest (val)
    return Thunk.new(
        script.Name,
        {},
        function(a1_2, a2)
            -- Line: 33
            -- upvalues: Workspace (upval), PurchaseCompleteRecieved (upval), InExperienceOffers (upval)
            -- upvalues: FFlagRefetchBothOfferKeysAfterPurchase (upval), getFeatureKeyForSurface (upval), a1 (val)
            -- upvalues: logUnifiedPurchaseTelemetryCounter (upval), UnifiedPurchaseTelemetry (upval)
            -- upvalues: sendUnifiedPurchaseEventLog (upval), UnifiedPurchaseEventNameEnum (upval)
            -- upvalues: FFlagCompletePurchaseLogProductUniverseId (upval)
            -- upvalues: FFlagSkipCompletionModalForMarketplace (upval), SetPromptState (upval), PromptState (upval)
            -- upvalues: completeRequest (upval)
            local v1
            local purchasingStartTime = (a1_2:getState()).purchasingStartTime
            local v2 = Workspace.DistributedGameTime - purchasingStartTime

            a1_2:dispatch((PurchaseCompleteRecieved()))
            a1_2:flush()

            local purchaseAnalyticsMetadata = a1_2:getState().purchaseAnalyticsMetadata

            if purchaseAnalyticsMetadata then
                v1 = InExperienceOffers.getOffersStore(false)
                local v3 = v1.getOffers(false)
                local FeatureKeys = InExperienceOffers.FeatureKeys
                local getOffersForKey = InExperienceOffers.Utils.getOffersForKey

                if FFlagRefetchBothOfferKeysAfterPurchase then
                    local v4 = {FeatureKeys.RobloxShop, FeatureKeys.DeveloperShop}

                    if InExperienceOffers.Utils.hasOfferForAnyKey(v3, v4) then
                        v1.fetchOffers(v4)
                    end
                elseif (getFeatureKeyForSurface(purchaseAnalyticsMetadata.surface)) ~= FeatureKeys.RobloxShop then
                    if getOffersForKey(v3, FeatureKeys.DeveloperShop) ~= nil then
                        v1.fetchOffers({FeatureKeys.DeveloperShop})
                    end
                elseif getOffersForKey(v3, FeatureKeys.RobloxShop) ~= nil then
                    v1.fetchOffers({FeatureKeys.RobloxShop})
                end
            end

            if a1_2:getState().isUserEligibleForUnifiedPurchaseFlow then
                v1 = a1_2:getState()
                local postPurchaseActions = v1.postPurchaseActions
                local postPurchaseActionsState = v1.postPurchaseActionsState or {}

                if postPurchaseActions then
                    for i, v in ipairs(postPurchaseActions) do
                        if v and v.actionKey and v.isActionSelected ~= nil then
                            postPurchaseActionsState[v.actionKey] = v.isActionSelected
                        end
                    end
                end

                if v1.purchaseCallbacks and v1.purchaseCallbacks.onPurchaseSuccess then
                    v1.purchaseCallbacks.onPurchaseSuccess(a1, postPurchaseActionsState)
                end

                if v1.purchaseAnalyticsMetadata then
                    local purchaseAnalyticsMetadata_2 = v1.purchaseAnalyticsMetadata
                    logUnifiedPurchaseTelemetryCounter(UnifiedPurchaseTelemetry.UnifiedProductPurchaseModalPurchaseSuccessCounter, purchaseAnalyticsMetadata_2.surface, purchaseAnalyticsMetadata_2.productType)

                    sendUnifiedPurchaseEventLog({
                        event_name = UnifiedPurchaseEventNameEnum.ItemPurchaseSuccess,
                        purchase_flow_uuid = purchaseAnalyticsMetadata_2.purchaseFlowUUID,
                        product_id = purchaseAnalyticsMetadata_2.productId,
                        product_type = purchaseAnalyticsMetadata_2.productType,
                        product_target_id = purchaseAnalyticsMetadata_2.productTargetId,
                        robux_price = purchaseAnalyticsMetadata_2.price,
                        surface = purchaseAnalyticsMetadata_2.surface,
                        user_roblox_balance = purchaseAnalyticsMetadata_2.userRobuxBalance,
                        salelocation_universeid = purchaseAnalyticsMetadata_2.saleLocationUniverseId,
                        product_universeid = if not FFlagCompletePurchaseLogProductUniverseId then
                            nil
                        else
                            purchaseAnalyticsMetadata_2.productUniverseId,
                    })
                end
            end

            if FFlagSkipCompletionModalForMarketplace then
                local purchaseOptions = a1_2:getState().purchaseOptions

                if purchaseOptions and purchaseOptions.skipPurchaseSuccessModal then
                    a1_2:dispatch((SetPromptState(PromptState.PurchaseComplete)))
                    return a1_2:dispatch((completeRequest()))
                end
            end

            if v2 >= 1 then
                return a1_2:dispatch((SetPromptState(PromptState.PurchaseComplete)))
            end

            delay(
                1 - v2,
                function() -- Line: 125; upvalues: a1_2 (val), SetPromptState (upval), PromptState (upval)
                    return a1_2:dispatch((SetPromptState(PromptState.PurchaseComplete)))
                end
            )
        end
    )
end