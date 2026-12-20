-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameFilters.GameFilters.DataStore.updateGameFiltersData
-- Decompile time: 1.32 ms

local GameFilters = script:FindFirstAncestor("GameFilters")
local Parent = GameFilters.Parent

require(Parent.DiscoveryTypes)

local GameFilterModel = require(GameFilters.DataStore.GameFilterModel)
local SetGameFilters = require(GameFilters.DataStore.SetGameFilters)

return function(a1, a2, a3) -- Line: 9; upvalues: GameFilterModel (val), SetGameFilters (val)
    if not a3 or #a3 == 0 then
        warn("Found no filters in this sort")
    end

    local v1 = {}

    for i, j in a3 do
        table.insert(v1, (GameFilterModel.fromExploreJsonData(j)))
    end

    a1:dispatch((SetGameFilters(a2, v1, (tick()))))
end