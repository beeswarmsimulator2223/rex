-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.Favorites.FavoritesStoreTypes
-- Decompile time: 0.70 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(DataHydration.DataHydrationTypes)
require(Parent.Signals)

local t = require(Parent.t)

return {
    favoriteResponseValidator = t.interface({isFavorited = t.optional(t.boolean)}),
}