-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Reducers.ServerJobsData
-- Decompile time: 0.41 ms

local Immutable = require(script.Parent.Parent.Immutable)
local ServerJobsUpdateSearchFilter = require(script.Parent.Parent.Actions.ServerJobsUpdateSearchFilter)

return function(a1, a2)
    -- Line: 9
    -- upvalues: ServerJobsUpdateSearchFilter (val), Immutable (val)
    -- types: a1: table?, a2: table
    local v1 = a1 or {jobsSearchTerm = ""}

    if a2.type == ServerJobsUpdateSearchFilter.name then
        return (Immutable.Set(v1, "jobsSearchTerm", a2.searchTerm))
    end

    return v1
end