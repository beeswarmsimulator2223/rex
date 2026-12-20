-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.luaUtils.isNillish
-- Decompile time: 1.19 ms

local null = require(script.Parent.null)
return {
    isNillish = function(a1) -- Line: 3; upvalues: null (val)
        local v1 = true

        if a1 ~= nil then
            v1 = a1 == null
        end

        return v1
    end,
    isNotNillish = function(a1) -- Line: 7; upvalues: null (val)
        local v1 = false

        if a1 ~= nil then
            v1 = a1 ~= null
        end

        return v1
    end,
}