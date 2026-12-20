-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.UniqueInputFieldNamesRule
-- Decompile time: 1.30 ms

local Parent = script.Parent.Parent.Parent
local GraphQLError = require(Parent.error.GraphQLError).GraphQLError

require(Parent.language.visitor)
require(script.Parent.Parent.ValidationContext)

local language = Parent.language
require(language.ast)

return {
    UniqueInputFieldNamesRule = function(a1) -- Line: 30; upvalues: GraphQLError (val)
        local u1 = {}
        local u2 = {}

        return {
            ObjectValue = {
                enter = function() -- Line: 36; upvalues: u1 (val), u2 (ref)
                    table.insert(u1, u2)

                    u2 = {}
                end,
                leave = function() -- Line: 40; upvalues: u2 (ref), u1 (val)
                    u2 = table.remove(u1)
                end,
            },
            ObjectField = function(a1_2, a2) -- Line: 45; upvalues: u2 (ref), a1 (val), GraphQLError (upval)
                local value = a2.name.value

                if u2[value] then
                    a1:reportError(
                        (GraphQLError.new(
                            ("There can be only one input field named \"%s\"."):format(value),
                            {u2[value], a2.name}
                        ))
                    )
                    return
                end

                u2[value] = a2.name
            end,
        }
    end,
}