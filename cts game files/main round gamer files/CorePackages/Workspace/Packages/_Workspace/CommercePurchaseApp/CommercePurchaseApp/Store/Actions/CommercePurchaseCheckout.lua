-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CommercePurchaseApp.CommercePurchaseApp.Store.Actions.CommercePurchaseCheckout
-- Decompile time: 0.47 ms

return require((script:FindFirstAncestor("CommercePurchaseApp")).Parent.Rodux).makeActionCreator(
    "CommercePurchaseCheckout",
    function(a1) -- Line: 10; types: a1: string
        return {checkoutSessionId = a1}
    end
)