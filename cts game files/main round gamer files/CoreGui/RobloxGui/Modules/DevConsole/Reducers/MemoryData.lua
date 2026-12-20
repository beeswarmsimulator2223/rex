-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Reducers.MemoryData
-- Decompile time: 0.60 ms

local Immutable = require(script.Parent.Parent.Immutable)
local ClientMemoryUpdateSearchFilter = require(script.Parent.Parent.Actions.ClientMemoryUpdateSearchFilter)
local ServerMemoryUpdateSearchFilter = require(script.Parent.Parent.Actions.ServerMemoryUpdateSearchFilter)

return function(a1, a2)
    -- Line: 11
    -- upvalues: ClientMemoryUpdateSearchFilter (val), Immutable (val), ServerMemoryUpdateSearchFilter (val)
    -- types: a1: table?, a2: table
    local v1 = a1 or {clientSearchTerm = "", serverSearchTerm = ""}

    if a2.type == ClientMemoryUpdateSearchFilter.name then
        return (Immutable.Set(v1, "clientSearchTerm", a2.searchTerm))
    end

    if a2.type == ServerMemoryUpdateSearchFilter.name then
        return (Immutable.Set(v1, "serverSearchTerm", a2.searchTerm))
    end

    return v1
end