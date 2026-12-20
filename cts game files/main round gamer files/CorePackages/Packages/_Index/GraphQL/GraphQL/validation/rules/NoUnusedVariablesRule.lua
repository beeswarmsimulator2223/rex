-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.NoUnusedVariablesRule
-- Decompile time: 2.26 ms

local Parent_3 = script.Parent.Parent.Parent
local GraphQLError = require(Parent_3.error.GraphQLError).GraphQLError

return {
    NoUnusedVariablesRule = function(a1) -- Line: 20; upvalues: GraphQLError (val)
        local u1 = {}
        return {
            OperationDefinition = {
                enter = function() -- Line: 25; upvalues: u1 (ref)
                    u1 = {}
                end,
                leave = function(a1_2, a2) -- Line: 28; upvalues: a1 (val), u1 (ref), GraphQLError (upval)
                    local value
                    local v1 = {}

                    for i, v in ipairs((a1:getRecursiveVariableUsages(a2))) do
                        v1[v.node.name.value] = true
                    end

                    local v2 = a2

                    for i2, i3 in ipairs(u1) do
                        value = i3.variable.name.value

                        if v1[value] ~= true then
                            a1:reportError((GraphQLError.new(v2.name and ("Variable \"$%s\" is never used in operation \"%s\"."):format(value, v2.name.value) or ("Variable \"$%s\" is never used."):format(value), i3)))
                        end
                    end
                end,
            },
            VariableDefinition = function(a1, a2) -- Line: 55; upvalues: u1 (ref)
                table.insert(u1, a2)
            end,
        }
    end,
}