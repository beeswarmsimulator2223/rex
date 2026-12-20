-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Store.Selectors.selectErrorCode
-- Decompile time: 0.42 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
require(BulkPurchaseApp.Enums.ErrorCodeEnum)
require(BulkPurchaseApp.Store.Types)

return function(a1) -- Line: 8
    return a1.errorCode
end