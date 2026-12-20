-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.UniqueArgumentNamesRule
-- Decompile time: 1.42 ms

local Parent_3 = script.Parent.Parent.Parent
local GraphQLError = require(Parent_3.error.GraphQLError).GraphQLError

return {
    UniqueArgumentNamesRule = function(a1) -- Line: 20; upvalues: GraphQLError (val)
        local u1 = {}
        return {
            Field = function() -- Line: 24; upvalues: u1 (ref)
                u1 = {}
            end,
            Directive = function() -- Line: 27; upvalues: u1 (ref)
                u1 = {}
            end,
            Argument = function(a1_2, a2) -- Line: 30; upvalues: u1 (ref), a1 (val), GraphQLError (upval)
                local value = a2.name.value

                if not u1[value] then
                    u1[value] = a2.name
                else
                    a1:reportError(
                        (GraphQLError.new(
                            ("There can be only one argument named \"%s\"."):format(value),
                            {u1[value], a2.name}
                        ))
                    )
                end

                return false
            end,
        }
    end,
}