-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Reducers.DebugVisualizationsData
-- Decompile time: 0.92 ms

local Immutable = require(script.Parent.Parent.Immutable)
local DebugVisualizationsUpdateSearchFilter = require(script.Parent.Parent.Actions.DebugVisualizationsUpdateSearchFilter)

return function(a1, a2)
    -- Line: 5
    -- upvalues: Immutable (val), DebugVisualizationsUpdateSearchFilter (val)
    -- types: a1: table?, a2: table
    local v1 = a1 or {debugVisualizationsSearchTerm = "", debugVisualizationsTypeFilters = {}}
    local debugVisualizationsTypeFilters = if a2.filterTypes ~= nil then
        Immutable.JoinDictionaries(v1.debugVisualizationsTypeFilters, a2.filterTypes)
    else
        v1.debugVisualizationsTypeFilters

    if a2.type == DebugVisualizationsUpdateSearchFilter.name then
        return Immutable.JoinDictionaries(
            v1,
            {
                debugVisualizationsSearchTerm = a2.searchTerm,
                debugVisualizationsTypeFilters = debugVisualizationsTypeFilters,
            }
        )
    end

    return v1
end