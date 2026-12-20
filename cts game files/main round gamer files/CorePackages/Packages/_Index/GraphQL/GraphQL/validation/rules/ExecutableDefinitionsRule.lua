-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.ExecutableDefinitionsRule
-- Decompile time: 1.74 ms

local Parent = script.Parent.Parent.Parent
local GraphQLError = require(Parent.error.GraphQLError).GraphQLError
local language = Parent.language
local Kind = require(language.kinds).Kind
local isExecutableDefinitionNode = require(language.predicates).isExecutableDefinitionNode

return {
    ExecutableDefinitionsRule = function(a1) -- Line: 23; upvalues: isExecutableDefinitionNode (val), Kind (val), GraphQLError (val)
        return {
            Document = function(a1_2, a2)
                -- Line: 25
                -- upvalues: isExecutableDefinitionNode (upval), Kind (upval), a1 (val), GraphQLError (upval)
                local v1

                for i, v in ipairs(a2.definitions) do
                    if not isExecutableDefinitionNode(v) then
                        v1 = if v.kind == Kind.SCHEMA_DEFINITION then
                            "schema"
                        else
                            if v.kind ~= Kind.SCHEMA_EXTENSION then
                                "\"" .. v.name.value .. "\""
                            else
                                "schema"
                        a1:reportError((GraphQLError.new(("The %s definition is not executable."):format(v1), v)))
                    end
                end

                return false
            end,
        }
    end,
}