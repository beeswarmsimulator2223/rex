-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.MarketplaceItemFavorite.getMarketplaceAssetFavoriteStore
-- Decompile time: 1.71 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Signals = require(Parent.Signals)
local createMarketplaceItemFavoriteStore = require(script.Parent.createMarketplaceItemFavoriteStore)
local getMarketplaceAssetStore = require(DataHydration.MarketplaceAsset.getMarketplaceAssetStore)

return Signals.createComputed(function()
    -- Line: 9
    -- upvalues: createMarketplaceItemFavoriteStore (val), getMarketplaceAssetStore (val)
    return createMarketplaceItemFavoriteStore({
        itemType = "Asset",
        getFavoriteCount = function(a1) -- Line: 12; upvalues: getMarketplaceAssetStore (upval); types: a1: string
            local v1 = getMarketplaceAssetStore(false).getMarketplaceAssetInfo(a1).data(false)

            if v1 then
                return v1.favoriteCount
            end

            return nil
        end,
        setFavoriteCount = function(a1, a2) -- Line: 16; upvalues: getMarketplaceAssetStore (upval); types: a1: string, a2: number
            (getMarketplaceAssetStore(false)).updateMarketplaceAssetInfo(
                a1,
                {favoriteCount = a2}
            )
        end,
    })
end)