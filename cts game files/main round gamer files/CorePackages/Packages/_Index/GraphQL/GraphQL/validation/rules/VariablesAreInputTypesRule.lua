-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.VariablesAreInputTypesRule
-- Decompile time: 1.80 ms

local Parent = script.Parent.Parent.Parent
local GraphQLError = require(Parent.error.GraphQLError).GraphQLError
local print = require(Parent.language.printer).print
local isInputType = (require(Parent.type.definition)).isInputType
local typeFromAST = require(Parent.utilities.typeFromAST).typeFromAST

return {
    VariablesAreInputTypesRule = function(a1) -- Line: 24; upvalues: typeFromAST (val), isInputType (val), print (val), GraphQLError (val)
        return {
            VariableDefinition = function(a1_2, a2)
                -- Line: 26
                -- upvalues: typeFromAST (upval), a1 (val), isInputType (upval), print (upval), GraphQLError (upval)
                local v1 = typeFromAST(a1:getSchema(), a2.type)

                if v1 and not isInputType(v1) then
                    local value = a2.variable.name.value
                    local v2 = print(a2.type)

                    a1:reportError((GraphQLError.new(("Variable \"$%s\" cannot be non-input type \"%s\"."):format(value, v2), a2.type)))
                end
            end,
        }
    end,
}