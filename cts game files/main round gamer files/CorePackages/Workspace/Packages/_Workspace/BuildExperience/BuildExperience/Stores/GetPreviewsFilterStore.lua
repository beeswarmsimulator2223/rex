-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetPreviewsFilterStore
-- Decompile time: 0.84 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Signals = require(Parent.Signals)
local createMyCreationsFilterStore = require(BuildExperience.Stores.GetMyCreationsFilterStore.createMyCreationsFilterStore)
local GamesFilter = require(BuildExperience.Stores.GetMyCreationsFilterStore.GamesFilter)

return Signals.createComputed(function() -- Line: 11; upvalues: createMyCreationsFilterStore (val), GamesFilter (val)
    local v1 = createMyCreationsFilterStore()
    v1.setFilter({games = GamesFilter.SharedGames})

    return v1
end)