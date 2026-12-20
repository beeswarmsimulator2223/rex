-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Reducers.FavoriteBundles
-- Decompile time: 1.09 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Cryo = require(CorePackages.Packages.Cryo)
local Parent_2 = script.Parent.Parent
local SetFavoriteBundle = require(Parent_2.Actions.SetFavoriteBundle)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetFavoriteBundle.name] = function(a1, a2) -- Line: 8; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {[a2.id] = a2.isFavorite}
    )
end

return createReducer(
    {},
    v1
)