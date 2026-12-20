-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Features.BulkPurchaseRequest.Utils.filterPurchasableItems
-- Decompile time: 0.93 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
require(BulkPurchaseApp.Store.Types)

local PurchasableStateEnum = require(BulkPurchaseApp.Enums.PurchasableStateEnum)

return function(a1) -- Line: 8; upvalues: PurchasableStateEnum (val); types: a1: table
    local v1 = {}

    for i, j in a1 do
        if j.purchasableState == PurchasableStateEnum.Purchasable then
            table.insert(v1, j)
        end
    end

    return v1
end