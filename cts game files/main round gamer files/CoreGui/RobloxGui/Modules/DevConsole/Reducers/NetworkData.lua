-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Reducers.NetworkData
-- Decompile time: 1.18 ms

local Immutable = require(script.Parent.Parent.Immutable)
local ClientNetworkUpdateSearchFilter = require(script.Parent.Parent.Actions.ClientNetworkUpdateSearchFilter)
local ServerNetworkUpdateSearchFilter = require(script.Parent.Parent.Actions.ServerNetworkUpdateSearchFilter)

return function(a1, a2)
    -- Line: 11
    -- upvalues: ClientNetworkUpdateSearchFilter (val), Immutable (val), ServerNetworkUpdateSearchFilter (val)
    -- types: a1: table?, a2: table
    local v1 = a1 or {clientSearchTerm = "", serverSearchTerm = ""}

    if a2.type == ClientNetworkUpdateSearchFilter.name then
        return (Immutable.Set(v1, "clientSearchTerm", a2.searchTerm))
    end

    if a2.type == ServerNetworkUpdateSearchFilter.name then
        return (Immutable.Set(v1, "serverSearchTerm", a2.searchTerm))
    end

    return v1
end