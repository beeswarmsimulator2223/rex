-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameFilters.GameFilters.DataStore.useGameFiltersSelector
-- Decompile time: 0.92 ms

local GameFilters = script:FindFirstAncestor("GameFilters")
local Parent = GameFilters.Parent

require(Parent.DiscoveryTypes)

local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local GameFiltersReducer = require(GameFilters.DataStore.GameFiltersReducer)

return function(a1) -- Line: 9; upvalues: useSelector (val), GameFiltersReducer (val); types: a1: string
    return (useSelector(function(a1_2) -- Line: 10; upvalues: GameFiltersReducer (upval), a1 (val)
        return a1_2.Personalization[GameFiltersReducer.key][a1]
    end))
end