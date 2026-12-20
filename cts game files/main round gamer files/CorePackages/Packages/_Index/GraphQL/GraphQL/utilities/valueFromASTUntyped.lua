-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.utilities.valueFromASTUntyped
-- Decompile time: 3.44 ms

local valueFromASTUntyped
local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local jsutils = Parent_2.jsutils
local language = Parent_2.language
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local coerceToTable = LuauPolyfill.coerceToTable
local null = require(Parent_2.luaUtils.null)

require(jsutils.ObjMap)

local inspect = require(jsutils.inspect).inspect
local invariant = require(jsutils.invariant).invariant
local keyValMap = require(jsutils.keyValMap).keyValMap
local Kind = require(language.kinds).Kind

require(language.ast)

function valueFromASTUntyped(a1, a2)
    -- Line: 48
    -- upvalues: Kind (val), null (val), Array (val), valueFromASTUntyped (val), coerceToTable (val), keyValMap (val)
    -- upvalues: invariant (val), inspect (val)
    if a1.kind == Kind.NULL then
        return null
    end

    if a1.kind == Kind.INT then
        return (tonumber(a1.value, 10))
    end

    if a1.kind == Kind.FLOAT then
        return (tonumber(a1.value))
    end

    if a1.kind ~= Kind.STRING
        and a1.kind ~= Kind.ENUM
        and a1.kind ~= Kind.BOOLEAN then
        if a1.kind == Kind.LIST then
            return Array.map(
                a1.values,
                function(a1) -- Line: 66; upvalues: valueFromASTUntyped (upval), a2 (val)
                    return valueFromASTUntyped(a1, a2)
                end
            )
        end

        if a1.kind == Kind.OBJECT then
            return coerceToTable(
                keyValMap(
                    a1.fields,
                    function(a1) -- Line: 71
                        return a1.name.value
                    end,
                    function(a1) -- Line: 73; upvalues: valueFromASTUntyped (upval), a2 (val)
                        return valueFromASTUntyped(a1.value, a2)
                    end
                )
            )
        end

        if a1.kind == Kind.VARIABLE then
            return a2 and a2[a1.name.value]
        end

        invariant(false, "Unexpected value node: " .. inspect(a1))
        error("Unexpected value node: " .. inspect(a1))

        return
    end

    return a1.value
end

return {valueFromASTUntyped = valueFromASTUntyped}