-- Script path: game:GetService("CorePackages").Packages._Index.Merge.Merge["merge-resolvers"]
-- Decompile time: 2.34 ms

local mergeResolvers
local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local String = LuauPolyfill.String
local v1 = {}
local mergeDeep = (require(Parent.Utils)).mergeDeep

function mergeResolvers(a1, a2)
    -- Line: 59
    -- upvalues: Boolean (val), Array (val), mergeResolvers (val), mergeDeep (val), String (val)
    -- types: a2: table?
    local toJSBoolean_2, v1

    if not Boolean.toJSBoolean(a1) then
        return {}
    end

    if Array.isArray(a1) and #a1 == 0 then
        return {}
    end

    if not Boolean.toJSBoolean(Array.isArray(a1)) then
        return a1
    end

    if #a1 == 1 then
        if Boolean.toJSBoolean(a1[1]) then
            return a1[1]
        end

        return {}
    end

    local v2 = {}
    local v3 = nil
    local v4 = nil
    local v5 = a2

    for i, j in a1, v3, v4 do
        if Boolean.toJSBoolean(Array.isArray(j)) then
            j = mergeResolvers(j)
        end

        toJSBoolean_2 = Boolean.toJSBoolean
        v1 = false

        if typeof(j) == "table" then
            v1 = j
        end

        if toJSBoolean_2(v1) then
            table.insert(v2, j)
        end
    end

    local v6 = mergeDeep(v2, true)
    local toJSBoolean = Boolean.toJSBoolean

    if toJSBoolean(if typeof(v5) ~= "table" then nil else v5.exclusions) then
        local v7
        v4 = nil
        local v8 = nil

        for k, n in v5.exclusions, v4, v8 do
            v1, v7 = table.unpack(String.split(n, "."), 1, 2)

            if not Boolean.toJSBoolean(v7) or v7 == "*" then
                v6[v1] = nil
            elseif Boolean.toJSBoolean(v6[v1]) then
                v6[v1][v7] = nil
            end
        end
    end

    return v6
end

v1.mergeResolvers = mergeResolvers

return v1