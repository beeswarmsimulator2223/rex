-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.VariablesInAllowedPositionRule
-- Decompile time: 4.58 ms

local Parent = script.Parent.Parent.Parent
local inspect = require(Parent.jsutils.inspect).inspect
local GraphQLError = require(Parent.error.GraphQLError).GraphQLError
local Kind = require(Parent.language.kinds).Kind
local isNonNullType = (require(Parent.type.definition)).isNonNullType
local utilities = Parent.utilities
local typeFromAST = require(utilities.typeFromAST).typeFromAST
local isTypeSubTypeOf = (require(utilities.typeComparators)).isTypeSubTypeOf
local v1 = {}
local allowedVariableUsage = nil

function v1.VariablesInAllowedPositionRule(a1)
    -- Line: 27
    -- upvalues: typeFromAST (val), allowedVariableUsage (ref), inspect (val), GraphQLError (val)
    local u1 = {}
    return {
        OperationDefinition = {
            enter = function() -- Line: 32; upvalues: u1 (ref)
                u1 = {}
            end,
            leave = function(a1_2, a2)
                -- Line: 35
                -- upvalues: a1 (val), u1 (ref), typeFromAST (upval), allowedVariableUsage (upval), inspect (upval)
                -- upvalues: GraphQLError (upval)
                local defaultValue, node, type, v1, v2, v3, v4, v5, value

                for i, v in ipairs((a1:getRecursiveVariableUsages(a2))) do
                    node = v.node
                    type = v.type
                    defaultValue = v.defaultValue
                    value = node.name.value
                    v1 = u1[value]

                    if v1 and type then
                        v2 = a1:getSchema()
                        v3 = typeFromAST(v2, v1.type)

                        if v3
                            and not allowedVariableUsage(v2, v3, v1.defaultValue, type, defaultValue) then
                            v4 = inspect(v3)
                            v5 = inspect(type)

                            a1:reportError(
                                (GraphQLError.new(
                                    ("Variable \"$%s\" of type \"%s\" used in position expecting type \"%s\"."):format(value, v4, v5),
                                    {v1, node}
                                ))
                            )
                        end
                    end
                end
            end,
        },
        VariableDefinition = function(a1, a2) -- Line: 79; upvalues: u1 (ref)
            u1[a2.variable.name.value] = a2
        end,
    }
end

function allowedVariableUsage(a1, a2, a3, a4, a5)
    -- Line: 90
    -- upvalues: isNonNullType (val), Kind (val), isTypeSubTypeOf (val)
    if isNonNullType(a4) and not isNonNullType(a2) then
        local v1 = false

        if a3 ~= nil then
            v1 = a3.kind ~= Kind.NULL
        end

        local v2 = a5 ~= nil

        if not v1 and not v2 then
            return false
        end

        return isTypeSubTypeOf(a1, a2, a4.ofType)
    end

    return isTypeSubTypeOf(a1, a2, a4)
end

return v1