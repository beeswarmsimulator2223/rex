-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Network.deprecated_GetProductInfo
-- Decompile time: 1.00 ms

local Parent = script.Parent.Parent
local PurchaseError = require(Parent.Enums.PurchaseError)
local Promise = require(Parent.Promise)

return function(a1, a2, a3) -- Line: 6; upvalues: Promise (val), PurchaseError (val)
    return (a1.getProductInfo(a2, a3)):catch(function(a1) -- Line: 7; upvalues: Promise (upval), PurchaseError (upval)
        return Promise.reject(PurchaseError.UnknownFailureNoItemName)
    end)
end