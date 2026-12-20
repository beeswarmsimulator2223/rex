-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.performDeveloperSubscriptionFiatPurchase
-- Decompile time: 2.48 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)
local Promise = require(PurchasePrompt.Promise)
local isEconomicRestrictionResponse = require(Parent.IAPExperience).Utility.isEconomicRestrictionResponse
local parseSubscriptionError = require(PurchasePrompt.Utils.parseSubscriptionError)

return function(a1, a2)
    -- Line: 11
    -- upvalues: isEconomicRestrictionResponse (val), Promise (val), parseSubscriptionError (val), PurchaseError (val)
    -- types: a2: string
    return (a1.performSubscriptionPurchase(a2, "")):andThen(
        function(a1) -- Line: 12; upvalues: isEconomicRestrictionResponse (upval), Promise (upval)
            if isEconomicRestrictionResponse(a1) then
                return Promise.reject(a1)
            end

            return Promise.resolve(a1)
        end,
        function(a1) -- Line: 18; upvalues: Promise (upval), parseSubscriptionError (upval), PurchaseError (upval)
            if type(a1) == "string" then
                return Promise.reject(parseSubscriptionError(a1))
            end

            return Promise.reject(PurchaseError.UnknownFailure)
        end
    )
end