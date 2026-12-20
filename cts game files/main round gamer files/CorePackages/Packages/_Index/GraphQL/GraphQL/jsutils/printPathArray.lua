-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.jsutils.printPathArray
-- Decompile time: 0.72 ms

local Parent_3 = script.Parent.Parent.Parent
require(Parent_3.LuauPolyfill)

return {
    printPathArray = function(a1) -- Line: 15
        local v1, v2
        local v3 = {}
        local v4 = #a1

        for i = 1, v4 do
            v1 = a1[i]
            v2 = typeof(v1) == "number" and "[" .. (tostring(v1)) .. "]" or "." .. v1
            v3[i] = v2
        end

        return table.concat(v3, "")
    end,
}