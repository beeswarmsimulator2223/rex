-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.retryAfterUpsell
-- Decompile time: 33.81 ms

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
local purchaseItem = require(script.Parent.purchaseItem)
local u121 = game:DefineFastInt("UpsellAccountBalanceRetryAttemps", 3)
local u127 = game:DefineFastInt("UpsellAccountBalanceRetryIntervalSec", 1)
local v1 = game:DefineFastFlag("RetryAfterUpsellV2", false)
local retryAfterUpsellV2 = require(script.Parent.retryAfterUpsellV2)
local u144 = game:DefineFastFlag("AddUnifiedPurchaseRobuxUpsellCompletedTelemetry2", false)
local logUnifiedPurchaseTelemetryCounter = require(PurchasePrompt.Utils.logUnifiedPurchaseTelemetryCounter)
local UnifiedPurchaseTelemetry = require(PurchasePrompt.Events.UnifiedPurchaseTelemetry)
local FFlagAXMISWithBlackbird = (require(PurchasePrompt.Parent.SharedFlags)).FFlagAXMISWithBlackbird
local u158 = {Analytics, Network, ExternalSettings}

if v1 then
    return retryAfterUpsellV2
end

function retryAfterUpsell(a1)
    -- Line: 60
    -- upvalues: u121 (val), Thunk (val), u158 (val), Analytics (val), Network (val), ExternalSettings (val)
    -- upvalues: getUpsellFlow (val), RequestType (val), PromptState (val), FFlagAXMISWithBlackbird (val)
    -- upvalues: PurchaseCompleteRecieved (val), completeRequest (val), PurchaseFlow (val), SetPromptState (val)
    -- upvalues: getBalanceInfo (val), getPlayerPrice (val), hasPendingRequest (val), BalanceInfoRecieved (val)
    -- upvalues: getPaymentPlatform (val), getRobuxUpsellSuggestions (val), isEligibleForRobuxUpsellPlusButton (val)
    -- upvalues: selectPrice (val), PromptNativeUpsellSuggestions (val), sendCounter (val), Counter (val)
    -- upvalues: UpsellFlow (val), ErrorOccurred (val), PurchaseError (val), u144 (val)
    -- upvalues: logUnifiedPurchaseTelemetryCounter (val), UnifiedPurchaseTelemetry (val), purchaseItem (val)
    -- upvalues: u127 (val), retryAfterUpsell (val)
    local u4 = a1 or u121
    return (Thunk.new(
        script.Name,
        u158,
        function(a1, a2)
            -- Line: 63
            -- upvalues: Analytics (upval), Network (upval), ExternalSettings (upval), getUpsellFlow (upval)
            -- upvalues: RequestType (upval), PromptState (upval), FFlagAXMISWithBlackbird (upval)
            -- upvalues: PurchaseCompleteRecieved (upval), completeRequest (upval), PurchaseFlow (upval)
            -- upvalues: SetPromptState (upval), getBalanceInfo (upval), getPlayerPrice (upval)
            -- upvalues: hasPendingRequest (upval), BalanceInfoRecieved (upval), getPaymentPlatform (upval)
            -- upvalues: getRobuxUpsellSuggestions (upval), isEligibleForRobuxUpsellPlusButton (upval)
            -- upvalues: selectPrice (upval), PromptNativeUpsellSuggestions (upval), sendCounter (upval)
            -- upvalues: Counter (upval), UpsellFlow (upval), ErrorOccurred (upval), PurchaseError (upval), u144 (upval)
            -- upvalues: logUnifiedPurchaseTelemetryCounter (upval), UnifiedPurchaseTelemetry (upval)
            -- upvalues: purchaseItem (upval), u4 (ref), u127 (upval), retryAfterUpsell (upval)
            local u3 = a2[Analytics]
            local v1 = a2[Network]
            local u7 = a2[ExternalSettings]
            local v2 = a1:getState()
            local requestType = v2.promptRequest.requestType
            local promptState = v2.promptState
            local purchaseFlow = v2.purchaseFlow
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

            return ((getBalanceInfo(v1, u7, false)):andThen(function(a1_2)
                -- Line: 96
                -- upvalues: a1 (val), getPlayerPrice (upval), hasPendingRequest (upval), BalanceInfoRecieved (upval)
                -- upvalues: purchaseFlow (val), PurchaseFlow (upval), u7 (val), getPaymentPlatform (upval)
                -- upvalues: getRobuxUpsellSuggestions (upval), isEligibleForRobuxUpsellPlusButton (upval)
                -- upvalues: selectPrice (upval), PromptNativeUpsellSuggestions (upval), sendCounter (upval)
                -- upvalues: Counter (upval), SetPromptState (upval), PromptState (upval), u18 (val), UpsellFlow (upval)
                -- upvalues: ErrorOccurred (upval), PurchaseError (upval), u144 (upval)
                -- upvalues: logUnifiedPurchaseTelemetryCounter (upval), UnifiedPurchaseTelemetry (upval)
                -- upvalues: purchaseItem (upval), u4 (upval), u127 (upval), retryAfterUpsell (upval), u3 (val)
                local v1
                local v2 = a1:getState()
                local v3 = v2.accountInfo.membershipType == 4
                local v4 = getPlayerPrice(v2.productInfo, v3)

                if not hasPendingRequest(a1:getState()) then
                    return
                end

                local balance = v2.accountInfo.balance
                local robux = a1_2.robux

                a1:dispatch((BalanceInfoRecieved(a1_2)))

                local v5 = a1:getState()

                if balance == robux then
                    if u4 > 0 then
                        v1 = u127
                        delay(
                            v1,
                            function() -- Line: 179; upvalues: a1 (upval), retryAfterUpsell (upval), u4 (upval)
                                a1:dispatch((retryAfterUpsell(u4 - 1)))
                            end
                        )

                        return
                    end

                    u3.signalFailedPurchasePostUpsell()

                    if u18 ~= UpsellFlow.Web then
                        a1:dispatch((ErrorOccurred(PurchaseError.InvalidFunds)))
                    else
                        a1:dispatch((ErrorOccurred(PurchaseError.InvalidFundsUnknown)))
                    end

                    if u144 and v2.purchaseAnalyticsMetadata then
                        local purchaseAnalyticsMetadata_2 = v2.purchaseAnalyticsMetadata
                        logUnifiedPurchaseTelemetryCounter(UnifiedPurchaseTelemetry.UnifiedRobuxUpsellRobuxPurchaseFailedCounter, purchaseAnalyticsMetadata_2.surface, purchaseAnalyticsMetadata_2.productType)
                    end

                    return
                end

                if v4 ~= nil and robux < v4 then
                    if purchaseFlow == PurchaseFlow.LargeRobuxUpsell then
                        local v6 = u7.getPlatform()
                        v1 = getPaymentPlatform(v6)

                        return (getRobuxUpsellSuggestions(v4, robux, v1, isEligibleForRobuxUpsellPlusButton(v5.isUserEligibleForUnifiedPurchaseFlow, v5.robloxSubscriptionProducts, v5.productPayload, selectPrice(v5), v5.promptRequest.requestType))):andThen(
                            function(a1_2)
                                -- Line: 130
                                -- upvalues: hasPendingRequest (upval), a1 (upval)
                                -- upvalues: PromptNativeUpsellSuggestions (upval), sendCounter (upval), Counter (upval)
                                if not hasPendingRequest(a1:getState()) then
                                    return
                                end

                                a1:dispatch((PromptNativeUpsellSuggestions(a1_2.products, 1, a1_2.virtualItemBadgeType, a1_2.experimentVariant)))
                                a1:dispatch((sendCounter(Counter.UpsellModalShownAgain)))
                            end,
                            function()
                                -- Line: 145
                                -- upvalues: hasPendingRequest (upval), a1 (upval), SetPromptState (upval)
                                -- upvalues: PromptState (upval), sendCounter (upval), Counter (upval)
                                if not hasPendingRequest(a1:getState()) then
                                    return
                                end

                                a1:dispatch((SetPromptState(PromptState.LargeRobuxUpsell)))
                                a1:dispatch((sendCounter(Counter.UpsellGenericModalShownAgain)))
                            end
                        )
                    end

                    if u18 ~= UpsellFlow.Web then
                        a1:dispatch((ErrorOccurred(PurchaseError.InvalidFunds)))
                    else
                        a1:dispatch((ErrorOccurred(PurchaseError.InvalidFundsUnknown)))
                    end

                    a1:dispatch((sendCounter(Counter.UpsellFailedNotEnoughRobux)))

                    return
                end

                if u144 and v2.purchaseAnalyticsMetadata then
                    local purchaseAnalyticsMetadata = v2.purchaseAnalyticsMetadata
                    logUnifiedPurchaseTelemetryCounter(UnifiedPurchaseTelemetry.UnifiedRobuxUpsellRobuxPurchaseCompletedCounter, purchaseAnalyticsMetadata.surface, purchaseAnalyticsMetadata.productType)
                end

                a1:dispatch((purchaseItem()))
            end)):catch(function(a1_2) -- Line: 203; upvalues: a1 (val), ErrorOccurred (upval)
                a1:dispatch((ErrorOccurred(a1_2)))
            end)
        end
    ))
end

return retryAfterUpsell