-- Script path: game:GetService("CorePackages").Packages._Index.Merge.Merge["typedefs-mergers"]["merge-named-type-array"]
-- Decompile time: 2.20 ms

local Parent = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local v1 = {}

require(Parent.GraphQL)
require(script.Parent["merge-typedefs_types"])

local compareNodes = (require(Parent.Utils)).compareNodes

local function alreadyExists(a1, a2) -- Line: 25; upvalues: Boolean (val), Array (val)
    return not not Boolean.toJSBoolean(
        Array.find(
            a1,
            function(a1) -- Line: 26; upvalues: a2 (val)
                return a1.name.value == a2.name.value
            end
        )
    )
end

function v1.mergeNamedTypeArray(a1, a2, a3) -- Line: 30; upvalues: Array (val), Boolean (val), compareNodes (val)
    local u7 = if a2 == nil then {} else a2
    local v1 = if a3 == nil then {} else a3
    local v2 = Array.concat(
        {},
        u7,
        Array.filter(
            if a1 == nil then {} else a1,
            function(a1) -- Line: 44; upvalues: Boolean (upval), u7 (val), Array (upval)
                return not Boolean.toJSBoolean(
                    not not Boolean.toJSBoolean(
                        Array.find(
                            u7,
                            function(a1_2) -- Line: 26; upvalues: a1 (val)
                                return a1_2.name.value == a1.name.value
                            end
                        )
                    )
                )
            end
        )
    )

    if v1 and Boolean.toJSBoolean(v1.sort) then
        Array.sort(v2, compareNodes)
    end

    return v2
end

return v1