-- Script path: game:GetService("CorePackages").Packages._Index.RoduxNetworking.RoduxNetworking.NetworkStatus.getStatus
-- Decompile time: 0.72 ms

local Parent = script.Parent
local getDeepValue = require(Parent.getDeepValue)
local EnumNetworkStatus = require(Parent.EnumNetworkStatus)

return function(a1) -- Line: 5; upvalues: getDeepValue (val), EnumNetworkStatus (val)
    local keyPath = a1.keyPath
    return function(a1, a2) -- Line: 8; upvalues: getDeepValue (upval), keyPath (val), EnumNetworkStatus (upval)
        assert(typeof(a1) == "table")
        assert(typeof(a2) == "string")
        assert(#a2 > 0)

        local v1 = getDeepValue(a1, keyPath)
        assert(v1, (string.format("Reducer not found for keyPath: %s. Did you forget to call `installReducer`?", keyPath)))

        return v1[a2] or EnumNetworkStatus.NotStarted
    end
end