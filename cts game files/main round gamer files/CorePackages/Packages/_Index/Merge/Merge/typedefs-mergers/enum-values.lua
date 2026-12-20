-- Script path: game:GetService("CorePackages").Packages._Index.Merge.Merge["typedefs-mergers"]["enum-values"]
-- Decompile time: 3.03 ms

local Parent = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Map = LuauPolyfill.Map
local v1 = {}

require(Parent.GraphQL)

local mergeDirectives = require(script.Parent.directives).mergeDirectives
require(script.Parent["merge-typedefs_types"])

local compareNodes = (require(Parent.Utils)).compareNodes

function v1.mergeEnumValues(a1, a2, a3)
    -- Line: 30
    -- upvalues: Boolean (val), Array (val), Map (val), mergeDirectives (val), compareNodes (val)
    local v1, v2, v3, v4
    local toJSBoolean = Boolean.toJSBoolean

    if not toJSBoolean(if typeof(a3) ~= "table" then nil else a3.consistentEnumMerge) then
        v1, v2 = a1, a2
    else
        v4 = {}

        if Boolean.toJSBoolean(a1) then
            v4 = Array.concat(v4, a1)
        end

        v1 = a2
        v2 = v4
    end

    v4 = Map.new()

    if v1 then
        for i, j in v1 do
            v4:set(j.name.value, j)
        end
    end

    if not v2 then
        v3 = a3
    else
        local description, v5, value_2
        local v6 = nil
        local v7 = nil
        v3 = a3

        for k, n in v2, v6, v7 do
            value_2 = n.name.value

            if not Boolean.toJSBoolean(v4:has(value_2)) then
                v4:set(value_2, n)
            else
                v5 = v4:get(value_2)
                description = Boolean.toJSBoolean(n.description) and n.description
                    or v5.description
                v5.description = description
                v5.directives = mergeDirectives(n.directives, v5.directives)
            end
        end
    end

    local v8 = Array.concat(
        {},
        v4:values()
    )

    if v3 and Boolean.toJSBoolean(v3.sort) then
        Array.sort(v8, compareNodes)
    end

    return v8
end

return v1