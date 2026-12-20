-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.parseDevProductPurchaseError
-- Decompile time: 0.87 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)

return function(a1) -- Line: 6; upvalues: PurchaseError (val)
    if PurchaseError.isMember(a1) then
        return a1
    end

    if type(a1) == "table" and a1.errorCode == "PendingProductsLimitExceeded" then
        return PurchaseError.PendingProductsLimitExceeded
    end

    return a1
end