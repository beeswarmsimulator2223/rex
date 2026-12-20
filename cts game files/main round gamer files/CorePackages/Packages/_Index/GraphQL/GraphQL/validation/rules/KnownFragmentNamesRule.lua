-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.KnownFragmentNamesRule
-- Decompile time: 1.23 ms

local Parent_3 = script.Parent.Parent.Parent
local GraphQLError = require(Parent_3.error.GraphQLError).GraphQLError

return {
    KnownFragmentNamesRule = function(a1) -- Line: 19; upvalues: GraphQLError (val)
        return {
            FragmentSpread = function(a1_2, a2) -- Line: 21; upvalues: a1 (val), GraphQLError (upval)
                local value = a2.name.value

                if not a1:getFragment(value) then
                    a1:reportError((GraphQLError.new(("Unknown fragment \"%s\"."):format(value), a2.name)))
                end
            end,
        }
    end,
}