-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Store.Actions.BulkPurchaseSucceeded
-- Decompile time: 0.66 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local Rodux = require(Parent.Rodux)

require(BulkPurchaseApp.Enums.BulkPurchasePromptStateEnum)

return Rodux.makeActionCreator(
    "BulkPurchaseSucceeded",
    function(a1, a2) -- Line: 15; types: a2: table
        return {promptState = a1, itemStatuses = a2}
    end
)