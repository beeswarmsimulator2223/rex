-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Reducers.Favorites
-- Decompile time: 0.47 ms

local Parent = script.Parent
return (require((game:GetService("CorePackages")).Packages.Rodux)).combineReducers({
    assets = require(Parent.FavoriteAssets),
    bundles = require(Parent.FavoriteBundles),
})