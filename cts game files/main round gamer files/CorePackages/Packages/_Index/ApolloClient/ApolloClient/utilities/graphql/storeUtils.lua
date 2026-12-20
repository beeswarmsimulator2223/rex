-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.utilities.graphql.storeUtils
-- Decompile time: 16.76 ms

local getTypenameFromResult, valueToObjectRepresentation
local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local HttpService = game:GetService("HttpService")
local v1 = {}
local u16 = nil
local stringify = nil
local isField = nil

require(script.Parent.types)
require(Parent.GraphQL)

local InvariantError = require(Parent_2.jsutils.invariant).InvariantError
local isNonNullObject = require(script.Parent.Parent.common.objects).isNonNullObject
local fragments = require(script.Parent.fragments)
local objectKeysForEach = require(Parent_2.luaUtils.objectKeysForEach)
local getFragmentFromSelection = fragments.getFragmentFromSelection

function v1.makeReference(a1) -- Line: 59; types: a1: string
    return {__ref = tostring(a1)}
end

function v1.isReference(a1) -- Line: 64
    local v1 = false

    if type(a1) == "table" then
        v1 = type(a1.__ref) == "string"
    end

    return v1
end

function v1.isDocumentNode(a1) -- Line: 74; upvalues: isNonNullObject (val), Array (val)
    local v1 = isNonNullObject(a1)

    if v1 then
        v1 = false

        if a1.kind == "Document" then
            v1 = Array.isArray(a1.definitions)
        end
    end

    return v1
end

local function isStringValue(a1) -- Line: 81
    return a1.kind == "StringValue"
end

local function isBooleanValue(a1) -- Line: 85
    return a1.kind == "BooleanValue"
end

local function isIntValue(a1) -- Line: 89
    return a1.kind == "IntValue"
end

local function isFloatValue(a1) -- Line: 93
    return a1.kind == "FloatValue"
end

local function isVariable(a1) -- Line: 97
    return a1.kind == "Variable"
end

local function isObjectValue(a1) -- Line: 101
    return a1.kind == "ObjectValue"
end

local function isListValue(a1) -- Line: 105
    return a1.kind == "ListValue"
end

local function isEnumValue(a1) -- Line: 109
    return a1.kind == "EnumValue"
end

local function isNullValue(a1) -- Line: 113
    return a1.kind == "NullValue"
end

function valueToObjectRepresentation(a1, a2, a3, a4)
    -- Line: 117
    -- upvalues: Array (val), valueToObjectRepresentation (val), InvariantError (val)
    local v1 = a3.kind == "IntValue"

    if not v1 then
        v1 = a3.kind == "FloatValue"

        if not v1 then
            v1 = a3.kind == "BooleanValue"

            if not v1 then
                v1 = a3.kind == "StringValue"

                if not v1 then
                    if a3.kind == "ObjectValue" then
                        local u28 = {}
                        Array.map(
                            a3.fields,
                            function(a1)
                                -- Line: 125
                                -- upvalues: valueToObjectRepresentation (upval), u28 (val), a4 (val)
                                valueToObjectRepresentation(u28, a1.name, a1.value, a4)
                                return nil
                            end
                        )

                        a1[a2.value] = u28

                        return
                    end

                    v1 = a3.kind == "Variable"

                    if v1 then
                        local v2 = a4 or {}
                        v1 = v2[a3.name.value]
                        a1[a2.value] = v1

                        return
                    end

                    if a3.kind == "ListValue" then
                        a1[a2.value] = (Array.map(
                            a3.values,
                            function(a1)
                                -- Line: 136
                                -- upvalues: valueToObjectRepresentation (upval), a2 (val), a4 (val)
                                local v1 = {}
                                valueToObjectRepresentation(v1, a2, a1, a4)

                                return v1[a2.value]
                            end
                        ))
                        return
                    end

                    if a3.kind == "EnumValue" then
                        a1[a2.value] = a3.value
                        return
                    end

                    if a3.kind == "NullValue" then
                        a1[a2.value] = nil
                        return
                    end

                    error(InvariantError.new((tostring((("The inline argument \"%s\" of kind \"%s\""):format(a2.value, a3.kind)))) .. "is not supported. Use variables instead of inline arguments to overcome this limitation."))

                    return
                end
            end

            a1[a2.value] = a3.value

            return
        end
    end

    a1[a2.value] = (tonumber(a3.value))
end

v1.valueToObjectRepresentation = valueToObjectRepresentation

function v1.storeKeyNameFromField(a1, a2)
    -- Line: 158
    -- upvalues: Array (val), valueToObjectRepresentation (val), u16 (ref)
    local u4 = nil

    if a1.directives then
        u4 = {}
        Array.forEach(
            a1.directives,
            function(a1)
                -- Line: 162
                -- upvalues: u4 (ref), Array (upval), valueToObjectRepresentation (upval), a2 (val)
                u4[a1.name.value] = {}

                if a1.arguments then
                    Array.forEach(
                        a1.arguments,
                        function(a1_2)
                            -- Line: 166
                            -- upvalues: valueToObjectRepresentation (upval), u4 (upval), a1 (val), a2 (upval)
                            local name = a1_2.name
                            local value = a1_2.value

                            valueToObjectRepresentation(u4[a1.name.value], name, value, a2)
                        end
                    )
                end
            end
        )
    end

    local u16_2 = nil

    if a1.arguments and #a1.arguments > 0 then
        u16_2 = {}
        Array.forEach(
            a1.arguments,
            function(a1) -- Line: 177; upvalues: valueToObjectRepresentation (upval), u16_2 (ref), a2 (val)
                local name = a1.name
                local value = a1.value

                valueToObjectRepresentation(u16_2, name, value, a2)
            end
        )
    end

    return (u16(a1.name.value, u16_2, u4))
end

local u64 = {"connection", "include", "skip", "client", "rest", "export"}
local assign = Object.assign
local v2 = {
    __call = function(a1, a2, a3, a4)
        -- Line: 201
        -- upvalues: Array (val), stringify (ref), objectKeysForEach (val), u64 (val)
        -- types: a2: string, a3: table?
        if a3 and a4 and a4.connection and a4.connection.key then
            if a4.connection.filter and #a4.connection.filter > 0 then
                local filter = if not a4.connection.filter then {} else a4.connection.filter
                Array.sort(filter, nil)

                local u25 = {}
                Array.forEach(
                    filter,
                    function(a1) -- Line: 227; upvalues: u25 (val), a3 (val)
                        u25[a1] = a3[a1]
                    end
                )

                return ("%s(%s)"):format(a4.connection.key, (stringify(u25)))
            end

            return a4.connection.key
        end

        local u57 = a2

        if a3 then
            local v1 = stringify(a3)
            u57 = u57 .. ("(%s)"):format(v1)
        end

        if a4 then
            objectKeysForEach(
                a4,
                function(a1)
                    -- Line: 254
                    -- upvalues: Array (upval), u64 (upval), a4 (val), u57 (ref), stringify (upval)
                    if Array.indexOf(u64, a1) ~= -1 then
                        return
                    end

                    if a4[a1] and next(a4[a1]) ~= nil then
                        u57 = u57 .. ("@%s(%s)"):format(a1, (stringify(a4[a1])))
                        return
                    end

                    u57 = u57 .. ("@%s"):format(a1)
                end
            )
        end

        return u57
    end,
}
u16 = assign(
    setmetatable(
        {},
        v2
    ),
    {
        setStringify = function(a1, a2) -- Line: 273; upvalues: stringify (ref)
            local v1 = stringify
            stringify = a2

            return v1
        end,
    }
)
v1.getStoreKeyName = u16

function stringify(a1)
    -- Line: 284
    -- upvalues: isNonNullObject (val), HttpService (val), Array (val), Object (val), stringify (ref)
    if not isNonNullObject(a1) then
        return HttpService:JSONEncode(a1)
    end

    local v1 = Array.map(
        Array.sort(Object.keys(a1), nil),
        function(a1_2) -- Line: 295; upvalues: stringify (upval), a1 (val)
            return {a1_2, stringify(a1[a1_2])}
        end
    )

    if Array.isArray(a1) then
        return ("[%s]"):format(
            (Array.join(
                Array.map(
                    v1,
                    function(a1) -- Line: 301
                        return a1[2]
                    end
                ),
                ","
            ))
        )
    end

    return ("{%s}"):format(
        (Array.join(
            Array.map(
                v1,
                function(a1) -- Line: 308
                    return ("\"%s\":%s"):format(a1[1], a1[2])
                end
            ),
            ","
        ))
    )
end

function v1.argumentsObjectFromField(a1, a2)
    -- Line: 329
    -- upvalues: Array (val), valueToObjectRepresentation (val)
    -- types: a2: table
    if a1.arguments and #a1.arguments > 0 then
        local u6 = {}
        Array.forEach(
            a1.arguments,
            function(a1) -- Line: 334; upvalues: valueToObjectRepresentation (upval), u6 (val), a2 (val)
                local name = a1.name
                local value = a1.value

                valueToObjectRepresentation(u6, name, value, a2)
            end
        )

        return u6
    end

    return nil
end

function v1.resultKeyNameFromField(a1) -- Line: 344
    if a1.alias then
        return a1.alias.value
    end

    return a1.name.value
end

function getTypenameFromResult(a1, a2, a3)
    -- Line: 355
    -- upvalues: isField (ref), getTypenameFromResult (val), getFragmentFromSelection (val)
    -- types: a1: table
    local v1, value

    if typeof(a1.__typename) == "string" then
        return a1.__typename
    end

    local v2, v3 = a1, a3

    for i, v in ipairs(a2.selections) do
        if not isField(v) then
            v1 = getTypenameFromResult(v2, getFragmentFromSelection(v, v3).selectionSet, v3)

            if typeof(v1) == "string" then
                return v1
            end
        elseif v.name.value == "__typename" then
            value = if not v.alias then v.name.value else v.alias.value
            return v2[value]
        end
    end

    return nil
end

v1.getTypenameFromResult = getTypenameFromResult

function isField(a1) -- Line: 385
    return a1.kind == "Field"
end

v1.isField = isField

function v1.isInlineFragment(a1) -- Line: 390
    return a1.kind == "InlineFragment"
end

return v1