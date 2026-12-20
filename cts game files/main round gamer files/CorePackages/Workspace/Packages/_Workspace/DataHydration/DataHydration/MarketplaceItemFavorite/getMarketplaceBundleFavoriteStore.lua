-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.MarketplaceItemFavorite.getMarketplaceBundleFavoriteStore
-- Decompile time: 1.65 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Signals = require(Parent.Signals)
local createMarketplaceItemFavoriteStore = require(script.Parent.createMarketplaceItemFavoriteStore)
local getMarketplaceBundleStore = require(DataHydration.MarketplaceBundle.getMarketplaceBundleStore)

return Signals.createComputed(function()
    -- Line: 9
    -- upvalues: createMarketplaceItemFavoriteStore (val), getMarketplaceBundleStore (val)
    return createMarketplaceItemFavoriteStore({
        itemType = "Bundle",
        getFavoriteCount = function(a1) -- Line: 12; upvalues: getMarketplaceBundleStore (upval); types: a1: string
            local v1 = getMarketplaceBundleStore(false).getMarketplaceBundleInfo(a1).data(false)

            if v1 then
                return v1.favoriteCount
            end

            return nil
        end,
        setFavoriteCount = function(a1, a2) -- Line: 16; upvalues: getMarketplaceBundleStore (upval); types: a1: string, a2: number
            (getMarketplaceBundleStore(false)).updateMarketplaceBundleInfo(
                a1,
                {favoriteCount = a2}
            )
        end,
    })
end)