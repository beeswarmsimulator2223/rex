-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Features.BulkPurchaseRequest.Utils.createOwnedItem
-- Decompile time: 0.59 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
require(BulkPurchaseApp.Store.Types)
require(script.Parent.Parent.BulkPurchaseRequestOwnedItem)

local getThumbnailUrl = require(BulkPurchaseApp.Utils.getThumbnailUrl)

return function(a1) -- Line: 10; upvalues: getThumbnailUrl (val)
    return {
        id = a1.id,
        name = a1.name,
        image = getThumbnailUrl(a1.id, a1.type),
        ownedCount = a1.ownedCount,
    }
end