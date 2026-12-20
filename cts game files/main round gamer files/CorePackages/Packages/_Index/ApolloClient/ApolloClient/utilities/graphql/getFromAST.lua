-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.utilities.graphql.getFromAST
-- Decompile time: 5.95 ms

local v1 = {}
local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean

require(Parent.GraphQL)

local invariant_2 = require(Parent_2.jsutils.invariant)
local invariant = invariant_2.invariant
local InvariantError = invariant_2.InvariantError
local valueToObjectRepresentation = (require(script.Parent.storeUtils)).valueToObjectRepresentation

local function checkDocument(a1) -- Line: 29; upvalues: invariant (val), Array (val), InvariantError (val)
    invariant(a1 and a1.kind == "Document", "Expecting a parsed GraphQL document. Perhaps you need to wrap the query string in a \"gql\" tag? http://docs.apollostack.com/apollo-client/core.html#gql")

    local v1 = Array.map(
        Array.filter(
            a1.definitions,
            function(a1) -- Line: 36
                return a1.kind ~= "FragmentDefinition"
            end
        ),
        function(a1) -- Line: 39; upvalues: InvariantError (upval)
            if a1.kind ~= "OperationDefinition" then
                error(InvariantError.new(("Schema type definitions not allowed in queries. Found: \"%s\""):format(a1.kind)))
            end

            return a1
        end
    )
    invariant(#v1 <= 1, ("Ambiguous GraphQL document: contains %s operations"):format((tostring(#v1))))

    return a1
end

v1.checkDocument = checkDocument

function v1.getOperationDefinition(a1) -- Line: 57; upvalues: checkDocument (val), Array (val)
    checkDocument(a1)
    return Array.filter(
        a1.definitions,
        function(a1) -- Line: 59
            return a1.kind == "OperationDefinition"
        end
    )[1]
end

function v1.getOperationName(a1) -- Line: 65; upvalues: Array (val), Boolean (val)
    local v1 = Array.map(
        Array.filter(
            a1.definitions,
            function(a1) -- Line: 67; upvalues: Boolean (upval)
                local toJSBoolean = Boolean.toJSBoolean

                if toJSBoolean(a1.kind == "OperationDefinition") then
                    return a1.name
                end

                return a1.kind == "OperationDefinition"
            end
        ),
        function(a1) -- Line: 74; upvalues: Boolean (upval)
            return Boolean.toJSBoolean(a1)
                and Boolean.toJSBoolean(a1.name) and a1.name.value
                or nil
        end
    )
    return Boolean.toJSBoolean(v1[1]) and v1[1] or nil
end

function v1.getFragmentDefinitions(a1) -- Line: 84; upvalues: Array (val)
    return (Array.filter(
        a1.definitions,
        function(a1) -- Line: 85
            return a1.kind == "FragmentDefinition"
        end
    ))
end

function v1.getQueryDefinition(a1)
    -- Line: 91
    -- upvalues: checkDocument (val), Array (val), invariant (val), Boolean (val)
    checkDocument(a1)

    local v1 = Array.filter(
        a1.definitions,
        function(a1) -- Line: 59
            return a1.kind == "OperationDefinition"
        end
    )[1]
    invariant(Boolean.toJSBoolean(v1) and v1.operation == "query", "Must contain a query definition.")

    return v1
end

function v1.getFragmentDefinition(a1) -- Line: 99; upvalues: invariant (val)
    invariant(a1.kind == "Document", "Expecting a parsed GraphQL document. Perhaps you need to wrap the query string in a \"gql\" tag? http://docs.apollostack.com/apollo-client/core.html#gql")
    invariant(#a1.definitions <= 1, "Fragment must have exactly one definition.")

    local v1 = a1.definitions[1]
    invariant(v1.kind == "FragmentDefinition", "Must be a fragment definition.")

    return v1
end

function v1.getMainDefinition(a1) -- Line: 120; upvalues: checkDocument (val), Boolean (val), InvariantError (val)
    local operation
    checkDocument(a1)

    local v1 = nil

    for i, v in ipairs(a1.definitions) do
        if v.kind == "OperationDefinition" then
            operation = v.operation

            if operation ~= "query" and operation ~= "mutation" and operation ~= "subscription" then
                if v.kind == "FragmentDefinition" and not Boolean.toJSBoolean(v1) then
                    v1 = v
                end

                continue
            end

            return v
        end

        if v.kind == "FragmentDefinition" and not Boolean.toJSBoolean(v1) then
            v1 = v
        end
    end

    if Boolean.toJSBoolean(v1) then
        return v1
    end

    error(InvariantError.new("Expected a parsed GraphQL query with a query, mutation, subscription, or a fragment."))
end

function v1.getDefaultValues(a1) -- Line: 148; upvalues: Array (val), Boolean (val), valueToObjectRepresentation (val)
    local u1 = {}
    local variableDefinitions = if a1 == nil then nil else a1.variableDefinitions

    if variableDefinitions ~= nil and #variableDefinitions > 0 then
        Array.forEach(
            variableDefinitions,
            function(a1) -- Line: 157; upvalues: Boolean (upval), valueToObjectRepresentation (upval), u1 (val)
                if Boolean.toJSBoolean(a1.defaultValue) then
                    valueToObjectRepresentation(u1, a1.variable.name, a1.defaultValue)
                end
            end
        )
    end

    return u1
end

return v1