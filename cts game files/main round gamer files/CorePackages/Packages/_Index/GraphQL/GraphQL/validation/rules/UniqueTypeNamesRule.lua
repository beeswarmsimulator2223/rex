-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.UniqueTypeNamesRule
-- Decompile time: 1.81 ms

local Parent_3 = script.Parent.Parent.Parent
local GraphQLError = require(Parent_3.error.GraphQLError).GraphQLError

return {
    UniqueTypeNamesRule = function(a1) -- Line: 19; upvalues: GraphQLError (val)
        local u1 = {}
        local u4 = a1:getSchema()

        local function checkTypeName(a1_2, a2)
            -- Line: 25
            -- upvalues: u4 (val), a1 (val), GraphQLError (upval), u1 (val)
            local value = a2.name.value

            if u4 and u4:getType(value) then
                a1:reportError((GraphQLError.new(("Type \"%s\" already exists in the schema. It cannot also be defined in this type definition."):format(value), a2.name)))
                return
            end

            if not u1[value] then
                u1[value] = a2.name
            else
                a1:reportError(
                    (GraphQLError.new(
                        ("There can be only one type named \"%s\"."):format(value),
                        {u1[value], a2.name}
                    ))
                )
            end

            return false
        end

        return {
            ScalarTypeDefinition = checkTypeName,
            ObjectTypeDefinition = checkTypeName,
            InterfaceTypeDefinition = checkTypeName,
            UnionTypeDefinition = checkTypeName,
            EnumTypeDefinition = checkTypeName,
            InputObjectTypeDefinition = checkTypeName,
        }
    end,
}