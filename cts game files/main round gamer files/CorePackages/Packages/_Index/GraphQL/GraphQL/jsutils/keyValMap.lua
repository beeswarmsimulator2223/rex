-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.jsutils.keyValMap
-- Decompile time: 0.66 ms

local Parent_3 = script.Parent.Parent.Parent
local Map = require(Parent_3.LuauPolyfill).Map

return {
    keyValMap = function(a1, a2, a3) -- Line: 32; upvalues: Map (val); types: a2: function, a3: function
        local v1 = Map.new()

        for i, v in ipairs(a1) do
            v1:set(a2(v), (a3(v)))
        end

        return v1
    end,
}