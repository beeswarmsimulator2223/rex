-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Reducers.ActionBindingsData
-- Decompile time: 0.54 ms

local Immutable = require(script.Parent.Parent.Immutable)
local ActionBindingsUpdateSearchFilter = require(script.Parent.Parent.Actions.ActionBindingsUpdateSearchFilter)

return function(a1, a2)
    -- Line: 9
    -- upvalues: ActionBindingsUpdateSearchFilter (val), Immutable (val)
    -- types: a1: table?, a2: table
    local v1 = a1 or {bindingsSearchTerm = ""}

    if a2.type == ActionBindingsUpdateSearchFilter.name then
        return (Immutable.Set(v1, "bindingsSearchTerm", a2.searchTerm))
    end

    return v1
end