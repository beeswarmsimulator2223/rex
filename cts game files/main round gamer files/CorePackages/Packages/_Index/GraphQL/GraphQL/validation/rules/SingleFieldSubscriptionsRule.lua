-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.SingleFieldSubscriptionsRule
-- Decompile time: 2.08 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Array = (require(Parent.LuauPolyfill)).Array
local GraphQLError = require(Parent_2.error.GraphQLError).GraphQLError

return {
    SingleFieldSubscriptionsRule = function(a1) -- Line: 23; upvalues: GraphQLError (val), Array (val)
        return {
            OperationDefinition = function(a1_2, a2) -- Line: 25; upvalues: a1 (val), GraphQLError (upval), Array (upval)
                if a2.operation == "subscription" and #a2.selectionSet.selections ~= 1 then
                    a1:reportError((GraphQLError.new(a2.name and ("Subscription \"%s\" must select only one top level field."):format(a2.name.value) or "Anonymous Subscription must select only one top level field.", (Array.slice(a2.selectionSet.selections, 2)))))
                end
            end,
        }
    end,
}