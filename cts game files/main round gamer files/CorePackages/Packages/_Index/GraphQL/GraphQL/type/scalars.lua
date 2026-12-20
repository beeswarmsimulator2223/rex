-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.type.scalars
-- Decompile time: 9.44 ms

local function parseInt(a1, a2) -- Line: 8
    return (tonumber(a1, a2))
end

local function NumberisFinite(a1) -- Line: 11
    local v1 = false

    if typeof(a1) == "number" then
        v1 = false

        if a1 ~= (1 / 0) then
            v1 = a1 == a1
        end
    end

    return v1
end

local Parent = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Number = LuauPolyfill.Number
local Object = LuauPolyfill.Object

require(script.Parent.Parent.language.ast)

local inspect = require(script.Parent.Parent.jsutils.inspect).inspect
local isObjectLike = require(script.Parent.Parent.jsutils.isObjectLike).isObjectLike
local Kind = require(script.Parent.Parent.language.kinds).Kind
local print = require(script.Parent.Parent.language.printer).print
local GraphQLError = require(script.Parent.Parent.error.GraphQLError).GraphQLError
local GraphQLScalarType = require(script.Parent.definition).GraphQLScalarType
local serializeObject = nil

function serializeInt(a1)
    -- Line: 55
    -- upvalues: serializeObject (ref), Number (val), GraphQLError (val), inspect (val)
    local v1 = serializeObject(a1)

    if typeof(v1) == "boolean" then
        if v1 then
            return 1
        end

        return 0
    end

    local v2 = v1

    if typeof(v1) == "string" and v1 ~= "" then
        v2 = tonumber(v1)
    end

    if typeof(v2) ~= "number" or not Number.isInteger(v2) then
        error(GraphQLError.new(("Int cannot represent non-integer value: %s"):format((inspect(v1)))))
    end

    if v2 > 2147483647 or v2 < -2147483648 then
        error(GraphQLError.new("Int cannot represent non 32-bit signed integer value: " .. inspect(v1)))
    end

    return v2
end

function coerceInt(a1) -- Line: 84; upvalues: Number (val), GraphQLError (val), inspect (val)
    if typeof(a1) ~= "number" or not Number.isInteger(a1) then
        error(GraphQLError.new(("Int cannot represent non-integer value: %s"):format((inspect(a1)))))
    end

    if a1 > 2147483647 or a1 < -2147483648 then
        error(GraphQLError.new(("Int cannot represent non 32-bit signed integer value: %s"):format(a1)))
    end

    return a1
end

local v1 = GraphQLScalarType.new({
    name = "Int",
    description = "The `Int` scalar type represents non-fractional signed whole numeric values. Int can represent values between -(2^31) and 2^31 - 1.",
    serialize = serializeInt,
    parseValue = coerceInt,
    parseLiteral = function(a1) -- Line: 110; upvalues: Kind (val), GraphQLError (val), print (val)
        if a1.kind ~= Kind.INT then
            error(GraphQLError.new(("Int cannot represent non-integer value: %s"):format((print(a1))), a1))
        end

        local v1 = tonumber(a1.value, 10)

        if v1 > 2147483647 or v1 < -2147483648 then
            error(GraphQLError.new(("Int cannot represent non 32-bit signed integer value: %s"):format(a1.value), a1))
        end

        return v1
    end,
})

function coerceFloat(a1) -- Line: 161; upvalues: GraphQLError (val), inspect (val)
    if typeof(a1) ~= "number" then
        error(GraphQLError.new(("Float cannot represent non numeric value: %s"):format((inspect(a1)))))
    else
        local v1 = false

        if typeof(a1) == "number" then
            v1 = false

            if a1 ~= (1 / 0) then
                v1 = a1 == a1
            end
        end

        if not v1 then
            error(GraphQLError.new(("Float cannot represent non numeric value: %s"):format((inspect(a1)))))
        end
    end

    return a1
end

local v2 = GraphQLScalarType.new({
    name = "Float",
    description = "The `Float` scalar type represents signed double-precision fractional values as specified by [IEEE 754](https://en.wikipedia.org/wiki/IEEE_floating_point).",
    serialize = function(a1) -- Line: 139; upvalues: serializeObject (ref), GraphQLError (val), inspect (val)
        local v1 = serializeObject(a1)

        if typeof(v1) == "boolean" then
            if v1 then
                return 1
            end

            return 0
        end

        local v2 = v1

        if typeof(v1) == "string" and v1 ~= "" then
            v2 = tonumber(v1)
        end

        if typeof(v2) ~= "number" then
            error(GraphQLError.new(("Float cannot represent non numeric value: %s"):format((inspect(v1)))))
        else
            local v3 = false

            if typeof(v2) == "number" then
                v3 = false

                if v2 ~= (1 / 0) then
                    v3 = v2 == v2
                end
            end

            if not v3 then
                error(GraphQLError.new(("Float cannot represent non numeric value: %s"):format((inspect(v1)))))
            end
        end

        return v2
    end,
    parseValue = coerceFloat,
    parseLiteral = function(a1) -- Line: 178; upvalues: Kind (val), GraphQLError (val), print (val)
        if a1.kind ~= Kind.FLOAT and a1.kind ~= Kind.INT then
            error(GraphQLError.new(("Float cannot represent non numeric value: %s"):format((print(a1))), a1))
        end

        return (tonumber(a1.value, nil))
    end,
})

function serializeObject(a1) -- Line: 197; upvalues: isObjectLike (val)
    if isObjectLike(a1) then
        if typeof(a1.valueOf) == "function" then
            local v1 = a1:valueOf()

            if not isObjectLike(v1) then
                return v1
            end
        end

        if typeof(a1.toJSON) == "function" then
            return a1:toJSON()
        end
    end

    return a1
end

function coerceString(a1) -- Line: 231; upvalues: GraphQLError (val), inspect (val)
    if typeof(a1) ~= "string" then
        error(GraphQLError.new(("String cannot represent a non string value: %s"):format((inspect(a1)))))
    end

    return a1
end

local v3 = GraphQLScalarType.new({
    name = "String",
    description = "The `String` scalar type represents textual data, represented as UTF-8 character sequences. The String type is most often used by GraphQL to represent free-form human-readable text.",
    serialize = function(a1) -- Line: 214; upvalues: serializeObject (ref), GraphQLError (val), inspect (val)
        local v1 = serializeObject(a1)

        if typeof(v1) == "string" then
            return v1
        end

        if typeof(v1) == "boolean" then
            if v1 then
                return "true"
            end

            return "false"
        end

        if typeof(v1) == "number" then
            local v2 = false

            if typeof(v1) == "number" then
                v2 = false

                if v1 ~= (1 / 0) then
                    v2 = v1 == v1
                end
            end

            if v2 then
                return (tostring(v1))
            end
        end

        error(GraphQLError.new(("String cannot represent value: %s"):format((inspect(a1)))))
    end,
    parseValue = coerceString,
    parseLiteral = function(a1) -- Line: 248; upvalues: Kind (val), GraphQLError (val), print (val)
        if a1.kind ~= Kind.STRING then
            error(GraphQLError.new(("String cannot represent a non string value: %s"):format((print(a1))), a1))
        end

        return a1.value
    end,
})

function coerceBoolean(a1) -- Line: 281; upvalues: GraphQLError (val), inspect (val)
    if typeof(a1) ~= "boolean" then
        error(GraphQLError.new(("Boolean cannot represent a non boolean value: %s"):format((inspect(a1)))))
    end

    return a1
end

local v4 = GraphQLScalarType.new({
    name = "Boolean",
    description = "The `Boolean` scalar type represents `true` or `false`.",
    serialize = function(a1) -- Line: 263; upvalues: serializeObject (ref), GraphQLError (val), inspect (val)
        local v1 = serializeObject(a1)

        if typeof(v1) == "boolean" then
            return v1
        end

        local v2 = false

        if typeof(v1) == "number" then
            v2 = false

            if v1 ~= (1 / 0) then
                v2 = v1 == v1
            end
        end

        if v2 then
            return v1 ~= 0
        end

        error(GraphQLError.new(("Boolean cannot represent a non boolean value: %s"):format((inspect(v1)))))
    end,
    parseValue = coerceBoolean,
    parseLiteral = function(a1) -- Line: 298; upvalues: Kind (val), GraphQLError (val), print (val)
        if a1.kind ~= Kind.BOOLEAN then
            error(GraphQLError.new(("Boolean cannot represent a non boolean value: %s"):format((print(a1))), a1))
        end

        return a1.value
    end,
})

function coerceID(a1) -- Line: 326; upvalues: Number (val), GraphQLError (val), inspect (val)
    if typeof(a1) == "string" then
        return a1
    end

    if typeof(a1) == "number" and Number.isInteger(a1) then
        return (tostring(a1))
    end

    error(GraphQLError.new(("ID cannot represent value: %s"):format((inspect(a1)))))
end

local v5 = GraphQLScalarType.new({
    name = "ID",
    description = "The `ID` scalar type represents a unique identifier, often used to refetch an object or as key for a cache. The ID type appears in a JSON response as a String; however, it is not intended to be human-readable. When expected as an input type, any string (such as `\"4\"`) or integer (such as `4`) input value will be accepted as an ID.",
    serialize = function(a1) -- Line: 313; upvalues: serializeObject (ref), Number (val), GraphQLError (val), inspect (val)
        local v1 = serializeObject(a1)

        if typeof(v1) == "string" then
            return v1
        end

        if Number.isInteger(v1) then
            return (tostring(v1))
        end

        error(GraphQLError.new(("ID cannot represent value: %s"):format((inspect(a1)))))
    end,
    parseValue = coerceID,
    parseLiteral = function(a1) -- Line: 342; upvalues: Kind (val), GraphQLError (val), print (val)
        if a1.kind ~= Kind.STRING and a1.kind ~= Kind.INT then
            error(GraphQLError.new("ID cannot represent a non-string and non-integer value: " .. print(a1), a1))
        end

        return a1.value
    end,
})
local u115 = Object.freeze({v3, v1, v2, v4, v5})

return {
    GraphQLInt = v1,
    GraphQLFloat = v2,
    GraphQLString = v3,
    GraphQLBoolean = v4,
    GraphQLID = v5,
    specifiedScalarTypes = u115,
    isSpecifiedScalarType = function(a1) -- Line: 364; upvalues: Array (val), u115 (val)
        return Array.some(
            u115,
            function(a1_2) -- Line: 365; upvalues: a1 (val)
                return a1.name == a1_2.name
            end
        )
    end,
}