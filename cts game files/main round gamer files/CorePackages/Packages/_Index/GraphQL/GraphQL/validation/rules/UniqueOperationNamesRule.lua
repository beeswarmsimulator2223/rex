-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.UniqueOperationNamesRule
-- Decompile time: 1.42 ms

local Parent_3 = script.Parent.Parent.Parent
local GraphQLError = require(Parent_3.error.GraphQLError).GraphQLError

return {
    UniqueOperationNamesRule = function(a1) -- Line: 19; upvalues: GraphQLError (val)
        local u1 = {}
        return {
            OperationDefinition = function(a1_2, a2) -- Line: 22; upvalues: u1 (val), a1 (val), GraphQLError (upval)
                local name = a2.name

                if name then
                    if not u1[name.value] then
                        u1[name.value] = name
                    else
                        a1:reportError(
                            (GraphQLError.new(
                                ("There can be only one operation named \"%s\"."):format(name.value),
                                {u1[name.value], name}
                            ))
                        )
                    end
                end

                return false
            end,
            FragmentDefinition = function() -- Line: 40
                return false
            end,
        }
    end,
}