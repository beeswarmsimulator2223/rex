-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Http.Http.Enum.RetrievalStatus
-- Decompile time: 1.45 ms

local v1 = {}
local u1 = {NotStarted = "NotStarted", Fetching = "Fetching", Done = "Done", Failed = "Failed"}
local v2 = {
    __newindex = function(a1, a2, a3) -- Line: 11
    end,
    __index = function(a1, a2) -- Line: 12; upvalues: u1 (val)
        assert(u1[a2] ~= nil, "RetrievalStatus Enum has no value: " .. (tostring(a2)))
        return u1[a2]
    end,
}

setmetatable(v1, v2)

return v1