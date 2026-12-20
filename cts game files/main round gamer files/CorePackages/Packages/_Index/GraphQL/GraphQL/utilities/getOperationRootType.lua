-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.utilities.getOperationRootType
-- Decompile time: 1.46 ms

local GraphQLError = require(script.Parent.Parent.error.GraphQLError).GraphQLError
require(script.Parent.Parent.language.ast)
require(script.Parent.Parent.type.definition)
require(script.Parent.Parent.type.schema)

return {
    getOperationRootType = function(a1, a2) -- Line: 22; upvalues: GraphQLError (val)
        local v1

        if a2.operation == "query" then
            v1 = a1:getQueryType()

            if not v1 then
                error(GraphQLError.new("Schema does not define the required query root type.", a2))
            end

            return v1
        end

        if a2.operation == "mutation" then
            v1 = a1:getMutationType()

            if not v1 then
                error(GraphQLError.new("Schema is not configured for mutations.", a2))
            end

            return v1
        end

        if a2.operation ~= "subscription" then
            error(GraphQLError.new("Can only have query, mutation and subscription operations.", a2))
            return
        end

        v1 = a1:getSubscriptionType()

        if not v1 then
            error(GraphQLError.new("Schema is not configured for subscriptions.", a2))
        end

        return v1
    end,
}