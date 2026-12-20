-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameFilters.GameFilters.DataStore.GameFiltersReducer
-- Decompile time: 0.96 ms

local GameFilters = script:FindFirstAncestor("GameFilters")
local SetGameFilters = require(GameFilters.DataStore.SetGameFilters)
local Parent = GameFilters.Parent
local Cryo = require(Parent.Cryo)

require(Parent.DiscoveryTypes)

return {
    key = "GameFiltersKey",
    reducer = function(a1, a2) -- Line: 11; upvalues: SetGameFilters (val), Cryo (val)
        local v1 = a1 or {}

        if a2.type == SetGameFilters.name then
            local join = Cryo.Dictionary.join
            local v2 = {}
            v2[a2.groupId] = {allFilters = a2.filters, updatedTimestamp = a2.updatedTimestamp}
            v1 = join(v1, v2)
        end

        return v1
    end,
}