-- Script path: game:GetService("CorePackages").Packages._Index.Merge.Merge["typedefs-mergers"].utils
-- Decompile time: 3.69 ms

local printTypeNode
local Parent = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local instanceof = LuauPolyfill.instanceof
local v1 = {}
local GraphQL = require(Parent.GraphQL)
local Source = GraphQL.Source
local Kind = GraphQL.Kind

function v1.isStringTypes(a1) -- Line: 20
    return typeof(a1) == "string"
end

function v1.isSourceTypes(a1) -- Line: 26; upvalues: instanceof (val), Source (val)
    return instanceof(a1, Source)
end

function v1.extractType(a1) -- Line: 34; upvalues: Kind (val)
    local type = a1

    while true do
        if type.kind == Kind.LIST_TYPE then
            type = type.type
            continue
        end

        if type.kind ~= "NonNullType" then
            break
        end

        type = type.type
    end

    return type
end

function v1.isWrappingTypeNode(a1) -- Line: 47; upvalues: Kind (val)
    return a1.kind ~= Kind.NAMED_TYPE
end

function v1.isListTypeNode(a1) -- Line: 56; upvalues: Kind (val)
    return a1.kind == Kind.LIST_TYPE
end

function v1.isNonNullTypeNode(a1) -- Line: 65; upvalues: Kind (val)
    return a1.kind == Kind.NON_NULL_TYPE
end

function printTypeNode(a1) -- Line: 74; upvalues: Boolean (val), Kind (val), printTypeNode (val)
    local toJSBoolean = Boolean.toJSBoolean

    if toJSBoolean(a1.kind == Kind.LIST_TYPE) then
        return ("[%s]"):format((printTypeNode(a1.type)))
    end

    local toJSBoolean_2 = Boolean.toJSBoolean

    if toJSBoolean_2(a1.kind == Kind.NON_NULL_TYPE) then
        return ("%s!"):format((printTypeNode(a1.type)))
    end

    return a1.name.value
end

v1.printTypeNode = printTypeNode
local u22 = {A_SMALLER_THAN_B = -1, A_EQUALS_B = 0, A_GREATER_THAN_B = 1}
v1.CompareVal = u22

function v1.defaultStringComparator(a1, a2) -- Line: 100; upvalues: u22 (val); types: a1: string?, a2: string?
    if a1 == nil and a2 == nil then
        return u22.A_EQUALS_B
    end

    if a1 == nil then
        return u22.A_SMALLER_THAN_B
    end

    if a2 == nil then
        return u22.A_GREATER_THAN_B
    end

    if a1 < a2 then
        return u22.A_SMALLER_THAN_B
    end

    if a2 < a1 then
        return u22.A_GREATER_THAN_B
    end

    return u22.A_EQUALS_B
end

return v1