-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.UniqueDirectiveNamesRule
-- Decompile time: 1.96 ms

local Parent_3 = script.Parent.Parent.Parent
local GraphQLError = require(Parent_3.error.GraphQLError).GraphQLError

return {
    UniqueDirectiveNamesRule = function(a1) -- Line: 19; upvalues: GraphQLError (val)
        local u1 = {}
        local u4 = a1:getSchema()

        return {
            DirectiveDefinition = function(a1_2, a2) -- Line: 24; upvalues: u4 (val), a1 (val), GraphQLError (upval), u1 (val)
                local value = a2.name.value

                if u4 and u4:getDirective(value) then
                    a1:reportError((GraphQLError.new(("Directive \"@%s\" already exists in the schema. It cannot be redefined."):format(value), a2.name)))
                    return
                end

                if not u1[value] then
                    u1[value] = a2.name
                else
                    a1:reportError(
                        (GraphQLError.new(
                            ("There can be only one directive named \"@%s\"."):format(value),
                            {u1[value], a2.name}
                        ))
                    )
                end

                return false
            end,
        }
    end,
}