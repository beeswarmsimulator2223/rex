-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Reducers.DataStoresData
-- Decompile time: 0.42 ms

local Immutable = require(script.Parent.Parent.Immutable)
local DataStoresUpdateSearchFilter = require(script.Parent.Parent.Actions.DataStoresUpdateSearchFilter)

return function(a1, a2)
    -- Line: 9
    -- upvalues: DataStoresUpdateSearchFilter (val), Immutable (val)
    -- types: a1: table?, a2: table
    local v1 = a1 or {storesSearchTerm = ""}

    if a2.type == DataStoresUpdateSearchFilter.name then
        return (Immutable.Set(v1, "storesSearchTerm", a2.searchTerm))
    end

    return v1
end