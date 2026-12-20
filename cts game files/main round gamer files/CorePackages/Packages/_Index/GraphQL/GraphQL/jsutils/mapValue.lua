-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.jsutils.mapValue
-- Decompile time: 0.62 ms

require(script.Parent.ObjMap)
return {
    mapValue = function(a1, a2) -- Line: 15; types: a2: function
        local v1 = {}

        for k, v in pairs(a1) do
            v1[k] = (a2(v, k))
        end

        return v1
    end,
}