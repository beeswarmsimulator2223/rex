-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CommercePurchaseApp.CommercePurchaseApp.Store.Selectors.selectCommerceProductId
-- Decompile time: 0.40 ms

local CommercePurchaseApp = script:FindFirstAncestor("CommercePurchaseApp")
require(CommercePurchaseApp.Store.Types)

return function(a1) -- Line: 7
    return a1.commercePurchaseState.commerceProductId
end