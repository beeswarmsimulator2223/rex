-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.performDeveloperSubscriptionRobuxPurchase
-- Decompile time: 1.17 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)
local Promise = require(PurchasePrompt.Promise)
local parseSubscriptionError = require(PurchasePrompt.Utils.parseSubscriptionError)

return function(a1, a2, a3)
    -- Line: 9
    -- upvalues: Promise (val), parseSubscriptionError (val), PurchaseError (val)
    -- types: a2: string, a3: number
    return (a1.performDeveloperSubscriptionRobuxPurchase(a2, a3)):andThen(
        function() -- Line: 10; upvalues: Promise (upval)
            return Promise.resolve()
        end,
        function(a1) -- Line: 12; upvalues: Promise (upval), parseSubscriptionError (upval), PurchaseError (upval)
            if type(a1) == "string" then
                return Promise.reject(parseSubscriptionError(a1))
            end

            return Promise.reject(PurchaseError.UnknownFailure)
        end
    )
end