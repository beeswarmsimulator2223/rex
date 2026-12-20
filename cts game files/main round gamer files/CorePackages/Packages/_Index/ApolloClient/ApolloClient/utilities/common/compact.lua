-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.utilities.common.compact
-- Decompile time: 1.03 ms

local v1 = {}
local Parent = script.Parent.Parent.Parent.Parent
local Object = require(Parent.LuauPolyfill).Object

function v1.compact(...) -- Line: 13; upvalues: Object (val)
    return Object.assign(
        {},
        ...
    )
end

return v1