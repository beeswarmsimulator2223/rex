-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.UniqueOperationTypesRule
-- Decompile time: 2.08 ms

local Parent_3 = script.Parent.Parent.Parent
local GraphQLError = require(Parent_3.error.GraphQLError).GraphQLError

return {
    UniqueOperationTypesRule = function(a1) -- Line: 19; upvalues: GraphQLError (val)
        local u15
        local v1 = a1:getSchema()
        local u4 = {}

        if not v1 then
            u15 = {}
        else
            u15 = {}
            u15.query = v1:getQueryType()
            u15.mutation = v1:getMutationType()
            u15.subscription = v1:getSubscriptionType()

            if not u15 then
                u15 = {}
            end
        end

        local function checkOperationTypes(a1_2, a2)
            -- Line: 32
            -- upvalues: u4 (val), u15 (val), a1 (val), GraphQLError (upval)
            local operation, v1
            local operationTypes = a2.operationTypes or {}

            for i, v in ipairs(operationTypes) do
                operation = v.operation
                v1 = u4[operation]

                if u15[operation] then
                    a1:reportError((GraphQLError.new(("Type for %s already defined in the schema. It cannot be redefined."):format(operation), v)))
                elseif not v1 then
                    u4[operation] = v
                else
                    a1:reportError(
                        (GraphQLError.new(
                            ("There can be only one %s type in schema."):format(operation),
                            {v1, v}
                        ))
                    )
                end
            end

            return false
        end

        return {SchemaDefinition = checkOperationTypes, SchemaExtension = checkOperationTypes}
    end,
}