-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.jsutils.Path
-- Decompile time: 0.78 ms

local Parent_3 = script.Parent.Parent.Parent
local Array = (require(Parent_3.LuauPolyfill)).Array

return {
    addPath = function(a1, a2, a3) -- Line: 21; types: a1: table?, a3: string?
        return {prev = a1, key = a2, typename = a3}
    end,
    pathToArray = function(a1) -- Line: 29; upvalues: Array (val); types: a1: table?
        local v1 = {}
        local prev = a1

        while prev do
            table.insert(v1, prev.key)

            prev = prev.prev
        end

        return Array.reverse(v1)
    end,
}