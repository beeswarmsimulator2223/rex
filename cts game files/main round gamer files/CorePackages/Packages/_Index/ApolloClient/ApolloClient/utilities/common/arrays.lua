-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.utilities.common.arrays
-- Decompile time: 0.71 ms

local v1 = {}
local Parent = script.Parent.Parent.Parent.Parent
local Array = require(Parent.LuauPolyfill).Array

function v1.isNonEmptyArray(a1) -- Line: 14; upvalues: Array (val)
    return (function() -- Line: 15; upvalues: Array (upval), a1 (val)
        if Array.isArray(a1) then
            return #a1 > 0
        end

        return Array.isArray(a1)
    end)()
end

return v1