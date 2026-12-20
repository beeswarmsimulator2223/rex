-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.initiatePurchasePrecheck
-- Decompile time: 6.36 ms

local Parent = script.Parent.Parent
game:GetService("UserInputService")

local SetButtonState = require(Parent.Actions.SetButtonState)
local PurchaseWarning = require(Parent.Enums.PurchaseWarning)
local ButtonState = require(Parent.Enums.ButtonState)
local UpsellFlow = require(Parent.Enums.UpsellFlow)
local Network = require(Parent.Services.Network)
local getPurchaseWarning = require(Parent.Network.getPurchaseWarning)
local getUpsellFlow = require(Parent.NativeUpsell.getUpsellFlow)
local Analytics = require(Parent.Services.Analytics)
local ExternalSettings = require(Parent.Services.ExternalSettings)
local Thunk = require(Parent.Thunk)
local SelectedRobuxPackage = require(Parent.Utils.SelectedRobuxPackage)
local resolvePurchasePrecheck = require(script.Parent.resolvePurchasePrecheck)

require(Parent.Actions.SetPromptState)
require(Parent.Enums.PromptState)

local u64 = {Analytics, Network, ExternalSettings}

return function()
    -- Line: 28
    -- upvalues: Thunk (val), u64 (val), Analytics (val), Network (val), ExternalSettings (val)
    -- upvalues: resolvePurchasePrecheck (val), PurchaseWarning (val), getUpsellFlow (val), SelectedRobuxPackage (val)
    -- upvalues: UpsellFlow (val), SetButtonState (val), ButtonState (val), getPurchaseWarning (val)
    return Thunk.new(
        script.Name,
        u64,
        function(a1, a2)
            -- Line: 29
            -- upvalues: Analytics (upval), Network (upval), ExternalSettings (upval), resolvePurchasePrecheck (upval)
            -- upvalues: PurchaseWarning (upval), getUpsellFlow (upval), SelectedRobuxPackage (upval)
            -- upvalues: UpsellFlow (upval), SetButtonState (upval), ButtonState (upval), getPurchaseWarning (upval)
            local u42
            local v1 = a1:getState()
            local u6 = a2[Analytics]
            local v2 = a2[Network]
            local v3 = a2[ExternalSettings]

            if v3.isStudio() then
                return resolvePurchasePrecheck(PurchaseWarning.NoAction)
            end

            local v4 = getUpsellFlow(v3.getPlatform())
            local productId = v1.productInfo.productId
            local u26 = SelectedRobuxPackage.getRobuxProductId(v1)
            local v5 = v1.accountInfo.membershipType == 4

            if v4 ~= UpsellFlow.Web then
                u42 = nil
            else
                u42 = SelectedRobuxPackage.getProductId(v1)
                u26 = nil
            end

            a1:dispatch((SetButtonState(ButtonState.Disabled)))

            return (((getPurchaseWarning(v2, u26, u42, v5)):andThen(function(a1_2)
                -- Line: 57
                -- upvalues: a1 (val), SetButtonState (upval), ButtonState (upval), u6 (val), productId (val), u26 (ref)
                -- upvalues: u42 (ref), resolvePurchasePrecheck (upval), PurchaseWarning (upval)
                a1:dispatch((SetButtonState(ButtonState.Enabled)))

                if a1_2 then
                    if a1_2.action == "U13PaymentModal" then
                        u6.signalScaryModalShown(productId, "U13PaymentModal", u26 or u42)
                        return a1:dispatch((resolvePurchasePrecheck(PurchaseWarning.U13PaymentModal)))
                    end

                    if a1_2.action == "U13MonthlyThreshold1Modal" then
                        u6.signalScaryModalShown(productId, "U13MonthlyThreshold1Modal", u26 or u42)
                        return a1:dispatch((resolvePurchasePrecheck(PurchaseWarning.U13MonthlyThreshold1Modal)))
                    end

                    if a1_2.action == "U13MonthlyThreshold2Modal" then
                        u6.signalScaryModalShown(productId, "U13MonthlyThreshold2Modal", u26 or u42)
                        return a1:dispatch((resolvePurchasePrecheck(PurchaseWarning.U13MonthlyThreshold2Modal)))
                    end

                    if a1_2.action == "ParentalConsentWarningPaymentModal13To17" then
                        u6.signalScaryModalShown(productId, "ParentalConsentWarningPaymentModal13To17", u26 or u42)
                        return a1:dispatch((resolvePurchasePrecheck(PurchaseWarning.ParentalConsentWarningPaymentModal13To17)))
                    end
                end

                a1:dispatch((resolvePurchasePrecheck(PurchaseWarning.NoAction)))
            end)):catch(function(a1_2)
                -- Line: 95
                -- upvalues: a1 (val), SetButtonState (upval), ButtonState (upval), resolvePurchasePrecheck (upval)
                -- upvalues: PurchaseWarning (upval)
                a1:dispatch((SetButtonState(ButtonState.Enabled)))
                a1:dispatch((resolvePurchasePrecheck(PurchaseWarning.NoAction)))
            end))
        end
    )
end