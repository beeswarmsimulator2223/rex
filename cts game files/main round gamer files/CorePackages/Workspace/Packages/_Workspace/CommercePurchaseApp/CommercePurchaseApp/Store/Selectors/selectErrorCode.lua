-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CommercePurchaseApp.CommercePurchaseApp.Store.Selectors.selectErrorCode
-- Decompile time: 0.69 ms

local CommercePurchaseApp = script:FindFirstAncestor("CommercePurchaseApp")
require(CommercePurchaseApp.Enums.ErrorCodeEnum)
require(CommercePurchaseApp.Store.Types)

return function(a1) -- Line: 8
    return a1.commercePurchaseState.errorCode
end