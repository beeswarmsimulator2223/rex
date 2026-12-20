-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Store.Actions.BulkPurchaseStarted
-- Decompile time: 0.67 ms

return require((script:FindFirstAncestor("BulkPurchaseApp")).Parent.Rodux).makeActionCreator(
    "BulkPurchaseStarted",
    function(a1) -- Line: 12; types: a1: number
        return {balance = a1}
    end
)