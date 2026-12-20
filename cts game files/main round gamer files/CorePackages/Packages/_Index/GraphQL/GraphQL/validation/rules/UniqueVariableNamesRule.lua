-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.UniqueVariableNamesRule
-- Decompile time: 1.40 ms

local Parent_3 = script.Parent.Parent.Parent
local GraphQLError = require(Parent_3.error.GraphQLError).GraphQLError

return {
    UniqueVariableNamesRule = function(a1) -- Line: 19; upvalues: GraphQLError (val)
        local u1 = {}
        return {
            OperationDefinition = function() -- Line: 22; upvalues: u1 (ref)
                u1 = {}
            end,
            VariableDefinition = function(a1_2, a2) -- Line: 25; upvalues: u1 (ref), a1 (val), GraphQLError (upval)
                local value = a2.variable.name.value

                if u1[value] then
                    a1:reportError(
                        (GraphQLError.new(
                            ("There can be only one variable named \"$%s\"."):format(value),
                            {u1[value], a2.variable.name}
                        ))
                    )
                    return
                end

                u1[value] = a2.variable.name
            end,
        }
    end,
}