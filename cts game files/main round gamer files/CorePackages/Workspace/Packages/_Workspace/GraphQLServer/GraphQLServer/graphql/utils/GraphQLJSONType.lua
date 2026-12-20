-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.utils.GraphQLJSONType
-- Decompile time: 7.32 ms

local Parent = script:FindFirstAncestor("GraphQLServer").Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Error = LuauPolyfill.Error
local v1 = {}
local GraphQL = require(Parent.GraphQL)
local GraphQLScalarType = GraphQL.GraphQLScalarType
local Kind = GraphQL.Kind
local print = GraphQL.print
local parseLiteral = nil

local function parseFloat(a1, a2) -- Line: 32
    return (tonumber(a1, a2))
end

local function identity(a1) -- Line: 36
    return a1
end

local function ensureObject(a1) -- Line: 40; upvalues: Boolean (val), Array (val), Error (val)
    local toJSBoolean = Boolean.toJSBoolean
    local v1 = true

    if typeof(a1) == "table" then
        v1 = true

        if a1 ~= nil then
            v1 = Array.isArray(a1)
        end
    end

    if toJSBoolean(v1) then
        error(Error.new(("JSONObject cannot represent non-object value: %s"):format((tostring(a1)))))
    end

    return a1
end

local function parseObject(a1, a2, a3) -- Line: 47; upvalues: Array (val), parseLiteral (ref)
    local u3 = {}
    Array.forEach(
        a2.fields,
        function(a1_2) -- Line: 49; upvalues: u3 (val), parseLiteral (upval), a1 (val), a3 (val)
            u3[a1_2.name.value] = (parseLiteral(a1, a1_2.value, a3))
        end
    )

    return u3
end

function parseLiteral(a1, a2, a3)
    -- Line: 56
    -- upvalues: Kind (val), Array (val), parseLiteral (ref), Boolean (val), Error (val), print (val)
    local kind = a2.kind

    if kind ~= Kind.STRING and kind ~= Kind.BOOLEAN then
        if kind ~= Kind.INT and kind ~= Kind.FLOAT then
            if kind == Kind.OBJECT then
                local u14 = {}
                Array.forEach(
                    a2.fields,
                    function(a1_2) -- Line: 49; upvalues: u14 (val), parseLiteral (upval), a1 (val), a3 (val)
                        u14[a1_2.name.value] = (parseLiteral(a1, a1_2.value, a3))
                    end
                )

                return u14
            end

            if kind == Kind.LIST then
                return Array.map(
                    a2.values,
                    function(a1_2) -- Line: 65; upvalues: parseLiteral (upval), a1 (val), a3 (val)
                        return parseLiteral(a1, a1_2, a3)
                    end
                )
            end

            if kind == Kind.NULL then
                return nil
            end

            if kind ~= Kind.VARIABLE then
                error(Error.new(("%s cannot represent value: %s"):format(a1, (print(a2)))))
                return nil
            end

            if Boolean.toJSBoolean(a3) then
                return a3[a2.name.value]
            end

            return nil
        end

        return (tonumber(a2.value, nil))
    end

    return a2.value
end

local v2 = GraphQLScalarType.new({
    name = "JSON",
    description = "The `JSON` scalar type represents JSON values as specified by [ECMA-404](http://www.ecma-international.org/publications/files/ECMA-ST/ECMA-404.pdf).",
    specifiedByUrl = "http://www.ecma-international.org/publications/files/ECMA-ST/ECMA-404.pdf",
    serialize = identity,
    parseValue = identity,
    parseLiteral = function(a1, a2) -- Line: 86; upvalues: parseLiteral (ref)
        return parseLiteral("JSON", a1, a2)
    end,
})
v1.GraphQLJSON = v2
v1.default = v2
v1.GraphQLJSONObject = GraphQLScalarType.new({
    name = "JSONObject",
    description = "The `JSONObject` scalar type represents JSON objects as specified by [ECMA-404](http://www.ecma-international.org/publications/files/ECMA-ST/ECMA-404.pdf).",
    specifiedByUrl = "http://www.ecma-international.org/publications/files/ECMA-ST/ECMA-404.pdf",
    serialize = ensureObject,
    parseValue = ensureObject,
    parseLiteral = function(a1, a2) -- Line: 99; upvalues: Kind (val), Error (val), print (val), Array (val), parseLiteral (ref)
        if a1.kind ~= Kind.OBJECT then
            error(Error.new(("JSONObject cannot represent non-object value: %s"):format((print(a1)))))
        end

        local u17 = {}
        local forEach = Array.forEach
        local fields = a1.fields
        local u22 = "JSONObject"

        forEach(
            fields,
            function(a1) -- Line: 49; upvalues: u17 (val), parseLiteral (upval), u22 (val), a2 (val)
                u17[a1.name.value] = (parseLiteral(u22, a1.value, a2))
            end
        )

        return u17
    end,
})

return v1