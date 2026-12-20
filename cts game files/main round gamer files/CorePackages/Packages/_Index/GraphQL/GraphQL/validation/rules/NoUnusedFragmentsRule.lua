-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.NoUnusedFragmentsRule
-- Decompile time: 1.94 ms

local Parent_3 = script.Parent.Parent.Parent
local GraphQLError = require(Parent_3.error.GraphQLError).GraphQLError

return {
    NoUnusedFragmentsRule = function(a1) -- Line: 20; upvalues: GraphQLError (val)
        local u1 = {}
        local u2 = {}

        return {
            OperationDefinition = function(a1, a2) -- Line: 25; upvalues: u1 (val)
                table.insert(u1, a2)
                return false
            end,
            FragmentDefinition = function(a1, a2) -- Line: 29; upvalues: u2 (val)
                table.insert(u2, a2)
                return false
            end,
            Document = {
                leave = function() -- Line: 34; upvalues: u1 (val), a1 (val), u2 (val), GraphQLError (upval)
                    local value
                    local v1 = {}

                    for i, v in ipairs(u1) do
                        for i2, i3 in ipairs(a1:getRecursivelyReferencedFragments(v)) do
                            v1[i3.name.value] = true
                        end
                    end

                    for i4, j in ipairs(u2) do
                        value = j.name.value

                        if v1[value] ~= true then
                            a1:reportError((GraphQLError.new(("Fragment \"%s\" is never used."):format(value), j)))
                        end
                    end
                end,
            },
        }
    end,
}