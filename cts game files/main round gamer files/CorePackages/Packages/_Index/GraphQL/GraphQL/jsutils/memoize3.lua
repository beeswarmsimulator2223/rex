-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.jsutils.memoize3
-- Decompile time: 2.43 ms

local Parent_2 = script.Parent.Parent.Parent
require(Parent_2.LuauPolyfill)

local u7 = {}

local function replaceNil(a1) -- Line: 19; upvalues: u7 (val)
    if a1 == nil then
        return u7
    end

    return a1
end

local function newWeakMap() -- Line: 26
    return (setmetatable(
        {},
        {__mode = "kv"}
    ))
end

return {
    memoize3 = function(a1) -- Line: 33; upvalues: u7 (val); types: a1: function
        local u1 = nil
        return function(a1_2, a2, a3) -- Line: 36; upvalues: u7 (upval), u1 (ref), a1 (val)
            local v1, v2, v3, v4
            local v5 = if a1_2 ~= nil then a1_2 else u7
            local v6 = if a2 ~= nil then a2 else u7
            local v7 = if a3 ~= nil then a3 else u7

            if not u1 then
                u1 = setmetatable(
                    {},
                    {__mode = "kv"}
                )
            end

            local v8 = u1[v5]
            local v9 = nil

            if not v8 then
                v8 = setmetatable(
                    {},
                    {__mode = "kv"}
                )
                u1[v5] = v8
                v1, v2, v3 = a1_2, a2, a3

                if not v9 then
                    v9 = setmetatable(
                        {},
                        {__mode = "kv"}
                    )
                    v8[v6] = v9
                end

                v4 = a1(v1, v2, v3)
                v9[v7] = if v4 ~= nil then v4 else u7

                return v4
            end

            v9 = v8[v6]

            if v9 then
                v4 = v9[v7]

                if v4 ~= nil then
                    if v4 == u7 then
                        return nil
                    end

                    return v4
                end
            end

            v1, v2, v3 = a1_2, a2, a3

            if not v9 then
                v9 = setmetatable(
                    {},
                    {__mode = "kv"}
                )
                v8[v6] = v9
            end

            v4 = a1(v1, v2, v3)
            v9[v7] = if v4 ~= nil then v4 else u7

            return v4
        end
    end,
}