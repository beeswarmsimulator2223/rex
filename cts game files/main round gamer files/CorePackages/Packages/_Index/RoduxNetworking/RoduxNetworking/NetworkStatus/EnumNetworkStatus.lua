-- Script path: game:GetService("CorePackages").Packages._Index.RoduxNetworking.RoduxNetworking.NetworkStatus.EnumNetworkStatus
-- Decompile time: 0.50 ms

local v1 = {}
local u1 = {NotStarted = "NotStarted", Fetching = "Fetching", Done = "Done", Failed = "Failed"}
local v2 = {
    __newindex = function(a1, a2, a3) -- Line: 12
    end,
    __index = function(a1, a2) -- Line: 14; upvalues: u1 (val)
        assert(u1[a2] ~= nil, "EnumNetworkStatus has no value: " .. (tostring(a2)))
        return u1[a2]
    end,
}

setmetatable(v1, v2)

return v1