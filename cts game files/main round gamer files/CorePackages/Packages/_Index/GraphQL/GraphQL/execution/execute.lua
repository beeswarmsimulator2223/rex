-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.execution.execute
-- Decompile time: 38.13 ms

local Parent_2 = script.Parent.Parent
local jsutils = Parent_2.jsutils
local error_2 = Parent_2.error
local language = Parent_2.language
local type = Parent_2.type
local utilities = Parent_2.utilities
local luaUtils = Parent_2.luaUtils
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Error = LuauPolyfill.Error
local Map = LuauPolyfill.Map
local Set = LuauPolyfill.Set
local instanceof = LuauPolyfill.instanceof

require(jsutils.ObjMap)
require(jsutils.PromiseOrValue)

local Promise = require(Parent_2.Parent.Promise)
local null = require(luaUtils.null)
local isNillish = require(luaUtils.isNillish).isNillish
local inspect = require(jsutils.inspect).inspect
local memoize3_3 = (require(jsutils.memoize3)).memoize3
local invariant = require(jsutils.invariant).invariant
local devAssert = require(jsutils.devAssert).devAssert
local isPromise = require(jsutils.isPromise).isPromise
local isObjectLike = require(jsutils.isObjectLike).isObjectLike
local promiseReduce = require(jsutils.promiseReduce).promiseReduce
local promiseForObject = require(jsutils.promiseForObject).promiseForObject
local Path = require(jsutils.Path)
local addPath = Path.addPath
local pathToArray = Path.pathToArray
local isIteratableObject = require(jsutils.isIteratableObject).isIteratableObject

require(error_2.formatError)

local GraphQLError = require(error_2.GraphQLError).GraphQLError
local locatedError = require(error_2.locatedError).locatedError

require(language.ast)

local Kind = require(Parent_2.language.kinds).Kind
require(type.schema)

local definition = require(type.definition)
local assertValidSchema = require(type.validate).assertValidSchema
local introspection = require(type.introspection)
local SchemaMetaFieldDef = introspection.SchemaMetaFieldDef
local TypeMetaFieldDef = introspection.TypeMetaFieldDef
local TypeNameMetaFieldDef = introspection.TypeNameMetaFieldDef
local directives = require(type.directives)
local GraphQLIncludeDirective = directives.GraphQLIncludeDirective
local GraphQLSkipDirective = directives.GraphQLSkipDirective
local isObjectType = definition.isObjectType
local isAbstractType = definition.isAbstractType
local isLeafType = definition.isLeafType
local isListType = definition.isListType
local isNonNullType = definition.isNonNullType
local typeFromAST = require(utilities.typeFromAST).typeFromAST
local getOperationRootType = require(utilities.getOperationRootType).getOperationRootType
local values = require(script.Parent.values)
local getVariableValues = values.getVariableValues
local getArgumentValues = values.getArgumentValues
local getDirectiveValues = values.getDirectiveValues
local assertValidExecutionArguments = nil
local buildExecutionContext = nil
local collectFields = nil
local buildResolveInfo = nil
local u143 = nil
local u144 = nil
local getFieldDef = nil
local buildResponse = nil
local executeOperation = nil
local executeFieldsSerially = nil
local executeFields = nil
local shouldIncludeNode = nil
local doesFragmentConditionMatch = nil
local getFieldEntryKey = nil
local resolveField = nil
local handleFieldError = nil
local completeValue = nil
local completeListValue = nil
local completeLeafValue = nil
local completeAbstractValue = nil
local ensureValidRuntimeType = nil
local completeObjectValue = nil
local invalidReturnTypeError = nil
local collectAndExecuteSubfields = nil
local u164 = nil

local function execute(a1)
    -- Line: 225
    -- upvalues: assertValidExecutionArguments (ref), buildExecutionContext (ref), Array (val), executeOperation (ref)
    -- upvalues: buildResponse (ref)
    -- types: a1: table
    local schema = a1.schema
    local document = a1.document
    local rootValue = a1.rootValue
    local contextValue = a1.contextValue
    local variableValues = a1.variableValues
    local operationName = a1.operationName
    local fieldResolver = a1.fieldResolver
    local typeResolver = a1.typeResolver

    assertValidExecutionArguments(schema, document, variableValues)

    local v1 = buildExecutionContext(schema, document, rootValue, contextValue, variableValues, operationName, fieldResolver, typeResolver)

    if not Array.isArray(v1) and v1.schema then
        return buildResponse(v1, (executeOperation(v1, v1.operation, rootValue)))
    end

    return {errors = v1}
end

function buildResponse(a1, a2) -- Line: 294; upvalues: isPromise (val), buildResponse (ref); types: a1: table
    if isPromise(a2) then
        return a2:andThen(function(a1_2) -- Line: 301; upvalues: buildResponse (upval), a1 (val)
            return buildResponse(a1, a1_2)
        end)
    end

    if #a1.errors == 0 then
        return {data = a2}
    end

    return {errors = a1.errors, data = a2}
end

function assertValidExecutionArguments(a1, a2, a3)
    -- Line: 320
    -- upvalues: devAssert (val), assertValidSchema (val), isObjectLike (val)
    -- types: a3: table?
    devAssert(a2, "Must provide document.")
    assertValidSchema(a1)

    local v1 = true

    if a3 ~= nil then
        v1 = isObjectLike(a3)
    end

    devAssert(v1, "Variables must be provided as an Object where each property is a variable value. Perhaps look to see if an unparsed JSON string was provided.")
end

function buildExecutionContext(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 345
    -- upvalues: Kind (val), GraphQLError (val), getVariableValues (val), u144 (ref), u143 (ref)
    -- types: a5: table?, a6: string?
    local name
    local v1 = nil
    local v2 = {}
    local v3, v4, v5, v6, v7, v8, v9 = a6, a1, a5, a3, a4, a7, a8

    for i, v in ipairs(a2.definitions) do
        if v.kind ~= Kind.OPERATION_DEFINITION then
            if v.kind == Kind.FRAGMENT_DEFINITION then
                v2[v.name.value] = v
            end
        elseif v3 ~= nil then
            name = v.name and v.name.value

            if name == v3 then
                v1 = v
            end
        else
            if v1 ~= nil then
                return {
                    GraphQLError.new("Must provide operation name if query contains multiple operations."),
                }
            end

            v1 = v
        end
    end

    if not v1 then
        if v3 ~= nil then
            return {GraphQLError.new(("Unknown operation named \"%s\"."):format(v3))}
        end

        return {GraphQLError.new("Must provide an operation.")}
    end

    local v10 = if not v5 then {} else v5
    local v11 = getVariableValues(
        v4,
        v1.variableDefinitions or {},
        v10,
        {maxErrors = 50}
    )

    if v11.errors then
        return v11.errors
    end

    return {
        schema = v4,
        fragments = v2,
        rootValue = v6,
        contextValue = v7,
        operation = v1,
        variableValues = v11.coerced,
        fieldResolver = v8 or u144,
        typeResolver = v9 or u143,
        errors = {},
    }
end

function executeOperation(a1, a2, a3)
    -- Line: 421
    -- upvalues: getOperationRootType (val), collectFields (ref), Map (val), executeFieldsSerially (ref)
    -- upvalues: executeFields (ref), isPromise (val), Promise (val), null (val)
    -- types: a1: table
    local v1, v2
    local v3 = getOperationRootType(a1.schema, a2)
    local v4 = collectFields(
        a1,
        v3,
        a2.selectionSet,
        Map.new(),
        {}
    )

    if a2.operation ~= "mutation" then
        local success_2, err_2 = pcall(executeFields, a1, v3, a3, nil, v4)
        v1 = success_2
        v2 = err_2
    else
        local success, err = pcall(executeFieldsSerially, a1, v3, a3, nil, v4)
        v1 = success
        v2 = err
    end

    if isPromise(v2) then
        return v2:andThen(
            nil,
            function(a1_2) -- Line: 450; upvalues: a1 (val), Promise (upval), null (upval)
                table.insert(a1.errors, a1_2)
                return Promise.resolve(null)
            end
        )
    end

    if v1 then
        return v2
    end

    table.insert(a1.errors, v2)

    return null
end

function executeFieldsSerially(a1, a2, a3, a4, a5)
    -- Line: 467
    -- upvalues: promiseReduce (val), addPath (val), resolveField (ref), isPromise (val)
    -- types: a1: table
    return promiseReduce(
        a5:keys(),
        function(a1_2, a2_2)
            -- Line: 477
            -- upvalues: a5 (val), addPath (upval), a4 (val), a2 (val), resolveField (upval), a1 (val), a3 (val)
            -- upvalues: isPromise (upval)
            -- types: a2_2: string
            local v1 = a5[a2_2]
            local v2 = addPath(a4, a2_2, a2.name)
            local v3 = resolveField(a1, a2, a3, v1, v2)

            if v3 == nil then
                return a1_2
            end

            if isPromise(v3) then
                return v3:andThen(function(a1) -- Line: 489; upvalues: a1_2 (val), a2_2 (val)
                    a1_2[a2_2] = a1
                    return a1_2
                end)
            end

            a1_2[a2_2] = v3

            return a1_2
        end,
        {}
    )
end

function executeFields(a1, a2, a3, a4, a5)
    -- Line: 508
    -- upvalues: addPath (val), resolveField (ref), isPromise (val), promiseForObject (val)
    -- types: a1: table
    local v1, v2, v3
    local v4 = {}
    local v5 = false

    for i, v in ipairs(a5:keys()) do
        v1 = a5[v]
        v2 = addPath(a4, v, a2.name)
        v3 = resolveField(a1, a2, a3, v1, v2)

        if v3 ~= nil then
            v4[v] = v3

            if isPromise(v3) then
                v5 = true
            end
        end
    end

    if not v5 then
        return v4
    end

    return promiseForObject(v4)
end

function collectFields(a1, a2, a3, a4, a5)
    -- Line: 555
    -- upvalues: Kind (val), shouldIncludeNode (ref), getFieldEntryKey (ref), doesFragmentConditionMatch (ref)
    -- upvalues: collectFields (ref)
    -- types: a1: table
    local v1, v2, value
    local v3, v4, v5, v6 = a4, a1, a2, a5

    for i, v in ipairs(a3.selections) do
        if v.kind ~= Kind.FIELD then
            if v.kind ~= Kind.INLINE_FRAGMENT then
                if v.kind == Kind.FRAGMENT_SPREAD then
                    value = v.name.value

                    if not v6[value] and shouldIncludeNode(v4, v) then
                        v6[value] = true
                        v2 = v4.fragments[value]

                        if v2 and doesFragmentConditionMatch(v4, v2, v5) then
                            collectFields(v4, v5, v2.selectionSet, v3, v6)
                        end
                    end
                end
            elseif shouldIncludeNode(v4, v) and doesFragmentConditionMatch(v4, v, v5) then
                collectFields(v4, v5, v.selectionSet, v3, v6)
            end
        elseif shouldIncludeNode(v4, v) then
            v1 = getFieldEntryKey(v)

            if not v3[v1] then
                v3[v1] = {}
            end

            table.insert(v3[v1], v)
        end
    end

    return v3
end

function shouldIncludeNode(a1, a2)
    -- Line: 616
    -- upvalues: getDirectiveValues (val), GraphQLSkipDirective (val), GraphQLIncludeDirective (val)
    -- types: a1: table
    local v1 = getDirectiveValues(GraphQLSkipDirective, a2, a1.variableValues)

    if (v1 and v1["if"]) == true then
        return false
    end

    local v2 = getDirectiveValues(GraphQLIncludeDirective, a2, a1.variableValues)

    if (v2 and v2["if"]) == false then
        return false
    end

    return true
end

function doesFragmentConditionMatch(a1, a2, a3)
    -- Line: 638
    -- upvalues: typeFromAST (val), isAbstractType (val)
    -- types: a1: table
    local typeCondition = a2.typeCondition

    if not typeCondition then
        return true
    end

    local v1 = typeFromAST(a1.schema, typeCondition)

    if v1 == a3 then
        return true
    end

    if isAbstractType(v1) then
        return a1.schema:isSubType(v1, a3)
    end

    return false
end

function getFieldEntryKey(a1) -- Line: 670
    if a1.alias then
        return a1.alias.value
    end

    return a1.name.value
end

function resolveField(a1, a2, a3, a4, a5)
    -- Line: 680
    -- upvalues: getFieldDef (ref), buildResolveInfo (ref), getArgumentValues (val), isPromise (val)
    -- upvalues: completeValue (ref), locatedError (val), pathToArray (val), handleFieldError (ref)
    -- types: a1: table
    local value = a4[1].name.value
    local u12 = getFieldDef(a1.schema, a2, value)

    if not u12 then
        return
    end

    local type = u12.type
    local resolve = if not u12.resolve then a1.fieldResolver else u12.resolve
    local u28 = buildResolveInfo(a1, u12, a4, a2, a5)
    local success, err = pcall(function()
        -- Line: 711
        -- upvalues: getArgumentValues (upval), u12 (val), a4 (val), a1 (val), resolve (val), a3 (val), u28 (val)
        -- upvalues: isPromise (upval), completeValue (upval), type (val), a5 (val), locatedError (upval)
        -- upvalues: pathToArray (upval), handleFieldError (upval)
        local v1 = resolve(a3, getArgumentValues(u12, a4[1], a1.variableValues), a1.contextValue, u28)
        local v2 = if not isPromise(v1) then
            completeValue(a1, type, a4, u28, a5, v1)
        else
            v1:andThen(function(a1_2)
                -- Line: 736
                -- upvalues: completeValue (upval), a1 (upval), type (upval), a4 (upval), u28 (upval), a5 (upval)
                return completeValue(a1, type, a4, u28, a5, a1_2)
            end)

        if isPromise(v2) then
            return v2:andThen(
                nil,
                function(a1_2)
                    -- Line: 746
                    -- upvalues: locatedError (upval), a4 (upval), pathToArray (upval), a5 (upval)
                    -- upvalues: handleFieldError (upval), type (upval), a1 (upval)
                    return handleFieldError(locatedError(a1_2, a4, pathToArray(a5)), type, a1)
                end
            )
        end

        return v2
    end)

    if not success then
        return handleFieldError(locatedError(err, a4, pathToArray(a5)), type, a1)
    end

    return err
end

function buildResolveInfo(a1, a2, a3, a4, a5) -- Line: 766; types: a1: table
    return {
        fieldName = a2.name,
        fieldNodes = a3,
        returnType = a2.type,
        parentType = a4,
        path = a5,
        schema = a1.schema,
        fragments = a1.fragments,
        rootValue = a1.rootValue,
        operation = a1.operation,
        variableValues = a1.variableValues,
    }
end

function handleFieldError(a1, a2, a3) -- Line: 789; upvalues: isNonNullType (val), null (val); types: a3: table
    if isNonNullType(a2) then
        error(a1)
    end

    table.insert(a3.errors, a1)

    return null
end

function completeValue(a1, a2, a3, a4, a5, a6)
    -- Line: 827
    -- upvalues: instanceof (val), Error (val), isNonNullType (val), completeValue (ref), isNillish (val), null (val)
    -- upvalues: isListType (val), completeListValue (ref), isLeafType (val), completeLeafValue (ref)
    -- upvalues: isAbstractType (val), completeAbstractValue (ref), isObjectType (val), completeObjectValue (ref)
    -- upvalues: invariant (val), inspect (val)
    -- types: a1: table
    if instanceof(a6, Error) then
        error(a6)
    end

    if isNonNullType(a2) then
        local v1 = completeValue(a1, a2.ofType, a3, a4, a5, a6)

        if isNillish(v1) then
            error(Error.new(("Cannot return null for non-nullable field %s.%s."):format(a4.parentType.name, a4.fieldName)))
        end

        return v1
    end

    if isNillish(a6) then
        return null
    end

    if isListType(a2) then
        return completeListValue(a1, a2, a3, a4, a5, a6)
    end

    if isLeafType(a2) then
        return completeLeafValue(a2, a6)
    end

    if isAbstractType(a2) then
        return completeAbstractValue(a1, a2, a3, a4, a5, a6)
    end

    if isObjectType(a2) then
        return completeObjectValue(a1, a2, a3, a4, a5, a6)
    end

    invariant(false, "Cannot complete value of unexpected output type: " .. inspect(a2))
    assert(false, "Cannot complete value of unexpected output type: " .. (inspect(a2)))
end

function completeListValue(a1, a2, a3, a4, a5, a6)
    -- Line: 932
    -- upvalues: instanceof (val), Set (val), isIteratableObject (val), GraphQLError (val), Array (val), addPath (val)
    -- upvalues: isPromise (val), completeValue (ref), locatedError (val), pathToArray (val), handleFieldError (ref)
    -- upvalues: Promise (val)
    -- types: a1: table
    if instanceof(a6, Set) then
        local v1 = {}

        for i, j in a6 do
            table.insert(v1, j)
        end

        a6 = v1
    end

    if not isIteratableObject(a6) then
        error(GraphQLError.new(("Expected Iterable, but did not find one for field \"%s.%s\"."):format(a4.parentType.name, a4.fieldName)))
    end

    local ofType = a2.ofType
    local u49 = false
    local u50 = false
    local v2 = Array.from(
        a6,
        function(a1_2, a2)
            -- Line: 967
            -- upvalues: addPath (upval), a5 (val), isPromise (upval), completeValue (upval), a1 (val), ofType (val)
            -- upvalues: a3 (val), a4 (val), u49 (ref), locatedError (upval), pathToArray (upval)
            -- upvalues: handleFieldError (upval), u50 (ref)
            local u6 = addPath(a5, a2, nil)
            local success, err = pcall(function()
                -- Line: 972
                -- upvalues: isPromise (upval), a1_2 (val), completeValue (upval), a1 (upval), ofType (upval)
                -- upvalues: a3 (upval), a4 (upval), u6 (val), u49 (upval), locatedError (upval), pathToArray (upval)
                -- upvalues: handleFieldError (upval), u50 (upval)
                local v1 = if not isPromise(a1_2) then
                    completeValue(a1, ofType, a3, a4, u6, a1_2)
                else
                    a1_2:andThen(function(a1_2)
                        -- Line: 975
                        -- upvalues: completeValue (upval), a1 (upval), ofType (upval), a3 (upval), a4 (upval)
                        -- upvalues: u6 (upval)
                        return completeValue(a1, ofType, a3, a4, u6, a1_2)
                    end)

                if isPromise(v1) then
                    u49 = true
                    return v1:andThen(
                        nil,
                        function(a1_2)
                            -- Line: 993
                            -- upvalues: locatedError (upval), a3 (upval), pathToArray (upval), u6 (upval)
                            -- upvalues: handleFieldError (upval), ofType (upval), a1 (upval)
                            return handleFieldError(locatedError(a1_2, a3, pathToArray(u6)), ofType, a1)
                        end
                    )
                end

                u50 = true

                return v1
            end)

            if not success then
                return handleFieldError(locatedError(err, a3, pathToArray(u6)), ofType, a1)
            end

            return err
        end
    )

    if u50 and u49 then
        v2 = Array.map(
            v2,
            function(a1) -- Line: 1015; upvalues: isPromise (upval), Promise (upval)
                if isPromise(a1) then
                    return a1
                end

                return (Promise.resolve(a1))
            end
        )
    end

    return if not u49 then v2 else Promise.all(v2)
end

function completeLeafValue(a1, a2) -- Line: 1028; upvalues: Error (val), inspect (val)
    local v1 = a1:serialize(a2)

    if v1 == nil then
        error(Error.new((("Expected a value of type \"%s\" but "):format((inspect(a1)))) .. ("received: %s"):format((inspect(a2)))))
    end

    return v1
end

function completeAbstractValue(a1, a2, a3, a4, a5, a6)
    -- Line: 1048
    -- upvalues: isPromise (val), completeObjectValue (ref), ensureValidRuntimeType (ref)
    -- types: a1: table
    local v1 = (if not a2.resolveType then a1.typeResolver else a2.resolveType)(a6, a1.contextValue, a4, a2)

    if isPromise(v1) then
        return v1:andThen(function(a1_2)
            -- Line: 1066
            -- upvalues: completeObjectValue (upval), a1 (val), ensureValidRuntimeType (upval), a2 (val), a3 (val)
            -- upvalues: a4 (val), a6 (val), a5 (val)
            return completeObjectValue(a1, ensureValidRuntimeType(a1_2, a1, a2, a3, a4, a6), a3, a4, a5, a6)
        end)
    end

    return completeObjectValue(a1, ensureValidRuntimeType(v1, a1, a2, a3, a4, a6), a3, a4, a5, a6)
end

function ensureValidRuntimeType(a1, a2, a3, a4, a5, a6)
    -- Line: 1103
    -- upvalues: GraphQLError (val), isObjectType (val), inspect (val)
    -- types: a2: table
    if a1 == nil then
        error(GraphQLError.new(("Abstract type \"%s\" must resolve to an Object type at runtime for field \"%s.%s\". Either the \"%s\" type should provide a \"resolveType\" function or each possible type should provide an \"isTypeOf\" function."):format(a3.name, a5.parentType.name, a5.fieldName, a3.name), a4))
    end

    if isObjectType(a1) then
        error(GraphQLError.new("Support for returning GraphQLObjectType from resolveType was removed in graphql-js@16.0.0 please return type name instead."))
    end

    if typeof(a1) ~= "string" then
        error(GraphQLError.new((("Abstract type \"%s\" must resolve to an Object type at runtime for field \"%s.%s\" with "):format(a3.name, a5.parentType.name, a5.fieldName)) .. ("value %s, received \"%s\"."):format(inspect(a6), (inspect(a1)))))
    end

    local v1 = a2.schema:getType(a1)

    if v1 == nil then
        error(GraphQLError.new(("Abstract type \"%s\" was resolve to a type \"%s\" that does not exist inside schema."):format(a3.name, a1), a4))
    end

    if not isObjectType(v1) then
        error(GraphQLError.new(("Abstract type \"%s\" was resolve to a non-object type \"%s\"."):format(a3.name, a1), a4))
    end

    if not a2.schema:isSubType(a3, v1) then
        error(GraphQLError.new(("Runtime Object type \"%s\" is not a possible type for \"%s\"."):format(v1.name, a3.name), a4))
    end

    return v1
end

function completeObjectValue(a1, a2, a3, a4, a5, a6)
    -- Line: 1190
    -- upvalues: isPromise (val), invalidReturnTypeError (ref), collectAndExecuteSubfields (ref)
    -- types: a1: table
    if a2.isTypeOf ~= nil then
        local v1 = a2.isTypeOf(a2, a6, a1.contextValue, a4)

        if isPromise(v1) then
            return v1:andThen(function(a1_2)
                -- Line: 1206
                -- upvalues: invalidReturnTypeError (upval), a2 (val), a6 (val), a3 (val)
                -- upvalues: collectAndExecuteSubfields (upval), a1 (val), a5 (val)
                if not a1_2 then
                    error(invalidReturnTypeError(a2, a6, a3))
                end

                return collectAndExecuteSubfields(a1, a2, a3, a5, a6)
            end)
        end

        if not v1 then
            error(invalidReturnTypeError(a2, a6, a3))
        end
    end

    return collectAndExecuteSubfields(a1, a2, a3, a5, a6)
end

function invalidReturnTypeError(a1, a2, a3) -- Line: 1223; upvalues: GraphQLError (val), inspect (val)
    return GraphQLError.new(("Expected value of type \"%s\" but got: %s."):format(a1.name, (inspect(a2))), a3)
end

function collectAndExecuteSubfields(a1, a2, a3, a4, a5)
    -- Line: 1234
    -- upvalues: u164 (ref), executeFields (ref)
    -- types: a1: table
    return executeFields(a1, a2, a5, a4, (u164(a1, a2, a3)))
end

u164 = (memoize3_3(function(a1, a2, a3) -- Line: 1250; upvalues: Map (val), collectFields (ref); types: a1: table
    local v1 = Map.new()

    for i, v in ipairs(a3) do
        if v.selectionSet then
            v1 = collectFields(
                a1,
                a2,
                v.selectionSet,
                v1,
                {}
            )
        end
    end

    return v1
end))

function u143(a1, a2, a3, a4) -- Line: 1290; upvalues: isObjectLike (val), isPromise (val), Promise (val)
    local v1, v2

    if isObjectLike(a1) and typeof(a1.__typename) == "string" then
        return a1.__typename
    end

    local u54 = a3.schema:getPossibleTypes(a4)
    local v3 = {}
    local v4 = #u54
    local v5, v6, v7 = a1, a2, a3

    for i = 1, v4 do
        v2 = u54[i]

        if v2.isTypeOf then
            v1 = v2:isTypeOf(v5, v6, v7)

            if isPromise(v1) then
                v3[i] = v1
            elseif v1 then
                return v2.name
            end
        end
    end

    if #v3 > 0 then
        return (Promise.all(v3)):andThen(function(a1) -- Line: 1315; upvalues: u54 (val)
            local v1 = #a1

            for i = 1, v1 do
                if a1[i] then
                    return u54[i].name
                end
            end

            return nil
        end)
    end

    return nil
end

function u144(a1, a2, a3, a4) -- Line: 1334; upvalues: isObjectLike (val)
    if not isObjectLike(a1) and typeof(a1) ~= "function" then
        return nil
    end

    local v1 = a1[a4.fieldName]

    if typeof(v1) == "function" then
        return a1[a4.fieldName](a1, a2, a3, a4)
    end

    return v1
end

function getFieldDef(a1, a2, a3)
    -- Line: 1358
    -- upvalues: SchemaMetaFieldDef (val), TypeMetaFieldDef (val), TypeNameMetaFieldDef (val)
    -- types: a3: string
    if a3 == SchemaMetaFieldDef.name and a1:getQueryType() == a2 then
        return SchemaMetaFieldDef
    end

    if a3 == TypeMetaFieldDef.name and a1:getQueryType() == a2 then
        return TypeMetaFieldDef
    end

    if a3 == TypeNameMetaFieldDef.name then
        return TypeNameMetaFieldDef
    end

    return a2:getFields():get(a3)
end

return {
    execute = execute,
    executeSync = function(a1) -- Line: 278; upvalues: execute (ref), isPromise (val), Error (val); types: a1: table
        local v1 = execute(a1)

        if isPromise(v1) then
            error(Error.new("GraphQL execution failed to complete synchronously."))
        end

        return v1
    end,
    assertValidExecutionArguments = assertValidExecutionArguments,
    buildExecutionContext = buildExecutionContext,
    collectFields = collectFields,
    buildResolveInfo = buildResolveInfo,
    getFieldDef = getFieldDef,
    defaultFieldResolver = u144,
    defaultTypeResolver = u143,
}