-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.jsutils.toObjMap
-- Decompile time: 0.34 ms

require(script.Parent.ObjMap)
return {
    toObjMap = function(a1) -- Line: 12
        local v1 = {}

        for k, v in pairs(a1) do
            v1[k] = v
        end

        return v1
    end,
}