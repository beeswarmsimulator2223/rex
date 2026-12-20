-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.graphql
-- Decompile time: 3.44 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local Error = (require(Parent.LuauPolyfill)).Error
local Promise = require(Parent.Promise)

require(Parent_2.jsutils.PromiseOrValue)

local isPromise = require(Parent_2.jsutils.isPromise).isPromise
require(Parent_2.language.source)

local parse = require(Parent_2.language.parser).parse
require(Parent_2.type.definition)
require(Parent_2.type.schema)

local validate = require(Parent_2.validation.validate).validate
local validateSchema = require(Parent_2.type.validate).validateSchema
local execute = (require(Parent_2.execution.execute)).execute
local v1 = {}
local graphqlImpl = nil

function v1.graphql(a1) -- Line: 93; upvalues: Promise (val), graphqlImpl (ref); types: a1: table
    return Promise.new(function(a1_2) -- Line: 95; upvalues: graphqlImpl (upval), a1 (val)
        return a1_2(graphqlImpl(a1))
    end)
end

function v1.graphqlSync(a1)
    -- Line: 106
    -- upvalues: graphqlImpl (ref), isPromise (val), Error (val)
    -- types: a1: table
    local v1 = graphqlImpl(a1)

    if isPromise(v1) then
        error(Error.new("GraphQL execution failed to complete synchronously."))
    end

    return v1
end

function graphqlImpl(a1)
    -- Line: 119
    -- upvalues: validateSchema (val), parse (val), validate (val), execute (val)
    -- types: a1: table
    local schema = a1.schema
    local source = a1.source
    local rootValue = a1.rootValue
    local contextValue = a1.contextValue
    local variableValues = a1.variableValues
    local operationName = a1.operationName
    local fieldResolver = a1.fieldResolver
    local typeResolver = a1.typeResolver
    local v1 = validateSchema(schema)

    if #v1 > 0 then
        return {errors = v1}
    end

    local u15 = nil
    local success, err = pcall(function() -- Line: 138; upvalues: u15 (ref), parse (upval), source (val)
        u15 = parse(source)
    end)

    if not success then
        return {errors = {err}}
    end

    local v2 = validate(schema, u15)

    if #v2 > 0 then
        return {errors = v2}
    end

    return (execute({
        schema = schema,
        document = u15,
        rootValue = rootValue,
        contextValue = contextValue,
        variableValues = variableValues,
        operationName = operationName,
        fieldResolver = fieldResolver,
        typeResolver = typeResolver,
    }))
end

return v1