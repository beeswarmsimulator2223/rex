-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.utilities.printSchema
-- Decompile time: 17.67 ms

local Parent = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local inspect = require(script.Parent.Parent.jsutils.inspect).inspect
local invariant = require(script.Parent.Parent.jsutils.invariant).invariant
local print = require(script.Parent.Parent.language.printer).print
local printBlockString = require(script.Parent.Parent.language.blockString).printBlockString
local isIntrospectionType = require(script.Parent.Parent.type.introspection).isIntrospectionType
local GraphQLString = require(script.Parent.Parent.type.scalars).GraphQLString
local isSpecifiedScalarType = require(script.Parent.Parent.type.scalars).isSpecifiedScalarType
local directives = require(script.Parent.Parent.type.directives)
local DEFAULT_DEPRECATION_REASON = directives.DEFAULT_DEPRECATION_REASON
local isSpecifiedDirective = directives.isSpecifiedDirective
local definition = require(script.Parent.Parent.type.definition)
local isScalarType = definition.isScalarType
local isObjectType = definition.isObjectType
local isInterfaceType = definition.isInterfaceType
local isUnionType = definition.isUnionType
local isEnumType = definition.isEnumType
local isInputObjectType = definition.isInputObjectType

require(script.Parent.Parent.type.schema)
require(script.Parent.Parent.language.ast)

local astFromValue = require(script.Parent.astFromValue).astFromValue
local NULL = (require(script.Parent.astFromValue)).NULL
local isNillish_2 = require(script.Parent.Parent.luaUtils.isNillish)
local isNillish = isNillish_2.isNillish
local isNotNillish = isNillish_2.isNotNillish
local printScalar = nil
local printDescription = nil
local printFilteredSchema = nil
local isDefinedType = nil
local printSchemaDefinition = nil
local printDirective = nil
local printType = nil
local isSchemaOfCommonNames = nil
local printObject = nil
local printArgs = nil
local printInputValue = nil
local printDeprecated = nil
local printBlock = nil
local printInterface = nil
local printUnion = nil
local printEnum = nil
local printInputObject = nil
local printSpecifiedByUrl = nil
local printFields = nil

function isDefinedType(a1) -- Line: 86; upvalues: isSpecifiedScalarType (val), isIntrospectionType (val)
    return not isSpecifiedScalarType(a1) and not isIntrospectionType(a1)
end

function printFilteredSchema(a1, a2, a3)
    -- Line: 90
    -- upvalues: Array (val), printSchemaDefinition (ref), printDirective (ref), printType (ref), Boolean (val)
    -- types: a2: function, a3: function
    local v1 = Array.filter(a1:getDirectives(), a2)
    local v2 = Array.filter(a1:getTypeMap():values(), a3)

    return (Array.join(
        Array.filter(
            Array.concat(
                {printSchemaDefinition(a1)},
                Array.map(
                    v1,
                    function(a1) -- Line: 103; upvalues: printDirective (upval)
                        return printDirective(a1)
                    end
                ),
                Array.map(
                    v2,
                    function(a1) -- Line: 106; upvalues: printType (upval)
                        return printType(a1)
                    end
                )
            ),
            function(a1) -- Line: 111; upvalues: Boolean (upval)
                return Boolean.toJSBoolean(a1)
            end
        ),
        "\n\n"
    ))
        .. "\n"
end

function printSchemaDefinition(a1)
    -- Line: 118
    -- upvalues: isNillish (val), isSchemaOfCommonNames (ref), isNotNillish (val), printDescription (ref), Array (val)
    if isNillish(a1.description) and isSchemaOfCommonNames(a1) then
        return
    end

    local v1 = {}
    local v2 = a1:getQueryType()

    if isNotNillish(v2) then
        table.insert(v1, (("  query: %s"):format(v2.name)))
    end

    local v3 = a1:getMutationType()

    if isNotNillish(v3) then
        table.insert(v1, (("  mutation: %s"):format(v3.name)))
    end

    local v4 = a1:getSubscriptionType()

    if isNotNillish(v4) then
        table.insert(v1, (("  subscription: %s"):format(v4.name)))
    end

    return (printDescription(a1)) .. ("schema {\n%s\n}"):format((Array.join(v1, "\n")))
end

function isSchemaOfCommonNames(a1) -- Line: 164; upvalues: isNotNillish (val)
    local v1 = a1:getQueryType()

    if isNotNillish(v1) and v1.name ~= "Query" then
        return false
    end

    local v2 = a1:getMutationType()

    if isNotNillish(v2) and v2.name ~= "Mutation" then
        return false
    end

    local v3 = a1:getSubscriptionType()

    if isNotNillish(v3) and v3.name ~= "Subscription" then
        return false
    end

    return true
end

function printType(a1)
    -- Line: 190
    -- upvalues: isScalarType (val), printScalar (ref), isObjectType (val), printObject (ref), isInterfaceType (val)
    -- upvalues: printInterface (ref), isUnionType (val), printUnion (ref), isEnumType (val), printEnum (ref)
    -- upvalues: isInputObjectType (val), printInputObject (ref), invariant (val), inspect (val)
    if isScalarType(a1) then
        return printScalar(a1)
    end

    if isObjectType(a1) then
        return printObject(a1)
    end

    if isInterfaceType(a1) then
        return printInterface(a1)
    end

    if isUnionType(a1) then
        return printUnion(a1)
    end

    if isEnumType(a1) then
        return printEnum(a1)
    end

    if isInputObjectType(a1) then
        return printInputObject(a1)
    end

    invariant(false, "Unexpected type: " .. inspect(a1))

    return ""
end

function printScalar(a1) -- Line: 218; upvalues: printDescription (ref), printSpecifiedByUrl (ref)
    return (printDescription(a1)) .. (("scalar %s"):format(a1.name)) .. printSpecifiedByUrl(a1)
end

local function printImplementedInterfaces(a1) -- Line: 222; upvalues: Array (val)
    local v1 = a1.getInterfaces(a1)

    if #v1 > 0 then
        return " implements "
            .. Array.join(
                Array.map(
                    v1,
                    function(a1) -- Line: 230
                        return a1.name
                    end
                ),
                " & "
            )
    end

    return ""
end

function printObject(a1)
    -- Line: 238
    -- upvalues: printDescription (ref), printImplementedInterfaces (val), printFields (ref)
    return (printDescription(a1))
        .. (("type %s"):format(a1.name)) .. (printImplementedInterfaces(a1)) .. printFields(a1)
end

function printInterface(a1)
    -- Line: 245
    -- upvalues: printDescription (ref), printImplementedInterfaces (val), printFields (ref)
    return (printDescription(a1))
        .. (("interface %s"):format(a1.name)) .. (printImplementedInterfaces(a1)) .. printFields(a1)
end

function printUnion(a1) -- Line: 252; upvalues: Array (val), printDescription (ref)
    local v1 = a1:getTypes()
    local v2 = if not (#v1 > 0) then "" else " = " .. Array.join(v1, " | ")

    return (printDescription(a1)) .. "union " .. a1.name .. v2
end

function printEnum(a1)
    -- Line: 259
    -- upvalues: Array (val), printDescription (ref), printDeprecated (ref), printBlock (ref)
    local v1 = Array.map(
        a1:getValues(),
        function(a1, a2) -- Line: 261; upvalues: printDescription (upval), printDeprecated (upval)
            return (printDescription(a1, "  ", a2 == 1))
                .. "  " .. a1.name .. printDeprecated(a1.deprecationReason)
        end
    )
    return (printDescription(a1)) .. (("enum %s"):format(a1.name)) .. printBlock(v1)
end

function printInputObject(a1)
    -- Line: 271
    -- upvalues: Array (val), printDescription (ref), printInputValue (ref), printBlock (ref)
    local v1 = Array.map(
        a1:getFields():values(),
        function(a1, a2) -- Line: 274; upvalues: printDescription (upval), printInputValue (upval)
            return (printDescription(a1, "  ", a2 == 1)) .. "  " .. printInputValue(a1)
        end
    )
    return (printDescription(a1)) .. (("input %s"):format(a1.name)) .. printBlock(v1)
end

function printFields(a1)
    -- Line: 281
    -- upvalues: Array (val), printDescription (ref), printArgs (ref), printDeprecated (ref), printBlock (ref)
    return printBlock(
        (Array.map(
            a1.getFields(a1):values(),
            function(a1, a2)
                -- Line: 287
                -- upvalues: printDescription (upval), printArgs (upval), printDeprecated (upval)
                return (printDescription(a1, "  ", a2 == 1))
                    .. "  "
                        .. a1.name
                            .. (printArgs(a1.args, "  "))
                                .. ": "
                                    .. (tostring(a1.type))
                                        .. printDeprecated(a1.deprecationReason)
            end
        ))
    )
end

function printBlock(a1) -- Line: 301; upvalues: Array (val)
    if #a1 ~= 0 then
        return " {\n" .. (Array.join(a1, "\n")) .. "\n}"
    end

    return ""
end

function printArgs(a1, a2)
    -- Line: 305
    -- upvalues: Array (val), isNillish (val), printInputValue (ref), printDescription (ref)
    -- types: a2: string?
    local u3 = if a2 == nil then "" else a2

    if #a1 == 0 then
        return ""
    end

    if Array.every(
        a1,
        function(a1) -- Line: 314; upvalues: isNillish (upval)
            return isNillish(a1.description)
        end
    ) then
        return "(" .. (Array.join(Array.map(a1, printInputValue), ", ")) .. ")"
    end

    return "(\n"
        .. (Array.join(
            Array.map(
                a1,
                function(a1, a2) -- Line: 326; upvalues: printDescription (upval), u3 (val), printInputValue (upval)
                    local v1 = printDescription
                    local v2 = a2 == 1
                    v1 = v1(a1, "  " .. u3, v2)

                    return v1 .. "  " .. u3 .. printInputValue(a1)
                end
            ),
            "\n"
        ))
            .. "\n" .. u3 .. ")"
end

function printInputValue(a1)
    -- Line: 339
    -- upvalues: astFromValue (val), isNotNillish (val), print (val), printDeprecated (ref)
    local v1 = astFromValue(a1.defaultValue, a1.type)
    local v2 = a1.name .. ": " .. tostring(a1.type)

    if isNotNillish(v1) then
        v2 = v2 .. (" = %s"):format((print(v1)))
    end

    return v2 .. printDeprecated(a1.deprecationReason)
end

function printDirective(a1) -- Line: 351; upvalues: printDescription (ref), printArgs (ref), Array (val)
    local v1 = printDescription(a1)
    local name = a1.name

    return v1
        .. "directive @"
            .. name
                .. (printArgs(a1.args))
                    .. (if not a1.isRepeatable then "" else " repeatable")
                        .. " on " .. Array.join(a1.locations, " | ")
end

function printDeprecated(a1)
    -- Line: 361
    -- upvalues: isNillish (val), astFromValue (val), GraphQLString (val), DEFAULT_DEPRECATION_REASON (val), print (val)
    -- types: a1: string?
    if isNillish(a1) then
        return ""
    end

    local v1 = astFromValue(a1, GraphQLString)

    if v1 and a1 ~= DEFAULT_DEPRECATION_REASON then
        return " @deprecated(reason: " .. (print(v1)) .. ")"
    end

    return " @deprecated"
end

function printSpecifiedByUrl(a1)
    -- Line: 376
    -- upvalues: isNillish (val), astFromValue (val), GraphQLString (val), invariant (val), print (val)
    if isNillish(a1.specifiedByUrl) then
        return ""
    end

    local v1 = astFromValue(a1.specifiedByUrl, GraphQLString)
    invariant(v1, "Unexpected null value returned from `astFromValue` for specifiedByUrl")

    return " @specifiedBy(url: " .. (print(v1)) .. ")"
end

function printDescription(a1, a2, a3)
    -- Line: 390
    -- upvalues: isNillish (val), printBlockString (val), Boolean (val)
    -- types: a1: table, a2: string?, a3: boolean?
    local v1 = if a2 == nil then "" else a2
    local v2 = if a3 == nil then true else a3
    local description = a1.description

    if isNillish(description) then
        return ""
    end

    local v3 = printBlockString(description, "", 70 < (string.len(description)))

    return (if not Boolean.toJSBoolean(v1) then v1 else if v2 then v1 else "\n" .. v1)
        .. (string.gsub(v3, "\n", "\n" .. v1)) .. "\n"
end

return {
    printSchema = function(a1) -- Line: 76; upvalues: printFilteredSchema (ref), isSpecifiedDirective (val), isDefinedType (ref)
        return printFilteredSchema(
            a1,
            function(a1) -- Line: 77; upvalues: isSpecifiedDirective (upval)
                return not isSpecifiedDirective(a1)
            end,
            isDefinedType
        )
    end,
    printIntrospectionSchema = function(a1)
        -- Line: 82
        -- upvalues: printFilteredSchema (ref), isSpecifiedDirective (val), isIntrospectionType (val)
        return printFilteredSchema(a1, isSpecifiedDirective, isIntrospectionType)
    end,
    printType = printType,
    NULL = NULL,
}