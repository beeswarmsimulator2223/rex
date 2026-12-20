-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Store.Selectors.selectErrorMetadata
-- Decompile time: 0.44 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
require(BulkPurchaseApp.Store.Types)

return function(a1) -- Line: 7
    return a1.errorMetadata
end