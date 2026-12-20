-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Store.Selectors.selectResultItems
-- Decompile time: 2.55 ms

local v1
local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")

require(BulkPurchaseApp.Store.Types)

local function getMarketPlaceProductTypeFromItemType(a1) -- Line: 8; types: a1: string
    if a1 == "AvatarBundle" then
        return Enum.MarketplaceProductType.AvatarBundle
    end

    return Enum.MarketplaceProductType.AvatarAsset
end

return function(a1) -- Line: 16
    local v1 = {}

    if a1.itemData then
        local AvatarBundle, SystemError, v2
        local v3 = nil
        local v4 = nil

        for i, j in a1.itemData, v3, v4 do
            v2 = {id = j.id}
            AvatarBundle = if j.type ~= "AvatarBundle" then
                Enum.MarketplaceProductType.AvatarAsset
            else
                Enum.MarketplaceProductType.AvatarBundle
            v2.type = AvatarBundle
            SystemError = v5.itemStatuses and v5.itemStatuses[j.id]
                or Enum.MarketplaceItemPurchaseStatus.SystemError
            v2.status = SystemError

            table.insert(v1, v2)
        end
    end

    return v1
end