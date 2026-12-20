-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.luaUtils.keyMapOrdered
-- Decompile time: 0.65 ms

local Parent_3 = script.Parent.Parent.Parent
local Map = require(Parent_3.LuauPolyfill).Map

return {
    keyMapOrdered = function(a1, a2) -- Line: 37; upvalues: Map (val); types: a2: function
        local v1
        local v2 = Map.new()
        local v3 = #a1

        for i = 1, v3 do
            v1 = a1[i]
            v2:set(a2(v1), v1)
        end

        return v2
    end,
}