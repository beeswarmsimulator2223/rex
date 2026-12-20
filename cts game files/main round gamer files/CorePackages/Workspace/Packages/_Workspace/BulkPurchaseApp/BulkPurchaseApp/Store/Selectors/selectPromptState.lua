-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Store.Selectors.selectPromptState
-- Decompile time: 0.62 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
require(BulkPurchaseApp.Store.Types)
require(BulkPurchaseApp.Enums.BulkPurchasePromptStateEnum)

return function(a1) -- Line: 9
    return a1.promptState
end