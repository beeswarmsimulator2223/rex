-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.FragmentsOnCompositeTypesRule
-- Decompile time: 2.54 ms

local Parent = script.Parent.Parent.Parent
local GraphQLError = require(Parent.error.GraphQLError).GraphQLError
local language = Parent.language
local print = require(language.printer).print
local isCompositeType = require(Parent.type.definition).isCompositeType
local typeFromAST = require(Parent.utilities.typeFromAST).typeFromAST

return {
    FragmentsOnCompositeTypesRule = function(a1) -- Line: 24; upvalues: typeFromAST (val), isCompositeType (val), print (val), GraphQLError (val)
        return {
            InlineFragment = function(a1_2, a2)
                -- Line: 26
                -- upvalues: typeFromAST (upval), a1 (val), isCompositeType (upval), print (upval), GraphQLError (upval)
                local typeCondition = a2.typeCondition

                if typeCondition then
                    local v1 = typeFromAST(a1:getSchema(), typeCondition)

                    if v1 and not isCompositeType(v1) then
                        local v2 = print(typeCondition)
                        a1:reportError((GraphQLError.new(("Fragment cannot condition on non composite type \"%s\"."):format(v2), typeCondition)))
                    end
                end
            end,
            FragmentDefinition = function(a1_2, a2)
                -- Line: 43
                -- upvalues: typeFromAST (upval), a1 (val), isCompositeType (upval), print (upval), GraphQLError (upval)
                local v1 = typeFromAST(a1:getSchema(), a2.typeCondition)

                if v1 and not isCompositeType(v1) then
                    local v2 = print(a2.typeCondition)
                    a1:reportError((GraphQLError.new(("Fragment \"%s\" cannot condition on non composite type \"%s\"."):format(a2.name.value, v2), a2.typeCondition)))
                end
            end,
        }
    end,
}