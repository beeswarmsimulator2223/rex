-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.custom.NoSchemaIntrospectionCustomRule
-- Decompile time: 1.18 ms

local Parent = script.Parent.Parent.Parent.Parent
local GraphQLError = require(Parent.error.GraphQLError).GraphQLError
local getNamedType = (require(Parent.type.definition)).getNamedType
local isIntrospectionType = (require(Parent.type.introspection)).isIntrospectionType

return {
    NoSchemaIntrospectionCustomRule = function(a1) -- Line: 27; upvalues: getNamedType (val), isIntrospectionType (val), GraphQLError (val)
        return {
            Field = function(a1_2, a2)
                -- Line: 29
                -- upvalues: getNamedType (upval), a1 (val), isIntrospectionType (upval), GraphQLError (upval)
                local v1 = getNamedType(a1:getType())

                if v1 and isIntrospectionType(v1) then
                    a1:reportError((GraphQLError.new(("GraphQL introspection has been disabled, but the requested query contained the field \"%s\"."):format(a2.name.value), a2)))
                end
            end,
        }
    end,
}