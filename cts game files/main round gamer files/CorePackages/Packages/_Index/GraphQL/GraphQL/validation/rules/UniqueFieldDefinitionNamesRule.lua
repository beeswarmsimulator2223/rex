-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.UniqueFieldDefinitionNamesRule
-- Decompile time: 3.47 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Map = (require(Parent.LuauPolyfill)).Map
local isNotNillish = require(Parent_2.luaUtils.isNillish).isNotNillish
local GraphQLError = require(Parent_2.error.GraphQLError).GraphQLError
local definition = require(Parent_2.type.definition)
local isObjectType = definition.isObjectType
local isInterfaceType = definition.isInterfaceType
local isInputObjectType = definition.isInputObjectType
local v1 = {}
local hasField = nil

function v1.UniqueFieldDefinitionNamesRule(a1) -- Line: 32; upvalues: Map (val), hasField (ref), GraphQLError (val)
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

    local function checkFieldUniqueness(a1_2, a2)
        -- Line: 40
        -- upvalues: u10 (val), hasField (upval), u9 (val), a1 (val), GraphQLError (upval)
        local value_2
        local value = a2.name.value

        if not u10[value] then
            u10[value] = {}
        end

        local fields = a2.fields or {}
        local v1 = u10[value]

        for i, v in ipairs(fields) do
            value_2 = v.name.value

            if hasField(u9:get(value), value_2) then
                a1:reportError((GraphQLError.new(("Field \"%s.%s\" already exists in the schema. It cannot also be defined in this type extension."):format(value, value_2), v.name)))
            elseif not v1[value_2] then
                v1[value_2] = v.name
            else
                a1:reportError(
                    (GraphQLError.new(
                        ("Field \"%s.%s\" can only be defined once."):format(value, value_2),
                        {v1[value_2], v.name}
                    ))
                )
            end
        end

        return false
    end

    return {
        InputObjectTypeDefinition = checkFieldUniqueness,
        InputObjectTypeExtension = checkFieldUniqueness,
        InterfaceTypeDefinition = checkFieldUniqueness,
        InterfaceTypeExtension = checkFieldUniqueness,
        ObjectTypeDefinition = checkFieldUniqueness,
        ObjectTypeExtension = checkFieldUniqueness,
    }
end

function hasField(a1, a2)
    -- Line: 88
    -- upvalues: isObjectType (val), isInterfaceType (val), isInputObjectType (val), isNotNillish (val)
    -- types: a2: string
    if not isObjectType(a1) and not isInterfaceType(a1) and not isInputObjectType(a1) then
        return false
    end

    return isNotNillish(a1:getFields():get(a2))
end

return v1