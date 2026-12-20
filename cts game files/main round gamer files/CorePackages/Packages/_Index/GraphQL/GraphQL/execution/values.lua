-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.execution.values
-- Decompile time: 12.87 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Array = (require(Parent.LuauPolyfill)).Array
local null = require(Parent_2.luaUtils.null)
local isNillish = require(Parent_2.luaUtils.isNillish).isNillish

require(Parent_2.jsutils.ObjMap)

local keyMap = require(Parent_2.jsutils.keyMap).keyMap
local inspect = require(Parent_2.jsutils.inspect).inspect
local printPathArray = require(Parent_2.jsutils.printPathArray).printPathArray
local GraphQLError = require(Parent_2.error.GraphQLError).GraphQLError
local language = Parent_2.language

require(language.ast)

local Kind = require(language.kinds).Kind
local print = require(language.printer).print
local type = Parent_2.type

require(type.schema)
require(type.definition)
require(type.directives)

local definition_2 = require(Parent_2.type.definition)
local isInputType = definition_2.isInputType
local isNonNullType = definition_2.isNonNullType
local typeFromAST = require(Parent_2.utilities.typeFromAST).typeFromAST
local valueFromAST = require(Parent_2.utilities.valueFromAST).valueFromAST
local coerceInputValue = (require(Parent_2.utilities.coerceInputValue)).coerceInputValue
local coerceVariableValues = nil
local hasOwnProperty = nil

function coerceVariableValues(a1, a2, a3, a4)
    -- Line: 113
    -- upvalues: typeFromAST (val), isInputType (val), print (val), GraphQLError (val), hasOwnProperty (ref)
    -- upvalues: valueFromAST (val), isNonNullType (val), inspect (val), null (val), coerceInputValue (val)
    -- upvalues: printPathArray (val)
    -- types: a3: table, a4: function
    local v1, v2, v3
    local v4 = {}
    local v5, v6 = a1, a3

    for i, v in ipairs(a2) do
        local value = v.variable.name.value
        v1 = typeFromAST(v5, v.type)

        if not isInputType(v1) then
            v2 = print(v.type)
            a4(GraphQLError.new(("Variable \"$%s\" expected value of type \"%s\" which cannot be used as an input type."):format(value, v2), v.type))
        elseif hasOwnProperty(v6, value) then
            v2 = v6[value]

            if v2 ~= null or not isNonNullType(v1) then
                v4[value] = (coerceInputValue(
                    v2,
                    v1,
                    function(a1, a2, a3)
                        -- Line: 174
                        -- upvalues: value (val), inspect (upval), printPathArray (upval), a4 (val)
                        -- upvalues: GraphQLError (upval), v (val)
                        local v1 = (("Variable \"$%s\" got invalid value "):format(value)) .. inspect(a2)

                        if #a1 > 0 then
                            v1 = v1 .. (" at \"%s%s\""):format(value, (printPathArray(a1)))
                        end

                        a4(GraphQLError.new(v1 .. "; " .. a3.message, v, nil, nil, nil, a3.originalError))
                    end
                ))
            else
                v3 = inspect(v1)
                a4(GraphQLError.new(("Variable \"$%s\" of non-null type \"%s\" must not be null."):format(value, v3), v))
            end
        elseif v.defaultValue then
            v4[value] = (valueFromAST(v.defaultValue, v1))
        elseif isNonNullType(v1) then
            v2 = inspect(v1)
            a4(GraphQLError.new(("Variable \"$%s\" of required type \"%s\" was not provided."):format(value, v2), v))
        end
    end

    return v4
end

local function getArgumentValues(a1, a2, a3)
    -- Line: 207
    -- upvalues: keyMap (val), isNonNullType (val), GraphQLError (val), inspect (val), Kind (val), hasOwnProperty (ref)
    -- upvalues: isNillish (val), valueFromAST (val), print (val)
    local name, type, v1, v2, v3, value, value_2
    local v4 = {}
    local v5 = keyMap(
        if not a2.arguments then {} else a2.arguments,
        function(a1) -- Line: 217
            return a1.name.value
        end
    )
    local v6, v7 = a2, a3

    for i, v in ipairs(a1.args) do
        name = v.name
        type = v.type
        v1 = v5[name]

        if v1 then
            value = v1.value
            v2 = value.kind == Kind.NULL

            if value.kind ~= Kind.VARIABLE then
                if v2 and isNonNullType(type) then
                    error(GraphQLError.new((("Argument \"%s\" of non-null type \"%s\" "):format(name, (inspect(type)))) .. "must not be null.", value))
                end

                v3 = valueFromAST(value, type, v7)

                if v3 == nil then
                    error(GraphQLError.new(("Argument \"%s\" has invalid value %s."):format(name, (print(value))), value))
                end

                v4[name] = v3
            else
                value_2 = value.name.value

                if v7 == nil then
                    if v.defaultValue ~= nil then
                        v4[name] = v.defaultValue
                    elseif isNonNullType(type) then
                        error(GraphQLError.new((("Argument \"%s\" of required type \"%s\" "):format(name, (inspect(type)))) .. ("was provided the variable \"$%s\" which was not provided a runtime value."):format(value_2), value))
                    end
                elseif hasOwnProperty(v7, value_2) then
                    if (isNillish(v7[value_2])) and isNonNullType(type) then
                        error(GraphQLError.new((("Argument \"%s\" of non-null type \"%s\" "):format(name, (inspect(type)))) .. "must not be null.", value))
                    end

                    v3 = valueFromAST(value, type, v7)

                    if v3 == nil then
                        error(GraphQLError.new(("Argument \"%s\" has invalid value %s."):format(name, (print(value))), value))
                    end

                    v4[name] = v3
                elseif v.defaultValue ~= nil then
                    v4[name] = v.defaultValue
                elseif isNonNullType(type) then
                    error(GraphQLError.new((("Argument \"%s\" of required type \"%s\" "):format(name, (inspect(type)))) .. ("was provided the variable \"$%s\" which was not provided a runtime value."):format(value_2), value))
                end
            end
        elseif v.defaultValue ~= nil then
            v4[name] = v.defaultValue
        elseif isNonNullType(type) then
            error(GraphQLError.new((("Argument \"%s\" of required type \"%s\" "):format(name, (inspect(type)))) .. "was not provided.", v6))
        end
    end

    return v4
end

function hasOwnProperty(a1, a2) -- Line: 325; types: a2: string
    return a1[a2] ~= nil
end

return {
    getVariableValues = function(a1, a2, a3, a4)
        -- Line: 79
        -- upvalues: coerceVariableValues (ref), GraphQLError (val)
        -- types: a3: table, a4: table?
        local u4 = {}
        local maxErrors = nil

        if a4 ~= nil then
            maxErrors = a4.maxErrors
        end

        local success, err = pcall(
            coerceVariableValues,
            a1,
            a2,
            a3,
            function(a1) -- Line: 91; upvalues: maxErrors (ref), u4 (val), GraphQLError (upval)
                if maxErrors ~= nil then
                    local v1 = #u4

                    if maxErrors <= v1 then
                        error(GraphQLError.new("Too many errors processing variables, error limit reached. Execution aborted."))
                    end
                end

                table.insert(u4, a1)
            end
        )

        if not success then
            table.insert(u4, err)
        end

        if #u4 == 0 then
            return {coerced = err}
        end

        return {errors = u4}
    end,
    getArgumentValues = getArgumentValues,
    getDirectiveValues = function(a1, a2, a3) -- Line: 305; upvalues: Array (val), getArgumentValues (ref); types: a2: table
        local v1 = if not a2.directives then
            nil
        else
            Array.find(
                a2.directives,
                function(a1_2) -- Line: 312; upvalues: a1 (val)
                    return a1_2.name.value == a1.name
                end
            )

        if v1 then
            return getArgumentValues(a1, v1, a3)
        end

        return nil
    end,
}