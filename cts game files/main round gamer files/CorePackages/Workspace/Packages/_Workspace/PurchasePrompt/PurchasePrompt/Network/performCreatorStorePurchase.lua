-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.performCreatorStorePurchase
-- Decompile time: 2.63 ms

local Parent = script.Parent.Parent
local PurchaseError = require(Parent.Enums.PurchaseError)

require(Parent.Misc.Constants)

local Promise = require(Parent.Promise)

return function(a1, a2, a3) -- Line: 7; upvalues: Promise (val), PurchaseError (val)
    return (a1.performCreatorStorePurchase(a2, a3)):andThen(
        function(a1) -- Line: 8; upvalues: Promise (upval), PurchaseError (upval)
            if a1.purchaseTransactionStatus ~= "PURCHASE_TRANSACTION_STATUS_ALREADY_OWNED"
                and a1.purchaseTransactionStatus ~= "PURCHASE_TRANSACTION_STATUS_SUCCESS" then
                return Promise.reject(PurchaseError.UnknownFailure)
            end

            return Promise.resolve(a1)
        end,
        function(a1) -- Line: 17; upvalues: Promise (upval), PurchaseError (upval)
            return Promise.reject(PurchaseError.UnknownFailure)
        end
    )
end