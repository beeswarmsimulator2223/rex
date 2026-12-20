-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.UniqueDirectivesPerLocationRule
-- Decompile time: 3.66 ms

local Parent = script.Parent.Parent.Parent
local GraphQLError = require(Parent.error.GraphQLError).GraphQLError
local language = Parent.language
local Kind = require(language.kinds).Kind
local predicates = require(language.predicates)
local isTypeDefinitionNode = predicates.isTypeDefinitionNode
local isTypeExtensionNode = predicates.isTypeExtensionNode
local specifiedDirectives = require(Parent.type.directives).specifiedDirectives

return {
    UniqueDirectivesPerLocationRule = function(a1)
        -- Line: 27
        -- upvalues: specifiedDirectives (val), Kind (val), isTypeDefinitionNode (val), isTypeExtensionNode (val)
        -- upvalues: GraphQLError (val)
        local u1 = {}
        local v1 = a1:getSchema()

        for i, v in ipairs(if not v1 then specifiedDirectives else v1:getDirectives()) do
            u1[v.name] = not v.isRepeatable
        end

        for i2, i3 in ipairs((a1:getDocument()).definitions) do
            if i3.kind == Kind.DIRECTIVE_DEFINITION then
                u1[i3.name.value] = not i3.repeatable
            end
        end

        local u39 = {}
        local u40 = {}

        return {
            enter = function(a1_2, a2)
                -- Line: 50
                -- upvalues: Kind (upval), u39 (val), isTypeDefinitionNode (upval), isTypeExtensionNode (upval)
                -- upvalues: u40 (val), u1 (val), a1 (val), GraphQLError (upval)
                local v1, value_2

                if a2.directives == nil then
                    return
                end

                if a2.kind == Kind.SCHEMA_DEFINITION or a2.kind == Kind.SCHEMA_EXTENSION then
                    v1 = u39
                else
                    local value

                    if isTypeDefinitionNode(a2) then
                        value = a2.name.value
                        v1 = u40[value]

                        if v1 == nil then
                            u40[value] = {}
                        end
                    elseif not isTypeExtensionNode(a2) then
                        v1 = {}
                    else
                        value = a2.name.value
                        v1 = u40[value]

                        if v1 == nil then
                            u40[value] = {}
                        end
                    end
                end

                for i, v in ipairs(a2.directives) do
                    value_2 = v.name.value

                    if u1[value_2] then
                        if not v1[value_2] then
                            v1[value_2] = v
                        else
                            a1:reportError(
                                (GraphQLError.new(
                                    ("The directive \"@%s\" can only be used once at this location."):format(value_2),
                                    {v1[value_2], v}
                                ))
                            )
                        end
                    end
                end
            end,
        }
    end,
}