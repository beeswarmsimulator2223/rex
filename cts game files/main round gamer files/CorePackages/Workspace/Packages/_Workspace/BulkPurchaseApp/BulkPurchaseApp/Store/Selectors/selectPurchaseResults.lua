-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Store.Selectors.selectPurchaseResults
-- Decompile time: 0.70 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local selectRobuxSpent = require(BulkPurchaseApp.Store.Selectors.selectRobuxSpent)
local selectResultItems = require(BulkPurchaseApp.Store.Selectors.selectResultItems)

require(BulkPurchaseApp.Store.Types)

return function(a1) -- Line: 14; upvalues: selectRobuxSpent (val), selectResultItems (val)
    return {RobuxSpent = selectRobuxSpent(a1), Items = selectResultItems(a1)}
end