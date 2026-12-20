-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.resolvePurchasePrecheck
-- Decompile time: 3.00 ms

local Parent = script.Parent.Parent
local SetPromptState = require(Parent.Actions.SetPromptState)
local PromptState = require(Parent.Enums.PromptState)
local PurchaseWarning = require(Parent.Enums.PurchaseWarning)
local launchRobuxUpsell = require(Parent.Thunks.launchRobuxUpsell)
local Thunk = require(Parent.Thunk)

return function(a1)
    -- Line: 9
    -- upvalues: Thunk (val), PurchaseWarning (val), SetPromptState (val), PromptState (val), launchRobuxUpsell (val)
    return Thunk.new(
        script.Name,
        {},
        function(a1_2, a2)
            -- Line: 10
            -- upvalues: a1 (val), PurchaseWarning (upval), SetPromptState (upval), PromptState (upval)
            -- upvalues: launchRobuxUpsell (upval)
            if a1 == PurchaseWarning.U13PaymentModal then
                return a1_2:dispatch((SetPromptState(PromptState.U13PaymentModal)))
            end

            if a1 == PurchaseWarning.U13MonthlyThreshold1Modal then
                return a1_2:dispatch((SetPromptState(PromptState.U13MonthlyThreshold1Modal)))
            end

            if a1 == PurchaseWarning.RequireEmailVerification then
                return a1_2:dispatch((SetPromptState(PromptState.RequireEmailVerification)))
            end

            if a1 == PurchaseWarning.U13MonthlyThreshold2Modal then
                return a1_2:dispatch((SetPromptState(PromptState.U13MonthlyThreshold2Modal)))
            end

            if a1 == PurchaseWarning.ParentalConsentWarningPaymentModal13To17 then
                return a1_2:dispatch((SetPromptState(PromptState.ParentalConsentWarningPaymentModal13To17)))
            end

            return a1_2:dispatch((launchRobuxUpsell()))
        end
    )
end