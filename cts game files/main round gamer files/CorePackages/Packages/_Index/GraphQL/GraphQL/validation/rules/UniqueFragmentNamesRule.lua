-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.UniqueFragmentNamesRule
-- Decompile time: 1.67 ms

local Parent_3 = script.Parent.Parent.Parent
local GraphQLError = require(Parent_3.error.GraphQLError).GraphQLError

return {
    UniqueFragmentNamesRule = function(a1) -- Line: 19; upvalues: GraphQLError (val)
        local u1 = {}
        return {
            OperationDefinition = function() -- Line: 23
                return false
            end,
            FragmentDefinition = function(a1_2, a2) -- Line: 26; upvalues: u1 (val), a1 (val), GraphQLError (upval)
                local value = a2.name.value

                if not u1[value] then
                    u1[value] = a2.name
                else
                    a1:reportError(
                        (GraphQLError.new(
                            ("There can be only one fragment named \"%s\"."):format(value),
                            {u1[value], a2.name}
                        ))
                    )
                end

                return false
            end,
        }
    end,
}