-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.resolveSubscriptionPromptState
-- Decompile time: 1.41 ms

local Parent = script.Parent.Parent
local SetPromptState = require(Parent.Actions.SetPromptState)
local ErrorOccurred = require(Parent.Actions.ErrorOccurred)
local SubscriptionPurchaseInfoReceived = require(Parent.Actions.SubscriptionPurchaseInfoReceived)
local PromptState = require(Parent.Enums.PromptState)
local PurchaseError = require(Parent.Enums.PurchaseError)
local Thunk = require(Parent.Thunk)

return function(a1)
    -- Line: 13
    -- upvalues: Thunk (val), SubscriptionPurchaseInfoReceived (val), ErrorOccurred (val), PurchaseError (val)
    -- upvalues: SetPromptState (val), PromptState (val)
    return Thunk.new(
        script.Name,
        nil,
        function(a1_2, a2)
            -- Line: 14
            -- upvalues: SubscriptionPurchaseInfoReceived (upval), a1 (val), ErrorOccurred (upval)
            -- upvalues: PurchaseError (upval), SetPromptState (upval), PromptState (upval)
            a1_2:dispatch((SubscriptionPurchaseInfoReceived(a1)))

            if a1.CanPurchase == false then
                return a1_2:dispatch((ErrorOccurred(PurchaseError.AlreadySubscribed)))
            end

            return a1_2:dispatch((SetPromptState(PromptState.PromptSubscriptionPurchase)))
        end
    )
end