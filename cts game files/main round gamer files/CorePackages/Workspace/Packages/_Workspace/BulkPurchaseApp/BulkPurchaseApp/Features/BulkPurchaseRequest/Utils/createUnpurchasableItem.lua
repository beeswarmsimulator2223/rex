-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Features.BulkPurchaseRequest.Utils.createUnpurchasableItem
-- Decompile time: 0.92 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
require(BulkPurchaseApp.Store.Types)
require(script.Parent.Parent.BulkPurchaseRequestUnpurchasableItem)

local PurchasableStateToItemPurchaseStatusMap = require(BulkPurchaseApp.Enums.PurchasableStateToItemPurchaseStatusMap)
local getThumbnailUrl = require(BulkPurchaseApp.Utils.getThumbnailUrl)

return function(a1) -- Line: 12; upvalues: getThumbnailUrl (val), PurchasableStateToItemPurchaseStatusMap (val)
    local v1 = {
        id = a1.id,
        name = a1.name,
        image = getThumbnailUrl(a1.id, a1.type),
    }
    local SystemError = PurchasableStateToItemPurchaseStatusMap[a1.purchasableState]
        or Enum.MarketplaceItemPurchaseStatus.SystemError
    v1.status = SystemError

    return v1
end