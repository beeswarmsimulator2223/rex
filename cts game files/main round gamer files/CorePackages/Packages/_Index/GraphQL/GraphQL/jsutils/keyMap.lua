-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.jsutils.keyMap
-- Decompile time: 0.54 ms

local Parent_3 = script.Parent.Parent.Parent
require(Parent_3.LuauPolyfill)
require(script.Parent.ObjMap)

return {
    keyMap = function(a1, a2) -- Line: 38; types: a2: function
        local v1 = {}

        for i, v in ipairs(a1) do
            v1[a2(v)] = v
        end

        return v1
    end,
}