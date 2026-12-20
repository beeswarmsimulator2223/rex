-- Script path: game:GetService("CorePackages").Packages._Index.Merge.Merge["typedefs-mergers"].arguments
-- Decompile time: 1.75 ms

local Parent = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local v1 = {}

require(Parent.GraphQL)
require(script.Parent["merge-typedefs_types"])

local Utils = require(Parent.Utils)
local compareNodes = Utils.compareNodes
local isSome = Utils.isSome
local deduplicateArguments = nil

function v1.mergeArguments(a1, a2, a3)
    -- Line: 30
    -- upvalues: deduplicateArguments (ref), Array (val), isSome (val), compareNodes (val)
    local v1 = deduplicateArguments(
        Array.filter(
            Array.concat(
                {},
                a2,
                a1
            ),
            isSome
        )
    )

    if a3 and a3.sort then
        Array.sort(v1, compareNodes)
    end

    return v1
end

function deduplicateArguments(a1) -- Line: 52; upvalues: Array (val), Boolean (val)
    return Array.reduce(
        a1,
        function(a1, a2) -- Line: 56; upvalues: Array (upval), Boolean (upval)
            local v1 = Array.find(
                a1,
                function(a1) -- Line: 57; upvalues: a2 (val)
                    return a1.name.value == a2.name.value
                end
            )

            if not Boolean.toJSBoolean(v1) then
                return Array.concat(
                    a1,
                    {a2}
                )
            end

            return a1
        end,
        {}
    )
end

return v1