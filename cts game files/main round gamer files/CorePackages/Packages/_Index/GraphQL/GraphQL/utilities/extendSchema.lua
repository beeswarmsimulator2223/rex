-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.utilities.extendSchema
-- Decompile time: 36.23 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Error = LuauPolyfill.Error
local Map = LuauPolyfill.Map
local Object = LuauPolyfill.Object
local coerceToMap = LuauPolyfill.coerceToMap
local mapValueOrdered = require(Parent_2.luaUtils.mapValueOrdered).mapValueOrdered

require(Parent_2.luaUtils.null)

local jsutils = Parent_2.jsutils
local keyMap_3 = (require(jsutils.keyMap)).keyMap
local inspect = require(jsutils.inspect).inspect
local devAssert = require(jsutils.devAssert).devAssert

require(jsutils.ObjMap)
require(Parent_2.language.ast)

local Kind = require(Parent_2.language.kinds).Kind
local predicates = require(Parent_2.language.predicates)
local isTypeDefinitionNode = predicates.isTypeDefinitionNode
local isTypeExtensionNode = predicates.isTypeExtensionNode
local assertValidSDLExtension = require(Parent_2.validation.validate).assertValidSDLExtension
local getDirectiveValues = require(Parent_2.execution.values).getDirectiveValues
local type = Parent_2.type
local schema = require(type.schema)
local assertSchema = schema.assertSchema
local GraphQLSchema = schema.GraphQLSchema
local scalars = require(type.scalars)
local specifiedScalarTypes = scalars.specifiedScalarTypes
local isSpecifiedScalarType = scalars.isSpecifiedScalarType
local introspection = require(type.introspection)
local introspectionTypes = introspection.introspectionTypes
local isIntrospectionType = introspection.isIntrospectionType
local directives = require(type.directives)
local GraphQLDirective = directives.GraphQLDirective
local GraphQLDeprecatedDirective = directives.GraphQLDeprecatedDirective
local GraphQLSpecifiedByDirective = directives.GraphQLSpecifiedByDirective
local definition = require(type.definition)
local isScalarType = definition.isScalarType
local isObjectType = definition.isObjectType
local isInterfaceType = definition.isInterfaceType
local isUnionType = definition.isUnionType
local isListType = definition.isListType
local isNonNullType = definition.isNonNullType
local isEnumType = definition.isEnumType
local isInputObjectType = definition.isInputObjectType
local GraphQLList = definition.GraphQLList
local GraphQLNonNull = definition.GraphQLNonNull
local GraphQLScalarType = definition.GraphQLScalarType
local GraphQLObjectType = definition.GraphQLObjectType
local GraphQLInterfaceType = definition.GraphQLInterfaceType
local GraphQLUnionType = definition.GraphQLUnionType
local GraphQLEnumType = definition.GraphQLEnumType
local GraphQLInputObjectType = definition.GraphQLInputObjectType
local valueFromAST = (require(script.Parent.valueFromAST)).valueFromAST
local u109 = nil
local getDeprecationReason = nil
local getSpecifiedByUrl = nil

function extendSchemaImpl(a1, a2, a3)
    -- Line: 175
    -- upvalues: Map (val), Kind (val), isTypeDefinitionNode (val), isTypeExtensionNode (val), Array (val)
    -- upvalues: isListType (val), GraphQLList (val), isNonNullType (val), GraphQLNonNull (val), GraphQLDirective (val)
    -- upvalues: Object (val), mapValueOrdered (val), coerceToMap (val), isIntrospectionType (val)
    -- upvalues: isSpecifiedScalarType (val), isScalarType (val), isObjectType (val), isInterfaceType (val)
    -- upvalues: isUnionType (val), isEnumType (val), isInputObjectType (val), inspect (val)
    -- upvalues: GraphQLInputObjectType (val), GraphQLEnumType (val), getSpecifiedByUrl (ref), GraphQLScalarType (val)
    -- upvalues: GraphQLObjectType (val), GraphQLInterfaceType (val), GraphQLUnionType (val), u109 (ref), Error (val)
    -- upvalues: getDeprecationReason (ref), valueFromAST (val)
    local getWrappedType, replaceType, v1, value_2, value_3
    local v2 = {}
    local u361 = Map.new()
    local v3 = {}
    local v4 = nil
    local v5 = {}
    local v6, v7 = a1, a3

    for i, v in ipairs(a2.definitions) do
        if v.kind == Kind.SCHEMA_DEFINITION then
            v4 = v
        elseif v.kind == Kind.SCHEMA_EXTENSION then
            table.insert(v5, v)
        elseif isTypeDefinitionNode(v) then
            table.insert(v2, v)
        elseif isTypeExtensionNode(v) then
            value_3 = v.name.value
            v1 = u361:get(value_3)

            u361:set(
                value_3,
                if not v1 then {v} else Array.concat(
                    v1,
                    {v}
                )
            )
        elseif v.kind == Kind.DIRECTIVE_DEFINITION then
            table.insert(v3, v)
        end
    end

    if #u361:keys() == 0 and #v2 == 0 and #v3 == 0 and #v5 == 0 and v4 == nil then
        return v6
    end

    local u281 = Map.new()
    local replaceNamedType = nil
    local extendArg = nil
    local extendField = nil
    local extendScalarType = nil
    local extendObjectType = nil
    local extendInterfaceType = nil
    local extendUnionType = nil
    local extendEnumType = nil
    local extendInputObjectType = nil
    local buildInputFieldMap = nil
    local buildEnumValueMap = nil
    local buildInterfaces = nil
    local buildUnionTypes = nil
    local getNamedType = nil
    local buildArgumentMap = nil
    local buildFieldMap = nil

    function replaceType(a1)
        -- Line: 279
        -- upvalues: isListType (upval), GraphQLList (upval), replaceType (val), isNonNullType (upval)
        -- upvalues: GraphQLNonNull (upval), replaceNamedType (ref)
        if isListType(a1) then
            return GraphQLList.new(replaceType(a1.ofType))
        end

        if isNonNullType(a1) then
            return GraphQLNonNull.new(replaceType(a1.ofType))
        end

        return replaceNamedType(a1)
    end

    function replaceNamedType(a1) -- Line: 291; upvalues: u281 (val)
        return u281:get(a1.name)
    end

    local function replaceDirective(a1)
        -- Line: 299
        -- upvalues: GraphQLDirective (upval), Object (upval), mapValueOrdered (upval), coerceToMap (upval)
        -- upvalues: extendArg (ref)
        local v1 = a1:toConfig()
        return GraphQLDirective.new(
            Object.assign(
                {},
                v1,
                {args = mapValueOrdered(coerceToMap(v1.args), extendArg)}
            )
        )
    end

    local function extendNamedType(a1)
        -- Line: 310
        -- upvalues: isIntrospectionType (upval), isSpecifiedScalarType (upval), isScalarType (upval)
        -- upvalues: extendScalarType (ref), isObjectType (upval), extendObjectType (ref), isInterfaceType (upval)
        -- upvalues: extendInterfaceType (ref), isUnionType (upval), extendUnionType (ref), isEnumType (upval)
        -- upvalues: extendEnumType (ref), isInputObjectType (upval), extendInputObjectType (ref), inspect (upval)
        if not isIntrospectionType(a1) and not isSpecifiedScalarType(a1) then
            if isScalarType(a1) then
                return extendScalarType(a1)
            end

            if isObjectType(a1) then
                return extendObjectType(a1)
            end

            if isInterfaceType(a1) then
                return extendInterfaceType(a1)
            end

            if isUnionType(a1) then
                return extendUnionType(a1)
            end

            if isEnumType(a1) then
                return extendEnumType(a1)
            end

            if isInputObjectType(a1) then
                return extendInputObjectType(a1)
            end

            assert(false, "Unexpected type: " .. (inspect(a1)))

            return
        end

        return a1
    end

    function extendInputObjectType(a1)
        -- Line: 341
        -- upvalues: u361 (val), GraphQLInputObjectType (upval), Object (upval), Map (upval), Array (upval)
        -- upvalues: mapValueOrdered (upval), coerceToMap (upval), replaceType (val), buildInputFieldMap (ref)
        local u3 = a1:toConfig()
        local u7 = u361[u3.name]

        if not u7 then
            u7 = {}
        end

        return GraphQLInputObjectType.new(
            Object.assign(
                {},
                u3,
                {
                    fields = function()
                        -- Line: 347
                        -- upvalues: Map (upval), Array (upval), mapValueOrdered (upval), coerceToMap (upval), u3 (val)
                        -- upvalues: Object (upval), replaceType (upval), buildInputFieldMap (upval), u7 (val)
                        return Map.new(
                            Array.concat(
                                mapValueOrdered(
                                    coerceToMap(u3.fields),
                                    function(a1) -- Line: 349; upvalues: Object (upval), replaceType (upval)
                                        return Object.assign(
                                            {},
                                            a1,
                                            {type = replaceType(a1.type)}
                                        )
                                    end
                                ):entries(),
                                buildInputFieldMap(u7):entries()
                            )
                        )
                    end,
                    extensionASTNodes = Array.concat(u3.extensionASTNodes, u7),
                }
            )
        )
    end

    function extendEnumType(a1)
        -- Line: 360
        -- upvalues: u361 (val), GraphQLEnumType (upval), Object (upval), Map (upval), Array (upval)
        -- upvalues: buildEnumValueMap (ref)
        local v1 = a1:toConfig()
        local v2 = u361:get(a1.name) or {}

        return GraphQLEnumType.new(
            Object.assign(
                {},
                v1,
                {
                    values = Map.new(Array.concat(v1.values:entries(), buildEnumValueMap(v2):entries())),
                    extensionASTNodes = Array.concat(v1.extensionASTNodes, v2),
                }
            )
        )
    end

    function extendScalarType(a1)
        -- Line: 378
        -- upvalues: u361 (val), getSpecifiedByUrl (upval), GraphQLScalarType (upval), Object (upval), Array (upval)
        local v1 = a1:toConfig()
        local v2 = u361:get(v1.name) or {}
        local specifiedByUrl = v1.specifiedByUrl

        for i, v in ipairs(v2) do
            specifiedByUrl = getSpecifiedByUrl(v) or specifiedByUrl
        end

        return GraphQLScalarType.new(
            Object.assign(
                {},
                v1,
                {
                    specifiedByUrl = specifiedByUrl,
                    extensionASTNodes = Array.concat(v1.extensionASTNodes, v2),
                }
            )
        )
    end

    function extendObjectType(a1)
        -- Line: 394
        -- upvalues: u361 (val), GraphQLObjectType (upval), Object (upval), Array (upval), replaceNamedType (ref)
        -- upvalues: buildInterfaces (ref), Map (upval), mapValueOrdered (upval), coerceToMap (upval), extendField (ref)
        -- upvalues: buildFieldMap (ref)
        local u3 = a1:toConfig()
        local u9 = u361:get(u3.name)

        if not u9 then
            u9 = {}
        end

        return GraphQLObjectType.new(
            Object.assign(
                {},
                u3,
                {
                    interfaces = function()
                        -- Line: 400
                        -- upvalues: Array (upval), a1 (val), replaceNamedType (upval), buildInterfaces (upval)
                        -- upvalues: u9 (val)
                        return Array.concat(Array.map(a1:getInterfaces(), replaceNamedType), buildInterfaces(u9))
                    end,
                    fields = function()
                        -- Line: 407
                        -- upvalues: Map (upval), Array (upval), mapValueOrdered (upval), coerceToMap (upval), u3 (val)
                        -- upvalues: extendField (upval), buildFieldMap (upval), u9 (val)
                        return Map.new(Array.concat(mapValueOrdered(coerceToMap(u3.fields), extendField):entries(), buildFieldMap(u9):entries()))
                    end,
                    extensionASTNodes = Array.concat(u3.extensionASTNodes, u9),
                }
            )
        )
    end

    function extendInterfaceType(a1)
        -- Line: 419
        -- upvalues: u361 (val), GraphQLInterfaceType (upval), Object (upval), Array (upval), replaceNamedType (ref)
        -- upvalues: buildInterfaces (ref), Map (upval), mapValueOrdered (upval), coerceToMap (upval), extendField (ref)
        -- upvalues: buildFieldMap (ref)
        local u3 = a1:toConfig()
        local u9 = u361:get(u3.name)

        if not u9 then
            u9 = {}
        end

        return GraphQLInterfaceType.new(
            Object.assign(
                {},
                u3,
                {
                    interfaces = function()
                        -- Line: 425
                        -- upvalues: Array (upval), a1 (val), replaceNamedType (upval), buildInterfaces (upval)
                        -- upvalues: u9 (val)
                        return Array.concat(Array.map(a1:getInterfaces(), replaceNamedType), buildInterfaces(u9))
                    end,
                    fields = function()
                        -- Line: 432
                        -- upvalues: Map (upval), Array (upval), mapValueOrdered (upval), coerceToMap (upval), u3 (val)
                        -- upvalues: extendField (upval), buildFieldMap (upval), u9 (val)
                        return Map.new(Array.concat(mapValueOrdered(coerceToMap(u3.fields), extendField):entries(), buildFieldMap(u9):entries()))
                    end,
                    extensionASTNodes = Array.concat(u3.extensionASTNodes, u9),
                }
            )
        )
    end

    function extendUnionType(a1)
        -- Line: 444
        -- upvalues: u361 (val), GraphQLUnionType (upval), Object (upval), Array (upval), replaceNamedType (ref)
        -- upvalues: buildUnionTypes (ref)
        local v1 = a1:toConfig()
        local u9 = u361:get(v1.name)

        if not u9 then
            u9 = {}
        end

        return GraphQLUnionType.new(
            Object.assign(
                {},
                v1,
                {
                    types = function()
                        -- Line: 450
                        -- upvalues: Array (upval), a1 (val), replaceNamedType (upval), buildUnionTypes (upval)
                        -- upvalues: u9 (val)
                        return Array.concat(Array.map(a1:getTypes(), replaceNamedType), buildUnionTypes(u9))
                    end,
                    extensionASTNodes = Array.concat(v1.extensionASTNodes, u9),
                }
            )
        )
    end

    function extendField(a1)
        -- Line: 461
        -- upvalues: Object (upval), replaceType (val), mapValueOrdered (upval), extendArg (ref)
        return Object.assign(
            {},
            a1,
            {
                type = replaceType(a1.type),
                args = if not a1.args then nil else mapValueOrdered(a1.args, extendArg),
            }
        )
    end

    function extendArg(a1) -- Line: 469; upvalues: Object (upval), replaceType (val)
        return Object.assign(
            {},
            a1,
            {type = replaceType(a1.type)}
        )
    end

    local function getOperationTypes(a1) -- Line: 473; upvalues: getNamedType (ref)
        local operationTypes
        local v1 = {}

        for i, v in ipairs(a1) do
            operationTypes = v.operationTypes or {}

            for i2, i3 in ipairs(operationTypes) do
                v1[i3.operation] = (getNamedType(i3.type))
            end
        end

        return v1
    end

    function getNamedType(a1) -- Line: 496; upvalues: u109 (upval), u281 (val), Error (upval)
        local value = a1.name.value
        local v1 = u109[value] or u281[value]

        if v1 == nil then
            error(Error.new(("Unknown type: \"%s\"."):format(value)))
        end

        return v1
    end

    function getWrappedType(a1)
        -- Line: 508
        -- upvalues: Kind (upval), GraphQLList (upval), getWrappedType (val), GraphQLNonNull (upval), getNamedType (ref)
        if a1.kind == Kind.LIST_TYPE then
            return GraphQLList.new(getWrappedType(a1.type))
        end

        if a1.kind == Kind.NON_NULL_TYPE then
            return GraphQLNonNull.new(getWrappedType(a1.type))
        end

        return getNamedType(a1)
    end

    local function buildDirective(a1)
        -- Line: 519
        -- upvalues: Array (upval), GraphQLDirective (upval), buildArgumentMap (ref)
        return GraphQLDirective.new({
            name = a1.name.value,
            description = if not a1.description then nil else a1.description.value,
            locations = Array.map(
                a1.locations,
                function(a1) -- Line: 520
                    return a1.value
                end
            ),
            isRepeatable = a1.repeatable,
            args = buildArgumentMap(a1.arguments),
            astNode = a1,
        })
    end

    function buildFieldMap(a1)
        -- Line: 537
        -- upvalues: Map (upval), getWrappedType (val), buildArgumentMap (ref), getDeprecationReason (upval)
        local v1 = Map.new()

        for i, v in ipairs(a1) do
            for i2, i3 in ipairs(
                if not v.fields then {} else v.fields
            ) do
                v1:set(
                    i3.name.value,
                    {
                        type = getWrappedType(i3.type),
                        description = if not i3.description then nil else i3.description.value,
                        args = buildArgumentMap(i3.arguments),
                        deprecationReason = getDeprecationReason(i3),
                        astNode = i3,
                    }
                )
            end
        end

        return v1
    end

    function buildArgumentMap(a1)
        -- Line: 565
        -- upvalues: Map (upval), getWrappedType (val), valueFromAST (upval), getDeprecationReason (upval)
        local v1
        local v2 = Map.new()

        for i, v in ipairs(
            if not a1 then {} else a1
        ) do
            v1 = getWrappedType(v.type)
            v2:set(
                v.name.value,
                {
                    type = v1,
                    description = if not v.description then nil else v.description.value,
                    defaultValue = valueFromAST(v.defaultValue, v1),
                    deprecationReason = getDeprecationReason(v),
                    astNode = v,
                }
            )
        end

        return v2
    end

    function buildInputFieldMap(a1)
        -- Line: 589
        -- upvalues: Map (upval), getWrappedType (val), valueFromAST (upval), getDeprecationReason (upval)
        local v1
        local v2 = Map.new()

        for i, v in ipairs(a1) do
            for i2, i3 in ipairs(
                if not v.fields then {} else v.fields
            ) do
                v1 = getWrappedType(i3.type)
                v2:set(
                    i3.name.value,
                    {
                        type = v1,
                        description = if not i3.description then nil else i3.description.value,
                        defaultValue = valueFromAST(i3.defaultValue, v1),
                        deprecationReason = getDeprecationReason(i3),
                        astNode = i3,
                    }
                )
            end
        end

        return v2
    end

    function buildEnumValueMap(a1) -- Line: 621; upvalues: Map (upval), getDeprecationReason (upval)
        local v1 = Map.new()

        for i, v in ipairs(a1) do
            for i2, i3 in ipairs(
                if not v.values then {} else v.values
            ) do
                v1:set(
                    i3.name.value,
                    {
                        description = if not i3.description then nil else i3.description.value,
                        deprecationReason = getDeprecationReason(i3),
                        astNode = i3,
                    }
                )
            end
        end

        return v1
    end

    function buildInterfaces(a1) -- Line: 644; upvalues: getNamedType (ref)
        local v1 = {}

        for i, v in ipairs(a1) do
            if v.interfaces then
                for i2, i3 in ipairs(v.interfaces) do
                    table.insert(v1, (getNamedType(i3)))
                end
            end
        end

        return v1
    end

    function buildUnionTypes(a1) -- Line: 670; upvalues: getNamedType (ref)
        local v1 = {}

        for i, v in ipairs(a1) do
            if v.types then
                for i2, i3 in ipairs(v.types) do
                    table.insert(v1, (getNamedType(i3)))
                end
            end
        end

        return v1
    end

    local function buildType(a1)
        -- Line: 691
        -- upvalues: u361 (val), Kind (upval), Array (upval), GraphQLObjectType (upval), buildInterfaces (ref)
        -- upvalues: buildFieldMap (ref), GraphQLInterfaceType (upval), GraphQLEnumType (upval), buildEnumValueMap (ref)
        -- upvalues: GraphQLUnionType (upval), buildUnionTypes (ref), GraphQLScalarType (upval)
        -- upvalues: getSpecifiedByUrl (upval), GraphQLInputObjectType (upval), buildInputFieldMap (ref)
        -- upvalues: inspect (upval)
        local value = a1.name.value
        local v1 = u361[value] or {}
        local kind = a1.kind

        if kind == Kind.OBJECT_TYPE_DEFINITION then
            local u15 = Array.concat(a1, v1)
            return GraphQLObjectType.new({
                name = value,
                description = if not a1.description then nil else a1.description.value,
                interfaces = function() -- Line: 704; upvalues: buildInterfaces (upval), u15 (val)
                    return buildInterfaces(u15)
                end,
                fields = function() -- Line: 707; upvalues: buildFieldMap (upval), u15 (val)
                    return buildFieldMap(u15)
                end,
                astNode = a1,
                extensionASTNodes = v1,
            })
        end

        if kind == Kind.INTERFACE_TYPE_DEFINITION then
            local u39 = Array.concat(a1, v1)
            return GraphQLInterfaceType.new({
                name = value,
                description = if not a1.description then nil else a1.description.value,
                interfaces = function() -- Line: 724; upvalues: buildInterfaces (upval), u39 (val)
                    return buildInterfaces(u39)
                end,
                fields = function() -- Line: 727; upvalues: buildFieldMap (upval), u39 (val)
                    return buildFieldMap(u39)
                end,
                astNode = a1,
                extensionASTNodes = v1,
            })
        end

        if kind == Kind.ENUM_TYPE_DEFINITION then
            return GraphQLEnumType.new({
                name = value,
                description = if not a1.description then nil else a1.description.value,
                values = buildEnumValueMap((Array.concat(a1, v1))),
                astNode = a1,
                extensionASTNodes = v1,
            })
        end

        if kind == Kind.UNION_TYPE_DEFINITION then
            local u86 = Array.concat(a1, v1)
            return GraphQLUnionType.new({
                name = value,
                description = if not a1.description then nil else a1.description.value,
                types = function() -- Line: 750; upvalues: buildUnionTypes (upval), u86 (val)
                    return buildUnionTypes(u86)
                end,
                astNode = a1,
                extensionASTNodes = v1,
            })
        end

        if kind == Kind.SCALAR_TYPE_DEFINITION then
            return GraphQLScalarType.new({
                name = value,
                description = if not a1.description then nil else a1.description.value,
                specifiedByUrl = getSpecifiedByUrl(a1),
                astNode = a1,
                extensionASTNodes = v1,
            })
        end

        if kind == Kind.INPUT_OBJECT_TYPE_DEFINITION then
            local u126 = Array.concat(a1, v1)
            return GraphQLInputObjectType.new({
                name = value,
                description = if not a1.description then nil else a1.description.value,
                fields = function() -- Line: 773; upvalues: buildInputFieldMap (upval), u126 (val)
                    return buildInputFieldMap(u126)
                end,
                astNode = a1,
                extensionASTNodes = v1,
            })
        end

        assert(false, "Unexpected type definition node: " .. (inspect(a1)))
    end

    for i2, i3 in ipairs(v6.types) do
        u281:set(i3.name, (extendNamedType(i3)))
    end

    for i4, j in ipairs(v2) do
        value_2 = j.name.value
        u281:set(value_2, u109[value_2] or buildType(j))
    end

    local assign = Object.assign
    local v8 = {}
    local query = v6.query and replaceNamedType(v6.query)
    v8.query = query
    local mutation = v6.mutation and replaceNamedType(v6.mutation)
    v8.mutation = mutation
    local subscription = v6.subscription and replaceNamedType(v6.subscription)
    v8.subscription = subscription
    local v9 = assign(
        {},
        v8,
        v4 and getOperationTypes({v4}) or {},
        (getOperationTypes(v5))
    )
    local value = nil

    if v4 ~= nil and v4.description ~= nil then
        value = v4.description.value
    end

    local assumeValid = false

    if v7 ~= nil and v7.assumeValid ~= nil then
        assumeValid = v7.assumeValid
    end

    local v10 = Object.assign(
        {},
        {description = value},
        v9,
        {
            types = u281:values(),
            directives = Array.concat(Array.map(v6.directives, replaceDirective), Array.map(v3, buildDirective)),
            astNode = v4 or v6.astNode,
            extensionASTNodes = Array.concat(v6.extensionASTNodes, v5),
            assumeValid = assumeValid,
        }
    )
    v10.extensions = nil

    return v10
end

u109 = (keyMap_3(
    Array.concat(specifiedScalarTypes, introspectionTypes),
    function(a1) -- Line: 846
        return a1.name
    end
))

function getDeprecationReason(a1) -- Line: 854; upvalues: getDirectiveValues (val), GraphQLDeprecatedDirective (val)
    local v1 = getDirectiveValues(GraphQLDeprecatedDirective, a1)
    return v1 and v1.reason
end

function getSpecifiedByUrl(a1) -- Line: 864; upvalues: getDirectiveValues (val), GraphQLSpecifiedByDirective (val)
    local v1 = getDirectiveValues(GraphQLSpecifiedByDirective, a1)
    return v1 and v1.url
end

return {
    extendSchema = function(a1, a2, a3)
        -- Line: 152
        -- upvalues: assertSchema (val), devAssert (val), Kind (val), assertValidSDLExtension (val), GraphQLSchema (val)
        assertSchema(a1)

        local v1 = false

        if a2 ~= nil then
            v1 = a2.kind == Kind.DOCUMENT
        end

        devAssert(v1, "Must provide valid Document AST.")

        if (a3 and a3.assumeValid) ~= true and (a3 and a3.assumeValidSDL) ~= true then
            assertValidSDLExtension(a2, a1)
        end

        local v2 = a1:toConfig()
        v1 = extendSchemaImpl(v2, a2, a3)

        if v2 == v1 then
            return a1
        end

        return (GraphQLSchema.new(v1))
    end,
    extendSchemaImpl = extendSchemaImpl,
}