-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.UniqueEnumValueNamesRule
-- Decompile time: 2.83 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Map = (require(Parent.LuauPolyfill)).Map
local GraphQLError = require(Parent_2.error.GraphQLError).GraphQLError
local isEnumType = (require(Parent_2.type.definition)).isEnumType

return {
    UniqueEnumValueNamesRule = function(a1) -- Line: 25; upvalues: Map (val), isEnumType (val), GraphQLError (val)
        local u9
        local v1 = a1:getSchema()

        if not v1 then
            u9 = Map.new()
        else
            u9 = v1:getTypeMap()

            if not u9 then
                u9 = Map.new()
            end
        end

        local u10 = {}

        local function checkValueUniqueness(a1_2, a2)
            -- Line: 33
            -- upvalues: u10 (val), u9 (val), isEnumType (upval), a1 (val), GraphQLError (upval)
            local v1, value_2
            local value = a2.name.value

            if not u10[value] then
                u10[value] = {}
            end

            local values = a2.values or {}
            local v2 = u10[value]

            for i, v in ipairs(values) do
                value_2 = v.name.value
                v1 = u9:get(value)

                if not isEnumType(v1) then
                    if not v2[value_2] then
                        v2[value_2] = v.name
                    else
                        a1:reportError(
                            (GraphQLError.new(
                                ("Enum value \"%s.%s\" can only be defined once."):format(value, value_2),
                                {v2[value_2], v.name}
                            ))
                        )
                    end
                elseif v1:getValue(value_2) then
                    a1:reportError((GraphQLError.new(("Enum value \"%s.%s\" already exists in the schema. It cannot also be defined in this type extension."):format(value, value_2), v.name)))
                elseif not v2[value_2] then
                    v2[value_2] = v.name
                else
                    a1:reportError(
                        (GraphQLError.new(
                            ("Enum value \"%s.%s\" can only be defined once."):format(value, value_2),
                            {v2[value_2], v.name}
                        ))
                    )
                end
            end

            return false
        end

        return {EnumTypeDefinition = checkValueUniqueness, EnumTypeExtension = checkValueUniqueness}
    end,
}