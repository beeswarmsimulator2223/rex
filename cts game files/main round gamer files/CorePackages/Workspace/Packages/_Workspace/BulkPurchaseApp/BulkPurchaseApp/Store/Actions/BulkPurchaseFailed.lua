-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Store.Actions.BulkPurchaseFailed
-- Decompile time: 0.75 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local Rodux = require(Parent.Rodux)

require(BulkPurchaseApp.Enums.ErrorCodeEnum)

return Rodux.makeActionCreator(
    "BulkPurchaseFailed",
    function(a1, a2) -- Line: 15; types: a2: table?
        return {errorCode = a1, errorMetadata = a2}
    end
)