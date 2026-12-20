-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.completeRequest
-- Decompile time: 8.38 ms

local Parent = script.Parent.Parent
local Players = game:GetService("Players")
local MarketplaceService = game:GetService("MarketplaceService")

game:GetService("CoreGui"):WaitForChild("RobloxGui")

local CompleteRequest = require(Parent.Actions.CompleteRequest)
local PromptState = require(Parent.Enums.PromptState)
local RequestType = require(Parent.Enums.RequestType)
local PurchaseError = require(Parent.Enums.PurchaseError)
local SelectedRobuxPackage = require(Parent.Utils.SelectedRobuxPackage)
local Counter = require(Parent.Enums.Counter)
local sendCounter = require(Parent.Thunks.sendCounter)
local Analytics = require(Parent.Services.Analytics)
local PublicBindables = require(Parent.Services.PublicBindables)
local Thunk = require(Parent.Thunk)
local FFlagEnableUnifiedPurchaseFlowForDevSubs = (require(Parent.Parent.SharedFlags)).FFlagEnableUnifiedPurchaseFlowForDevSubs
local u66 = {Analytics, PublicBindables}

return function()
    -- Line: 30
    -- upvalues: Thunk (val), u66 (val), Analytics (val), SelectedRobuxPackage (val), PromptState (val)
    -- upvalues: sendCounter (val), Counter (val), RequestType (val), Players (val), MarketplaceService (val)
    -- upvalues: PurchaseError (val), FFlagEnableUnifiedPurchaseFlowForDevSubs (val), PublicBindables (val)
    -- upvalues: CompleteRequest (val)
    return Thunk.new(
        script.Name,
        u66,
        function(a1, a2)
            -- Line: 31
            -- upvalues: Analytics (upval), SelectedRobuxPackage (upval), PromptState (upval), sendCounter (upval)
            -- upvalues: Counter (upval), RequestType (upval), Players (upval), MarketplaceService (upval)
            -- upvalues: PurchaseError (upval), FFlagEnableUnifiedPurchaseFlowForDevSubs (upval)
            -- upvalues: PublicBindables (upval), CompleteRequest (upval)
            local v1 = a2[Analytics]
            local v2 = a1:getState()
            local requestType = v2.promptRequest.requestType
            local purchaseError = v2.purchaseError
            local id = v2.promptRequest.id
            local hasCompletedPurchase = v2.hasCompletedPurchase
            local v3 = SelectedRobuxPackage.getRobuxProductId(v2)
            local productInfo = v2.productInfo and v2.productInfo.productId

            if v2.promptState == PromptState.U13PaymentModal then
                v1.signalScaryModalCanceled(productInfo, "U13PaymentModal", v3)
            elseif v2.promptState == PromptState.U13MonthlyThreshold1Modal then
                v1.signalScaryModalCanceled(productInfo, "U13MonthlyThreshold1Modal", v3)
            elseif v2.promptState == PromptState.U13MonthlyThreshold2Modal then
                v1.signalScaryModalCanceled(productInfo, "U13MonthlyThreshold2Modal", v3)
            elseif v2.promptState == PromptState.ParentalConsentWarningPaymentModal13To17 then
                v1.signalScaryModalCanceled(productInfo, "ParentalConsentWarningPaymentModal13To17", v3)
            end

            if v2.promptState == PromptState.PurchaseComplete then
                a1:dispatch((sendCounter(Counter.Success)))
            elseif v2.promptState ~= PromptState.Error then
                a1:dispatch((sendCounter(Counter.Cancelled)))
            else
                a1:dispatch((sendCounter(Counter.Failed)))
            end

            if requestType == RequestType.Product then
                local UserId = Players.LocalPlayer.UserId
                MarketplaceService:SignalPromptProductPurchaseFinished(UserId, id, hasCompletedPurchase)
            elseif requestType == RequestType.GamePass then
                MarketplaceService:SignalPromptGamePassPurchaseFinished(Players.LocalPlayer, id, hasCompletedPurchase)
            elseif requestType == RequestType.Bundle then
                MarketplaceService:SignalPromptBundlePurchaseFinished(Players.LocalPlayer, id, hasCompletedPurchase)
            elseif requestType == RequestType.Asset then
                MarketplaceService:SignalPromptPurchaseFinished(Players.LocalPlayer, id, hasCompletedPurchase)

                local assetTypeId = v2.productInfo.assetTypeId

                if hasCompletedPurchase and assetTypeId then
                    pcall(function()
                        -- Line: 74
                        -- upvalues: MarketplaceService (upval), Players (upval), assetTypeId (val)
                        MarketplaceService:SignalAssetTypePurchased(Players.LocalPlayer, assetTypeId)
                    end)
                end
            elseif requestType == RequestType.Subscription then
                MarketplaceService:SignalPromptSubscriptionPurchaseFinished(id, hasCompletedPurchase or purchaseError == PurchaseError.AlreadySubscribed)
            elseif FFlagEnableUnifiedPurchaseFlowForDevSubs and requestType == RequestType.DeveloperSubscription then
                MarketplaceService:SignalPromptSubscriptionPurchaseFinished(v2.promptRequest.subscriptionId, hasCompletedPurchase or purchaseError == PurchaseError.AlreadySubscribed)
            end

            local v4 = a2[PublicBindables].getWindowStateChangedBindable()

            if v4 then
                v4:Fire({isShown = false, hasCompletedPurchase = hasCompletedPurchase})
            end

            if v2.purchaseCallbacks.onFlowComplete then
                v2.purchaseCallbacks.onFlowComplete()
            end

            return a1:dispatch((CompleteRequest()))
        end
    )
end