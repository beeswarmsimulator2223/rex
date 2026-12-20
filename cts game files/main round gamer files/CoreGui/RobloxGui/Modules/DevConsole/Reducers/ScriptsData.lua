-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Reducers.ScriptsData
-- Decompile time: 0.84 ms

local Immutable = require(script.Parent.Parent.Immutable)
local ClientScriptsUpdateSearchFilter = require(script.Parent.Parent.Actions.ClientScriptsUpdateSearchFilter)
local ServerScriptsUpdateSearchFilter = require(script.Parent.Parent.Actions.ServerScriptsUpdateSearchFilter)

return function(a1, a2)
    -- Line: 13
    -- upvalues: ClientScriptsUpdateSearchFilter (val), Immutable (val), ServerScriptsUpdateSearchFilter (val)
    -- types: a1: table?, a2: table
    local v1 = a1 or {clientSearchTerm = "", serverSearchTerm = "", clientTypeFilters = {}, serverTypeFilters = {}}

    if a2.type == ClientScriptsUpdateSearchFilter.name then
        return (Immutable.JoinDictionaries(
            v1,
            {
                clientSearchTerm = a2.searchTerm,
                clientTypeFilters = Immutable.JoinDictionaries(v1.clientTypeFilters, a2.filterTypes),
            }
        ))
    end

    if a2.type == ServerScriptsUpdateSearchFilter.name then
        return (Immutable.JoinDictionaries(
            v1,
            {
                serverSearchTerm = a2.searchTerm,
                serverTypeFilters = Immutable.JoinDictionaries(v1.serverTypeFilters, a2.filterTypes),
            }
        ))
    end

    return v1
end