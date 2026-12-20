-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.NoUndefinedVariablesRule
-- Decompile time: 1.99 ms

local Parent_3 = script.Parent.Parent.Parent
local GraphQLError = require(Parent_3.error.GraphQLError).GraphQLError

return {
    NoUndefinedVariablesRule = function(a1) -- Line: 20; upvalues: GraphQLError (val)
        local u1 = {}
        return {
            OperationDefinition = {
                enter = function() -- Line: 25; upvalues: u1 (ref)
                    u1 = {}
                end,
                leave = function(a1_2, a2) -- Line: 28; upvalues: a1 (val), u1 (ref), GraphQLError (upval)
                    local node, value
                    local v1 = a2

                    for i, v in ipairs((a1:getRecursiveVariableUsages(a2))) do
                        node = v.node
                        value = node.name.value

                        if u1[value] ~= true then
                            a1:reportError(
                                (GraphQLError.new(
                                    v1.name and ("Variable \"$%s\" is not defined by operation \"%s\"."):format(value, v1.name.value) or ("Variable \"$%s\" is not defined."):format(value),
                                    {node, v1}
                                ))
                            )
                        end
                    end
                end,
            },
            VariableDefinition = function(a1, a2) -- Line: 50; upvalues: u1 (ref)
                u1[a2.variable.name.value] = true
            end,
        }
    end,
}