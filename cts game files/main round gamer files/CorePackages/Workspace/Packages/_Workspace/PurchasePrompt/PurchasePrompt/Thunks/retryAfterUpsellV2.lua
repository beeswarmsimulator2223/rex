-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.retryAfterUpsellV2
-- Decompile time: 23.70 ms

local retryAfterUpsell
local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local SetPromptState = require(PurchasePrompt.Actions.SetPromptState)
local BalanceInfoRecieved = require(PurchasePrompt.Actions.BalanceInfoRecieved)
local PurchaseCompleteRecieved = require(PurchasePrompt.Actions.PurchaseCompleteRecieved)
local ErrorOccurred = require(PurchasePrompt.Actions.ErrorOccurred)
local PromptNativeUpsellSuggestions = require(PurchasePrompt.Actions.PromptNativeUpsellSuggestions)

require(PurchasePrompt.types)

local PurchaseFlow = require(PurchasePrompt.Enums.PurchaseFlow)
local UpsellFlow = require(PurchasePrompt.Enums.UpsellFlow)
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)
local PromptState = require(PurchasePrompt.Enums.PromptState)
local RequestType = require(PurchasePrompt.Enums.RequestType)
local Counter = require(PurchasePrompt.Enums.Counter)
local sendCounter = require(PurchasePrompt.Thunks.sendCounter)

require(PurchasePrompt.Models.RobuxUpsell)

local getRobuxUpsellSuggestions = require(PurchasePrompt.Network.getRobuxUpsellSuggestions)
local getBalanceInfo = require(PurchasePrompt.Network.getBalanceInfo)
local Network = require(PurchasePrompt.Services.Network)
local Analytics = require(PurchasePrompt.Services.Analytics)
local ExternalSettings = require(PurchasePrompt.Services.ExternalSettings)
local completeRequest = require(PurchasePrompt.Thunks.completeRequest)
local getPlayerPrice = require(PurchasePrompt.Utils.getPlayerPrice)
local hasPendingRequest = require(PurchasePrompt.Utils.hasPendingRequest)
local getPaymentPlatform = require(PurchasePrompt.Utils.getPaymentPlatform)
local isEligibleForRobuxUpsellPlusButton = require(PurchasePrompt.Utils.isEligibleForRobuxUpsellPlusButton)
local selectPrice = require(PurchasePrompt.Selectors.selectPrice)
local getUpsellFlow = require(PurchasePrompt.NativeUpsell.getUpsellFlow)
local Thunk = require(PurchasePrompt.Thunk)
local FFlagAXMISWithBlackbird = require(PurchasePrompt.Parent.SharedFlags).FFlagAXMISWithBlackbird
local u121 = game:DefineFastFlag("AddUnifiedPurchaseRobuxUpsellCompletedTelemetry", false)
local logUnifiedPurchaseTelemetryCounter = require(PurchasePrompt.Utils.logUnifiedPurchaseTelemetryCounter)
local UnifiedPurchaseTelemetry = require(PurchasePrompt.Events.UnifiedPurchaseTelemetry)
local purchaseItem = require(script.Parent.purchaseItem)
local u140 = game:DefineFastInt("UpsellAccountBalanceRetryAttemps", 3)
local u146 = game:DefineFastInt("UpsellAccountBalanceRetryIntervalSec", 1)
local u147 = {Analytics, Network, ExternalSettings}

local function restartUpsell(a1, a2, a3, a4, a5)
    -- Line: 54
    -- upvalues: getRobuxUpsellSuggestions (val), isEligibleForRobuxUpsellPlusButton (val), selectPrice (val)
    -- upvalues: hasPendingRequest (val), PromptNativeUpsellSuggestions (val), sendCounter (val), Counter (val)
    -- upvalues: SetPromptState (val), PromptState (val)
    local v1 = a1:getState()
    return (getRobuxUpsellSuggestions(a3, a4, a5, isEligibleForRobuxUpsellPlusButton(v1.isUserEligibleForUnifiedPurchaseFlow, v1.robloxSubscriptionProducts, v1.productPayload, selectPrice(v1), v1.promptRequest.requestType))):andThen(
        function(a1_2)
            -- Line: 69
            -- upvalues: hasPendingRequest (upval), a1 (val), PromptNativeUpsellSuggestions (upval), sendCounter (upval)
            -- upvalues: Counter (upval)
            if not hasPendingRequest(a1:getState()) then
                return
            end

            a1:dispatch((PromptNativeUpsellSuggestions(a1_2.products, 1, a1_2.virtualItemBadgeType, a1_2.experimentVariant)))
            a1:dispatch((sendCounter(Counter.UpsellModalShownAgain)))
        end,
        function()
            -- Line: 84
            -- upvalues: hasPendingRequest (upval), a1 (val), SetPromptState (upval), PromptState (upval)
            -- upvalues: sendCounter (upval), Counter (upval)
            if not hasPendingRequest(a1:getState()) then
                return
            end

            a1:dispatch((SetPromptState(PromptState.LargeRobuxUpsell)))
            a1:dispatch((sendCounter(Counter.UpsellGenericModalShownAgain)))
        end
    )
end

function retryAfterUpsell(a1)
    -- Line: 95
    -- upvalues: u140 (val), Thunk (val), u147 (val), Analytics (val), Network (val), ExternalSettings (val)
    -- upvalues: getUpsellFlow (val), RequestType (val), PromptState (val), FFlagAXMISWithBlackbird (val)
    -- upvalues: PurchaseCompleteRecieved (val), completeRequest (val), PurchaseFlow (val), SetPromptState (val)
    -- upvalues: getBalanceInfo (val), getPlayerPrice (val), hasPendingRequest (val), getPaymentPlatform (val)
    -- upvalues: BalanceInfoRecieved (val), UpsellFlow (val), restartUpsell (val), ErrorOccurred (val)
    -- upvalues: PurchaseError (val), sendCounter (val), Counter (val), u121 (val)
    -- upvalues: logUnifiedPurchaseTelemetryCounter (val), UnifiedPurchaseTelemetry (val), purchaseItem (val)
    -- upvalues: u146 (val), retryAfterUpsell (val)
    -- types: a1: number?
    local u2 = a1

    if not u2 then
        u2 = u140
    end

    return Thunk.new(
        script.Name,
        u147,
        function(a1, a2)
            -- Line: 98
            -- upvalues: Analytics (upval), Network (upval), ExternalSettings (upval), getUpsellFlow (upval)
            -- upvalues: RequestType (upval), PromptState (upval), FFlagAXMISWithBlackbird (upval)
            -- upvalues: PurchaseCompleteRecieved (upval), completeRequest (upval), PurchaseFlow (upval)
            -- upvalues: SetPromptState (upval), getBalanceInfo (upval), getPlayerPrice (upval)
            -- upvalues: hasPendingRequest (upval), getPaymentPlatform (upval), BalanceInfoRecieved (upval)
            -- upvalues: UpsellFlow (upval), restartUpsell (upval), ErrorOccurred (upval), PurchaseError (upval)
            -- upvalues: sendCounter (upval), Counter (upval), u121 (upval), logUnifiedPurchaseTelemetryCounter (upval)
            -- upvalues: UnifiedPurchaseTelemetry (upval), purchaseItem (upval), u2 (val), u146 (upval)
            -- upvalues: retryAfterUpsell (upval)
            local u3 = a2[Analytics]
            local u5 = a2[Network]
            local u7 = a2[ExternalSettings]
            local v1 = a1:getState()
            local requestType = v1.promptRequest.requestType
            local promptState = v1.promptState
            local purchaseFlow = v1.purchaseFlow
            local u18 = getUpsellFlow(u7.getPlatform())

            if requestType == RequestType.None then
                return
            end

            if promptState ~= PromptState.UpsellInProgress
                and promptState ~= PromptState.PollingBalance then
                return
            end

            if requestType == RequestType.Subscription then
                if promptState == PromptState.UpsellInProgress then
                    a1:dispatch((PurchaseCompleteRecieved()))
                    a1:dispatch((completeRequest()))

                    return
                end

                return
            end

            if FFlagAXMISWithBlackbird and requestType == RequestType.RobuxUpsell then
                if promptState ~= PromptState.UpsellInProgress then
                    return
                end

                a1:dispatch((PurchaseCompleteRecieved()))
                a1:dispatch((completeRequest()))

                return
            end

            if purchaseFlow == PurchaseFlow.RobuxUpsellV2
                or purchaseFlow == PurchaseFlow.LargeRobuxUpsell then
                a1:dispatch((SetPromptState(PromptState.PollingBalance)))
            end

            return ((getBalanceInfo(u5, u7, false)):andThen(function(a1_2)
                -- Line: 131
                -- upvalues: a1 (val), getPlayerPrice (upval), hasPendingRequest (upval), getPaymentPlatform (upval)
                -- upvalues: u7 (val), BalanceInfoRecieved (upval), purchaseFlow (val), PurchaseFlow (upval), u18 (val)
                -- upvalues: UpsellFlow (upval), restartUpsell (upval), u5 (val), ErrorOccurred (upval)
                -- upvalues: PurchaseError (upval), sendCounter (upval), Counter (upval), u121 (upval)
                -- upvalues: logUnifiedPurchaseTelemetryCounter (upval), UnifiedPurchaseTelemetry (upval)
                -- upvalues: purchaseItem (upval), u2 (upval), u146 (upval), retryAfterUpsell (upval), u3 (val)
                local v1 = a1:getState()
                local v2 = v1.accountInfo.membershipType == 4
                local v3 = getPlayerPrice(v1.productInfo, v2)

                if not hasPendingRequest(a1:getState()) then
                    return
                end

                local v4 = getPaymentPlatform(u7.getPlatform())
                local balance = v1.accountInfo.balance
                local robux = a1_2.robux

                a1:dispatch((BalanceInfoRecieved(a1_2)))

                if balance == robux then
                    if u2 > 0 then
                        local v5 = u146
                        delay(
                            v5,
                            function() -- Line: 172; upvalues: a1 (upval), retryAfterUpsell (upval), u2 (upval)
                                a1:dispatch((retryAfterUpsell(u2 - 1)))
                            end
                        )

                        return
                    end

                    u3.signalFailedPurchasePostUpsell()

                    if u18 ~= UpsellFlow.Web then
                        a1:dispatch((ErrorOccurred(PurchaseError.InvalidFunds)))
                    else
                        restartUpsell(a1, u5, v3, robux, v4)
                    end

                    if u121 and v1.purchaseAnalyticsMetadata then
                        local purchaseAnalyticsMetadata_2 = v1.purchaseAnalyticsMetadata
                        logUnifiedPurchaseTelemetryCounter(UnifiedPurchaseTelemetry.UnifiedRobuxUpsellRobuxPurchaseFailedCounter, purchaseAnalyticsMetadata_2.surface, purchaseAnalyticsMetadata_2.productType)
                    end

                    return
                end

                if v3 ~= nil and robux < v3 then
                    if purchaseFlow ~= PurchaseFlow.LargeRobuxUpsell and u18 ~= UpsellFlow.Web then
                        a1:dispatch((ErrorOccurred(PurchaseError.InvalidFunds)))
                        a1:dispatch((sendCounter(Counter.UpsellFailedNotEnoughRobux)))

                        return
                    end

                    return restartUpsell(a1, u5, v3, robux, v4)
                end

                if u121 and v1.purchaseAnalyticsMetadata then
                    local purchaseAnalyticsMetadata = v1.purchaseAnalyticsMetadata
                    logUnifiedPurchaseTelemetryCounter(UnifiedPurchaseTelemetry.UnifiedRobuxUpsellRobuxPurchaseCompletedCounter, purchaseAnalyticsMetadata.surface, purchaseAnalyticsMetadata.productType)
                end

                a1:dispatch((purchaseItem()))
            end)):catch(function(a1_2) -- Line: 198; upvalues: a1 (val), ErrorOccurred (upval)
                a1:dispatch((ErrorOccurred(a1_2)))
            end)
        end
    )
end

return retryAfterUpsell