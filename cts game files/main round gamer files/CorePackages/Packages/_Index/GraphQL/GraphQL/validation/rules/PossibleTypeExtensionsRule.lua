-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.PossibleTypeExtensionsRule
-- Decompile time: 7.76 ms

local Parent_2 = script.Parent.Parent.Parent
local jsutils = Parent_2.jsutils
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local inspect = require(jsutils.inspect).inspect
local invariant = require(jsutils.invariant).invariant
local didYouMean = require(jsutils.didYouMean).didYouMean
local suggestionList = require(jsutils.suggestionList).suggestionList
local GraphQLError = require(Parent_2.error.GraphQLError).GraphQLError
local language = Parent_2.language
local Kind = require(language.kinds).Kind
local isTypeDefinitionNode = (require(language.predicates)).isTypeDefinitionNode
local definition = require(Parent_2.type.definition)
local isScalarType = definition.isScalarType
local isObjectType = definition.isObjectType
local isInterfaceType = definition.isInterfaceType
local isUnionType = definition.isUnionType
local isEnumType = definition.isEnumType
local isInputObjectType = definition.isInputObjectType
local v1 = {}
local u52 = nil
local typeToExtKind = nil
local extensionKindToTypeName = nil

function v1.PossibleTypeExtensionsRule(a1)
    -- Line: 45
    -- upvalues: isTypeDefinitionNode (val), u52 (ref), typeToExtKind (ref), extensionKindToTypeName (ref)
    -- upvalues: GraphQLError (val), Object (val), Array (val), suggestionList (val), didYouMean (val)
    local u3 = a1:getSchema()
    local u4 = {}

    for i, v in ipairs(a1:getDocument().definitions) do
        if isTypeDefinitionNode(v) then
            u4[v.name.value] = v
        end
    end

    local function checkExtension(a1_2)
        -- Line: 55
        -- upvalues: u4 (val), u3 (val), u52 (upval), typeToExtKind (upval), extensionKindToTypeName (upval), a1 (val)
        -- upvalues: GraphQLError (upval), Object (upval), Array (upval), suggestionList (upval), didYouMean (upval)
        local v1
        local value = a1_2.name.value
        local v2 = u4[value]
        local v3 = nil

        if u3 then
            v3 = u3:getType(value)
        end

        local v4 = nil

        if v2 then
            v4 = u52[v2.kind]
        elseif v3 then
            v4 = typeToExtKind(v3)
        end

        if not v4 then
            v1 = Object.keys(u4)

            if u3 then
                v1 = Array.concat(v1, u3:getTypeMap():keys())
            end

            local v5 = suggestionList(value, v1)
            a1:reportError((GraphQLError.new((("Cannot extend type \"%s\" because it is not defined."):format(value)) .. didYouMean(v5), a1_2.name)))

            return
        end

        if v4 == a1_2.kind then
            return
        end

        v1 = extensionKindToTypeName(a1_2.kind)
        local v6 = v2 and {v2, a1_2} or a1_2

        a1:reportError((GraphQLError.new(("Cannot extend non-%s type \"%s\"."):format(v1, value), v6)))
    end

    local function v1(a1, ...) -- Line: 100; upvalues: checkExtension (val)
        return checkExtension(...)
    end

    return {
        ScalarTypeExtension = v1,
        ObjectTypeExtension = v1,
        InterfaceTypeExtension = v1,
        UnionTypeExtension = v1,
        EnumTypeExtension = v1,
        InputObjectTypeExtension = v1,
    }
end

local v2 = {}
v2[Kind.SCALAR_TYPE_DEFINITION] = Kind.SCALAR_TYPE_EXTENSION
v2[Kind.OBJECT_TYPE_DEFINITION] = Kind.OBJECT_TYPE_EXTENSION
v2[Kind.INTERFACE_TYPE_DEFINITION] = Kind.INTERFACE_TYPE_EXTENSION
v2[Kind.UNION_TYPE_DEFINITION] = Kind.UNION_TYPE_EXTENSION
v2[Kind.ENUM_TYPE_DEFINITION] = Kind.ENUM_TYPE_EXTENSION
v2[Kind.INPUT_OBJECT_TYPE_DEFINITION] = Kind.INPUT_OBJECT_TYPE_EXTENSION
u52 = v2

function typeToExtKind(a1)
    -- Line: 122
    -- upvalues: isScalarType (val), Kind (val), isObjectType (val), isInterfaceType (val), isUnionType (val)
    -- upvalues: isEnumType (val), isInputObjectType (val), invariant (val), inspect (val)
    if isScalarType(a1) then
        return Kind.SCALAR_TYPE_EXTENSION
    end

    if isObjectType(a1) then
        return Kind.OBJECT_TYPE_EXTENSION
    end

    if isInterfaceType(a1) then
        return Kind.INTERFACE_TYPE_EXTENSION
    end

    if isUnionType(a1) then
        return Kind.UNION_TYPE_EXTENSION
    end

    if isEnumType(a1) then
        return Kind.ENUM_TYPE_EXTENSION
    end

    if isInputObjectType(a1) then
        return Kind.INPUT_OBJECT_TYPE_EXTENSION
    end

    invariant(false, "Unexpected type: " .. inspect(a1))

    return nil
end

function extensionKindToTypeName(a1) -- Line: 150; upvalues: Kind (val), invariant (val), inspect (val)
    if a1 == Kind.SCALAR_TYPE_EXTENSION then
        return "scalar"
    end

    if a1 == Kind.OBJECT_TYPE_EXTENSION then
        return "object"
    end

    if a1 == Kind.INTERFACE_TYPE_EXTENSION then
        return "interface"
    end

    if a1 == Kind.UNION_TYPE_EXTENSION then
        return "union"
    end

    if a1 == Kind.ENUM_TYPE_EXTENSION then
        return "enum"
    end

    if a1 == Kind.INPUT_OBJECT_TYPE_EXTENSION then
        return "input object"
    end

    invariant(false, "Unexpected kind: " .. inspect(a1))

    return ""
end

return v1