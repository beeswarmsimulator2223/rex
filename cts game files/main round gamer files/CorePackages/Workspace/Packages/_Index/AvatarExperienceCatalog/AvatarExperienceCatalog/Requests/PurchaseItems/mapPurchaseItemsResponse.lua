-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Requests.PurchaseItems.mapPurchaseItemsResponse
-- Decompile time: 1.89 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCatalog")).Parent
local getTryOnItemReducerKey = require(Parent.AvatarExperienceCommon).Utils.getTryOnItemReducerKey

return function(a1) -- Line: 9; upvalues: getTryOnItemReducerKey (val)
    local Name, assetId, v1, v2, v3
    local v4 = {}
    local v5 = nil
    local v6 = nil

    for i, j in a1.fulfillmentGroups, v5, v6 do
        v2 = nil
        v3 = nil

        for k, n in j.lineItems, v2, v3 do
            assetId = if not n.assetId then n.bundleId else n.assetId
            Name = if not n.assetId then
                Enum.AvatarItemType.Bundle.Name
            else
                Enum.AvatarItemType.Asset.Name

            if assetId and Name then
                v1 = getTryOnItemReducerKey(assetId, Name)
                v4[v1] = {
                    collectibleProductId = n.collectibleProductId,
                    agreedPriceRobux = n.agreedPriceRobux,
                    assetId = n.assetId,
                    bundleId = n.bundleId,
                    status = n.status,
                    errorReason = n.errorReason,
                }
            end
        end
    end

    return {status = a1.status, lineItems = v4}
end