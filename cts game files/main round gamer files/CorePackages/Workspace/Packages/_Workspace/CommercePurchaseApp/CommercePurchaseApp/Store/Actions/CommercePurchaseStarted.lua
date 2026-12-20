-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CommercePurchaseApp.CommercePurchaseApp.Store.Actions.CommercePurchaseStarted
-- Decompile time: 0.53 ms

return require((script:FindFirstAncestor("CommercePurchaseApp")).Parent.Rodux).makeActionCreator(
    "CommercePurchaseStarted",
    function(a1) -- Line: 10; types: a1: string
        return {commerceProductId = a1}
    end
)