-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.react.parser
-- Decompile time: 4.66 ms

local v1 = {}
local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean

require(Parent.GraphQL)

local invariant = require(Parent_2.jsutils.invariant).invariant
local Map = LuauPolyfill.Map
local u19 = {Query = 0, Mutation = 1, Subscription = 2}
v1.DocumentType = u19
local u22 = Map.new(nil)

function v1.operationName(a1) -- Line: 36; upvalues: u19 (val); types: a1: number
    local v1 = nil

    if a1 == u19.Query then
        return "Query"
    end

    if a1 == u19.Mutation then
        return "Mutation"
    end

    if a1 == u19.Subscription then
        v1 = "Subscription"
    end

    return v1
end

function v1.parser(a1) -- Line: 51; upvalues: u22 (val), invariant (val), Boolean (val), Array (val), u19 (val)
    local v1
    local v2 = u22:get(a1)

    if v2 ~= nil then
        return v2
    end

    local v3 = ("Argument of %s passed to parser was not a valid GraphQL "):format((tostring(a1)))
    invariant(Boolean.toJSBoolean(a1) and Boolean.toJSBoolean(a1.kind), v3 .. "DocumentNode. You may need to use 'graphql-tag' or another method to convert your operation into a document")

    local v4 = Array.filter(
        a1.definitions,
        function(a1) -- Line: 63
            return a1.kind == "FragmentDefinition"
        end
    )
    local v5 = Array.filter(
        a1.definitions,
        function(a1) -- Line: 67
            local v1 = false

            if a1.kind == "OperationDefinition" then
                v1 = a1.operation == "query"
            end

            return v1
        end
    )
    local v6 = Array.filter(
        a1.definitions,
        function(a1) -- Line: 72
            local v1 = false

            if a1.kind == "OperationDefinition" then
                v1 = a1.operation == "mutation"
            end

            return v1
        end
    )
    v3 = Array.filter(
        a1.definitions,
        function(a1) -- Line: 77
            local v1 = false

            if a1.kind == "OperationDefinition" then
                v1 = a1.operation == "subscription"
            end

            return v1
        end
    )
    local v7 = true

    if #v4 ~= 0 then
        v7 = true

        if #v5 == 0 then
            v7 = true

            if #v6 == 0 then
                v7 = #v3 ~= 0
            end
        end
    end

    invariant(v7, "Passing only a fragment to 'graphql' is not yet supported. You must include a query, subscription or mutation as well")
    invariant(#v5 + #v6 + #v3 <= 1, "react-apollo only supports a query, subscription, or a mutation per HOC. " .. (("%s had %s queries, %s "):format(tostring(a1), tostring(#v5), (tostring(#v3)))) .. (("subscriptions and %s mutations. "):format((tostring(#v6)))) .. "You can use 'compose' to join multiple operation types to a component")

    local Query = if #v5 == 0 then u19.Mutation else u19.Query

    if #v5 == 0 and #v6 == 0 then
        Query = u19.Subscription
    end

    invariant(#(if not (#v5 > 0) then if not (#v6 > 0) then v3 else v6 else v5) == 1, (("react-apollo only supports one definition per HOC. %s had "):format((tostring(a1)))) .. (("%s definitions. "):format((tostring(#v1)))) .. "You can use 'compose' to join multiple operation types to a component")

    v7 = v1[1]
    local v8 = v7.variableDefinitions and v7.variableDefinitions or {}
    local v9 = {
        name = if not v7.name then
            "data"
        else
            if v7.name.kind ~= "Name" then "data" else v7.name.value,
        type = Query,
        variables = v8,
    }

    u22:set(a1, v9)

    return v9
end

return v1