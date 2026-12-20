-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Reducers.ServerStatsData
-- Decompile time: 0.49 ms

local Immutable = require(script.Parent.Parent.Immutable)
local ServerStatsUpdateSearchFilter = require(script.Parent.Parent.Actions.ServerStatsUpdateSearchFilter)

return function(a1, a2)
    -- Line: 9
    -- upvalues: ServerStatsUpdateSearchFilter (val), Immutable (val)
    -- types: a1: table?, a2: table
    local v1 = a1 or {statsSearchTerm = ""}

    if a2.type == ServerStatsUpdateSearchFilter.name then
        return (Immutable.Set(v1, "statsSearchTerm", a2.searchTerm))
    end

    return v1
end