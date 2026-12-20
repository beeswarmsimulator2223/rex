-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Store.Selectors.selectRobuxSpent
-- Decompile time: 0.78 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
require(BulkPurchaseApp.Store.Types)

return function(a1) -- Line: 7
    local v1 = 0

    if a1.itemData and a1.itemStatuses then
        for i, j in a1.itemData do
            if a1.itemStatuses[j.id] == Enum.MarketplaceItemPurchaseStatus.Success then
                v1 = v1 + j.priceRobux
            end
        end
    end

    return v1
end