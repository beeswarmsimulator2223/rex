-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.launchRobuxUpsell
-- Decompile time: 21.07 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Players = game:GetService("Players")
local ErrorOccurred = require(PurchasePrompt.Actions.ErrorOccurred)
local SetPromptState = require(PurchasePrompt.Actions.SetPromptState)
local UpsellFlow = require(PurchasePrompt.Enums.UpsellFlow)
local PromptState = require(PurchasePrompt.Enums.PromptState)
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)

require(PurchasePrompt.Enums.PurchaseFlow)

local getUpsellFlow = require(PurchasePrompt.NativeUpsell.getUpsellFlow)
local Constants = require(PurchasePrompt.Misc.Constants)
local postPurchaseWarningAcknowledge = require(PurchasePrompt.Network.postPurchaseWarningAcknowledge)
local Analytics = require(PurchasePrompt.Services.Analytics)
local ExternalSettings = require(PurchasePrompt.Services.ExternalSettings)
local Network = require(PurchasePrompt.Services.Network)
local PlatformInterface = require(PurchasePrompt.Services.PlatformInterface)
local Thunk = require(PurchasePrompt.Thunk)
local Promise = require(PurchasePrompt.Promise)
local getAppFeaturePolicies = (require(Parent.UniversalAppPolicy)).getAppFeaturePolicies
local GetFStringVNGWebshopUrl = require(Parent.SharedFlags).GetFStringVNGWebshopUrl
local retryAfterUpsell = require(script.Parent.retryAfterUpsell)
local IAPExperience = require(Parent.IAPExperience)
local PreparePaymentCheck = IAPExperience.PreparePaymentCheck
local GetEnableConsolePreparePaymentCheck = IAPExperience.GetEnableConsolePreparePaymentCheck
local SelectedRobuxPackage = require(PurchasePrompt.Utils.SelectedRobuxPackage)
local DesktopUpsellExperiment = IAPExperience.Utility.DesktopUpsellExperiment
local u93 = {Analytics, ExternalSettings, Network, PlatformInterface}

return function()
    -- Line: 41
    -- upvalues: Thunk (val), u93 (val), Analytics (val), ExternalSettings (val), Network (val), PlatformInterface (val)
    -- upvalues: getUpsellFlow (val), UpsellFlow (val), SelectedRobuxPackage (val)
    -- upvalues: GetEnableConsolePreparePaymentCheck (val), PreparePaymentCheck (val), ErrorOccurred (val)
    -- upvalues: PurchaseError (val), PromptState (val), postPurchaseWarningAcknowledge (val)
    -- upvalues: getAppFeaturePolicies (val), SetPromptState (val), GetFStringVNGWebshopUrl (val)
    -- upvalues: DesktopUpsellExperiment (val), Players (val), Promise (val), Constants (val), retryAfterUpsell (val)
    return Thunk.new(
        script.Name,
        u93,
        function(a1, a2)
            -- Line: 42
            -- upvalues: Analytics (upval), ExternalSettings (upval), Network (upval), PlatformInterface (upval)
            -- upvalues: getUpsellFlow (upval), UpsellFlow (upval), SelectedRobuxPackage (upval)
            -- upvalues: GetEnableConsolePreparePaymentCheck (upval), PreparePaymentCheck (upval), ErrorOccurred (upval)
            -- upvalues: PurchaseError (upval), PromptState (upval), postPurchaseWarningAcknowledge (upval)
            -- upvalues: getAppFeaturePolicies (upval), SetPromptState (upval), GetFStringVNGWebshopUrl (upval)
            -- upvalues: DesktopUpsellExperiment (upval), Players (upval), Promise (upval), Constants (upval)
            -- upvalues: retryAfterUpsell (upval)
            local u3 = a2[Analytics]
            local v1 = a2[ExternalSettings]
            local v2 = a2[Network]
            local u9 = a2[PlatformInterface]
            local v3 = a1:getState()
            local v4 = getUpsellFlow(v1.getPlatform())
            local v5 = false

            if v4 ~= UpsellFlow.Web then
                v5 = SelectedRobuxPackage.getRobuxProductId(v3)
            end

            local productId_2 = v3.productInfo.productId

            if GetEnableConsolePreparePaymentCheck() and not PreparePaymentCheck(v5) then
                a1:dispatch((ErrorOccurred(PurchaseError.NotEnoughRobuxNoUpsell)))
                return
            end

            if v3.promptState == PromptState.U13PaymentModal then
                u3.signalScaryModalConfirmed(productId_2, "U13PaymentModal", v5)
            elseif v3.promptState == PromptState.U13MonthlyThreshold1Modal then
                u3.signalScaryModalConfirmed(productId_2, "U13MonthlyThreshold1Modal", v5)
            elseif v3.promptState == PromptState.U13MonthlyThreshold2Modal then
                u3.signalScaryModalConfirmed(productId_2, "U13MonthlyThreshold2Modal", v5)
            elseif v3.promptState == PromptState.ParentalConsentWarningPaymentModal13To17 then
                u3.signalScaryModalConfirmed(productId_2, "ConfirmedParentalConsentWarningPaymentModal13To17", v5)
            end

            if v3.promptState == PromptState.U13PaymentModal then
                postPurchaseWarningAcknowledge.Post(v2, postPurchaseWarningAcknowledge.UserActionType.ConfirmedU13PaymentModal)
            elseif v3.promptState == PromptState.U13MonthlyThreshold1Modal then
                postPurchaseWarningAcknowledge.Post(v2, postPurchaseWarningAcknowledge.UserActionType.ConfirmedU13MonthlyThreshold1Modal)
            elseif v3.promptState == PromptState.U13MonthlyThreshold2Modal then
                postPurchaseWarningAcknowledge.Post(v2, postPurchaseWarningAcknowledge.UserActionType.ConfirmedU13MonthlyThreshold2Modal)
            elseif v3.promptState == PromptState.ParentalConsentWarningPaymentModal13To17 then
                postPurchaseWarningAcknowledge.Post(v2, postPurchaseWarningAcknowledge.UserActionType.ConfirmedParentalConsentWarningPaymentModal13To17)
            end

            if v1.getFFlagDisableRobuxUpsell() then
                a1:dispatch((ErrorOccurred(PurchaseError.NotEnoughRobuxNoUpsell)))
                return
            end

            if v4 == UpsellFlow.Web then
                u3.signalProductPurchaseUpsellConfirmed(productId_2, v3.requestType, SelectedRobuxPackage.getProductId(v3))

                if getAppFeaturePolicies().getRedirectBuyRobuxToVNG() then
                    if v3.promptState == PromptState.LeaveRobloxWarning then
                        ((v2.getVngShopUrl(v2)):andThen(function(a1_2)
                            -- Line: 112
                            -- upvalues: u9 (val), a1 (val), SetPromptState (upval), PromptState (upval)
                            u9.openVngStore(a1_2.vngShopRedirectUrl)
                            a1:dispatch((SetPromptState(PromptState.UpsellInProgress)))
                        end)):catch(function()
                            -- Line: 116
                            -- upvalues: u9 (val), GetFStringVNGWebshopUrl (upval), a1 (val), SetPromptState (upval)
                            -- upvalues: PromptState (upval)
                            u9.openVngStore(GetFStringVNGWebshopUrl())
                            a1:dispatch((SetPromptState(PromptState.UpsellInProgress)))
                        end)
                        return
                    end

                    a1:dispatch((SetPromptState(PromptState.LeaveRobloxWarning)))

                    return
                end

                local v6 = {analyticId = v3.purchaseFlowUUID}
                local v7 = DesktopUpsellExperiment.getVariant()

                if v7 == DesktopUpsellExperiment.variants.OpenRobuxStore then
                    u9.openRobuxStoreWithContext(v6, SelectedRobuxPackage.getProductId(v3))
                elseif v7 ~= DesktopUpsellExperiment.variants.OpenPaymentsPage then
                    u9.startRobuxUpsellWebByFlowWithContext(v6, v3.purchaseFlow, SelectedRobuxPackage.getProductId(v3))
                else
                    u9.openPaymentsPageWithContext(v6, SelectedRobuxPackage.getProductId(v3))
                end

                a1:dispatch((SetPromptState(PromptState.UpsellInProgress)))

                return
            end

            if v4 == UpsellFlow.Mobile then
                local v8 = SelectedRobuxPackage.getRobuxProductId(v3)
                local productId_3 = v3.productInfo.productId
                local requestType_3 = v3.requestType
                local LocalPlayer = Players.LocalPlayer

                u3.signalProductPurchaseUpsellConfirmed(productId_3, requestType_3, v8)

                if not game:GetEngineFeature("NativePurchaseWithLocalPlayer") then
                    u9.promptNativePurchase(LocalPlayer, v8)
                else
                    u9.promptNativePurchaseWithLocalPlayer(v8)
                end

                a1:dispatch((SetPromptState(PromptState.UpsellInProgress)))

                return
            end

            if v4 ~= UpsellFlow.Xbox then
                if v4 == UpsellFlow.Unavailable then
                    a1:dispatch((ErrorOccurred(PurchaseError.NotEnoughRobuxNoUpsell)))
                    return
                end

                warn("Need more Robux: platform not supported for Robux purchase")

                return
            end

            local u270 = SelectedRobuxPackage.getRobuxProductId(v3)
            local productId = v3.productInfo.productId
            local requestType = v3.requestType

            u3.signalProductPurchaseUpsellConfirmed(productId, requestType, u270)
            a1:dispatch((SetPromptState(PromptState.UpsellInProgress)))

            return (Promise.new(function(a1, a2) -- Line: 162; upvalues: u9 (val), u270 (val)
                local u2 = nil
                local success, err = pcall(function() -- Line: 168; upvalues: u2 (ref), u9 (upval), u270 (upval)
                    u2 = u9.beginPlatformStorePurchase(u270)
                end)

                if not success then
                    a2(err)
                else
                    a1(u2)
                end
            end)):andThen(function(a1_2)
                -- Line: 177
                -- upvalues: Constants (upval), u3 (val), productId (val), requestType (val), u270 (val), a1 (val)
                -- upvalues: retryAfterUpsell (upval), ErrorOccurred (upval), PurchaseError (upval)
                if a1_2 == Constants.PlatformPurchaseResult.PurchaseResult_Success then
                    u3.signalXboxInGamePurchaseSuccess(productId, requestType, u270)
                elseif a1_2 ~= Constants.PlatformPurchaseResult.PurchaseResult_UserCancelled then
                    u3.signalXboxInGamePurchaseFailure(productId, requestType, u270)
                else
                    u3.signalXboxInGamePurchaseCanceled(productId, requestType, u270)
                end

                if a1_2 ~= Constants.PlatformPurchaseResult.PurchaseResult_Success
                    and a1_2 ~= Constants.PlatformPurchaseResult.PurchaseResult_RobuxUpdated then
                    return a1:dispatch((ErrorOccurred(PurchaseError.UnknownFailure)))
                end

                return a1:dispatch((retryAfterUpsell()))
            end)
        end
    )
end