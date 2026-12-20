-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.luaUtils.mapValueOrdered
-- Decompile time: 1.59 ms

local Parent_3 = script.Parent.Parent.Parent
local Map = require(Parent_3.LuauPolyfill).Map

return {
    mapValueOrdered = function(a1, a2) -- Line: 17; upvalues: Map (val); types: a2: function
        local v1
        local v2 = Map.new()

        for i, j in a1 do
            v1 = j[1]
            v2:set(v1, (a2(j[2], v1)))
        end

        return v2
    end,
}