-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.type.introspection
-- Decompile time: 18.33 ms

local Parent_2 = script.Parent.Parent
local jsutils = Parent_2.jsutils
local language = Parent_2.language
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Map = LuauPolyfill.Map
local Object = LuauPolyfill.Object
local isNotNillish = require(Parent_2.luaUtils.isNillish).isNotNillish
local inspect = require(jsutils.inspect).inspect
local invariant = require(jsutils.invariant).invariant
local print = require(language.printer).print
local DirectiveLocation = require(language.directiveLocation).DirectiveLocation
local astFromValue = require(Parent_2.utilities.astFromValue).astFromValue

require(Parent_2.language.ast)

local scalars = require(script.Parent.scalars)
local GraphQLString = scalars.GraphQLString
local GraphQLBoolean = scalars.GraphQLBoolean
local definition = require(script.Parent.definition)
local GraphQLList = definition.GraphQLList
local GraphQLNonNull = definition.GraphQLNonNull
local GraphQLObjectType = definition.GraphQLObjectType
local GraphQLEnumType = definition.GraphQLEnumType
local isScalarType = definition.isScalarType
local isObjectType = definition.isObjectType
local isInterfaceType = definition.isInterfaceType
local isUnionType = definition.isUnionType
local isEnumType = definition.isEnumType
local isInputObjectType = definition.isInputObjectType
local isListType = definition.isListType
local isNonNullType = definition.isNonNullType
local isAbstractType = definition.isAbstractType
local u67 = nil
local u68 = nil
local u69 = nil
local u70 = nil
local u71 = nil
local u72 = nil
local u73 = nil
local u74 = nil
local v1 = GraphQLObjectType.new({
    name = "__Schema",
    description = "A GraphQL Schema defines the capabilities of a GraphQL server. It exposes all available types and directives on the server, as well as the entry points for query, mutation, and subscription operations.",
    fields = function()
        -- Line: 74
        -- upvalues: Map (val), GraphQLString (val), GraphQLNonNull (val), GraphQLList (val), u71 (ref), u69 (ref)
        return Map.new({
            {
                "description",
                {
                    type = GraphQLString,
                    resolve = function(a1) -- Line: 80
                        return a1.description
                    end,
                },
            },
            {
                "types",
                {
                    description = "A list of all types supported by this server.",
                    type = GraphQLNonNull.new(GraphQLList.new(GraphQLNonNull.new(u71))),
                    resolve = function(a1) -- Line: 90
                        return a1:getTypeMap():values()
                    end,
                },
            },
            {
                "queryType",
                {
                    description = "The type that query operations will be rooted at.",
                    type = GraphQLNonNull.new(u71),
                    resolve = function(a1) -- Line: 101
                        return a1:getQueryType()
                    end,
                },
            },
            {
                "mutationType",
                {
                    description = "If this server supports mutation, the type that mutation operations will be rooted at.",
                    type = u71,
                    resolve = function(a1) -- Line: 111
                        return a1:getMutationType()
                    end,
                },
            },
            {
                "subscriptionType",
                {
                    description = "If this server support subscription, the type that subscription operations will be rooted at.",
                    type = u71,
                    resolve = function(a1) -- Line: 121
                        return a1:getSubscriptionType()
                    end,
                },
            },
            {
                "directives",
                {
                    description = "A list of all directives supported by this server.",
                    type = GraphQLNonNull.new(GraphQLList.new(GraphQLNonNull.new(u69))),
                    resolve = function(a1) -- Line: 131
                        return a1:getDirectives()
                    end,
                },
            },
        })
    end,
})
u69 = GraphQLObjectType.new({
    name = "__Directive",
    description = "A Directive provides a way to describe alternate runtime execution and type validation behavior in a GraphQL document.\n\nIn some cases, you need to provide options to alter GraphQL's execution behavior in ways field arguments will not suffice, such as conditionally including or skipping a field. Directives provide this by describing additional information to the executor.",
    fields = function()
        -- Line: 143
        -- upvalues: Map (val), GraphQLNonNull (val), GraphQLString (val), GraphQLBoolean (val), GraphQLList (val)
        -- upvalues: u70 (ref), u73 (ref)
        return Map.new({
            {
                "name",
                {
                    type = GraphQLNonNull.new(GraphQLString),
                    resolve = function(a1) -- Line: 149
                        return a1.name
                    end,
                },
            },
            {
                "description",
                {
                    type = GraphQLString,
                    resolve = function(a1) -- Line: 158
                        return a1.description
                    end,
                },
            },
            {
                "isRepeatable",
                {
                    type = GraphQLNonNull.new(GraphQLBoolean),
                    resolve = function(a1) -- Line: 167
                        return a1.isRepeatable
                    end,
                },
            },
            {
                "locations",
                {
                    type = GraphQLNonNull.new(GraphQLList.new(GraphQLNonNull.new(u70))),
                    resolve = function(a1) -- Line: 178
                        return a1.locations
                    end,
                },
            },
            {
                "args",
                {
                    type = GraphQLNonNull.new(GraphQLList.new(GraphQLNonNull.new(u73))),
                    resolve = function(a1) -- Line: 187
                        return a1.args
                    end,
                },
            },
        })
    end,
})
u70 = GraphQLEnumType.new({
    name = "__DirectiveLocation",
    description = "A Directive can be adjacent to many parts of the GraphQL language, a __DirectiveLocation describes one such possible adjacencies.",
    values = Map.new({
        {
            "QUERY",
            {
                description = "Location adjacent to a query operation.",
                value = DirectiveLocation.QUERY,
            },
        },
        {
            "MUTATION",
            {
                description = "Location adjacent to a mutation operation.",
                value = DirectiveLocation.MUTATION,
            },
        },
        {
            "SUBSCRIPTION",
            {
                description = "Location adjacent to a subscription operation.",
                value = DirectiveLocation.SUBSCRIPTION,
            },
        },
        {
            "FIELD",
            {description = "Location adjacent to a field.", value = DirectiveLocation.FIELD},
        },
        {
            "FRAGMENT_DEFINITION",
            {
                description = "Location adjacent to a fragment definition.",
                value = DirectiveLocation.FRAGMENT_DEFINITION,
            },
        },
        {
            "FRAGMENT_SPREAD",
            {
                description = "Location adjacent to a fragment spread.",
                value = DirectiveLocation.FRAGMENT_SPREAD,
            },
        },
        {
            "INLINE_FRAGMENT",
            {
                description = "Location adjacent to an inline fragment.",
                value = DirectiveLocation.INLINE_FRAGMENT,
            },
        },
        {
            "VARIABLE_DEFINITION",
            {
                description = "Location adjacent to a variable definition.",
                value = DirectiveLocation.VARIABLE_DEFINITION,
            },
        },
        {
            "SCHEMA",
            {
                description = "Location adjacent to a schema definition.",
                value = DirectiveLocation.SCHEMA,
            },
        },
        {
            "SCALAR",
            {
                description = "Location adjacent to a scalar definition.",
                value = DirectiveLocation.SCALAR,
            },
        },
        {
            "OBJECT",
            {
                description = "Location adjacent to an object type definition.",
                value = DirectiveLocation.OBJECT,
            },
        },
        {
            "FIELD_DEFINITION",
            {
                description = "Location adjacent to a field definition.",
                value = DirectiveLocation.FIELD_DEFINITION,
            },
        },
        {
            "ARGUMENT_DEFINITION",
            {
                description = "Location adjacent to an argument definition.",
                value = DirectiveLocation.ARGUMENT_DEFINITION,
            },
        },
        {
            "INTERFACE",
            {
                description = "Location adjacent to an interface definition.",
                value = DirectiveLocation.INTERFACE,
            },
        },
        {
            "UNION",
            {
                description = "Location adjacent to a union definition.",
                value = DirectiveLocation.UNION,
            },
        },
        {
            "ENUM",
            {
                description = "Location adjacent to an enum definition.",
                value = DirectiveLocation.ENUM,
            },
        },
        {
            "ENUM_VALUE",
            {
                description = "Location adjacent to an enum value definition.",
                value = DirectiveLocation.ENUM_VALUE,
            },
        },
        {
            "INPUT_OBJECT",
            {
                description = "Location adjacent to an input object type definition.",
                value = DirectiveLocation.INPUT_OBJECT,
            },
        },
        {
            "INPUT_FIELD_DEFINITION",
            {
                description = "Location adjacent to an input object field definition.",
                value = DirectiveLocation.INPUT_FIELD_DEFINITION,
            },
        },
    }),
})
u71 = GraphQLObjectType.new({
    name = "__Type",
    description = "The fundamental unit of any GraphQL Schema is the type. There are many kinds of types in GraphQL as represented by the `__TypeKind` enum.\n\nDepending on the kind of a type, certain fields describe information about that type. Scalar types provide no information beyond a name, description and optional `specifiedByUrl`, while Enum types provide their values. Object and Interface types provide the fields they describe. Abstract types, Union and Interface, provide the Object types possible at runtime. List and NonNull types compose other types.",
    fields = function()
        -- Line: 339
        -- upvalues: Map (val), GraphQLNonNull (val), u68 (ref), isScalarType (val), u67 (ref), isObjectType (val)
        -- upvalues: isInterfaceType (val), isUnionType (val), isEnumType (val), isInputObjectType (val)
        -- upvalues: isListType (val), isNonNullType (val), invariant (val), inspect (val), GraphQLString (val)
        -- upvalues: GraphQLList (val), u72 (ref), GraphQLBoolean (val), Array (val), u71 (ref), isAbstractType (val)
        -- upvalues: u74 (ref), u73 (ref)
        return Map.new({
            {
                "kind",
                {
                    type = GraphQLNonNull.new(u68),
                    resolve = function(a1)
                        -- Line: 345
                        -- upvalues: isScalarType (upval), u67 (upval), isObjectType (upval), isInterfaceType (upval)
                        -- upvalues: isUnionType (upval), isEnumType (upval), isInputObjectType (upval)
                        -- upvalues: isListType (upval), isNonNullType (upval), invariant (upval), inspect (upval)
                        if isScalarType(a1) then
                            return u67.SCALAR
                        end

                        if isObjectType(a1) then
                            return u67.OBJECT
                        end

                        if isInterfaceType(a1) then
                            return u67.INTERFACE
                        end

                        if isUnionType(a1) then
                            return u67.UNION
                        end

                        if isEnumType(a1) then
                            return u67.ENUM
                        end

                        if isInputObjectType(a1) then
                            return u67.INPUT_OBJECT
                        end

                        if isListType(a1) then
                            return u67.LIST
                        end

                        if isNonNullType(a1) then
                            return u67.NON_NULL
                        end

                        invariant(false, ("Unexpected type: \"%s\"."):format((inspect(a1))))
                        assert(false)
                    end,
                },
            },
            {
                "name",
                {
                    type = GraphQLString,
                    resolve = function(a1) -- Line: 382
                        if a1.name ~= nil then
                            return a1.name
                        end

                        return nil
                    end,
                },
            },
            {
                "description",
                {
                    type = GraphQLString,
                    resolve = function(a1) -- Line: 391
                        if a1.description ~= nil then
                            return a1.description
                        end

                        return nil
                    end,
                },
            },
            {
                "specifiedByUrl",
                {
                    type = GraphQLString,
                    resolve = function(a1) -- Line: 400
                        if a1.specifiedByUrl ~= nil then
                            return a1.specifiedByUrl
                        end

                        return nil
                    end,
                },
            },
            {
                "fields",
                {
                    type = GraphQLList.new(GraphQLNonNull.new(u72)),
                    args = {includeDeprecated = {defaultValue = false, type = GraphQLBoolean}},
                    resolve = function(a1, a2)
                        -- Line: 415
                        -- upvalues: isObjectType (upval), isInterfaceType (upval), Array (upval)
                        local includeDeprecated = a2.includeDeprecated

                        if not isObjectType(a1) and not isInterfaceType(a1) then
                            return
                        end

                        local v1 = a1:getFields():values()

                        return includeDeprecated and v1
                            or Array.filter(
                                v1,
                                function(a1) -- Line: 421
                                    return a1.deprecationReason == nil
                                end
                            )
                    end,
                },
            },
            {
                "interfaces",
                {
                    type = GraphQLList.new(GraphQLNonNull.new(u71)),
                    resolve = function(a1) -- Line: 433; upvalues: isObjectType (upval), isInterfaceType (upval)
                        if not isObjectType(a1) and not isInterfaceType(a1) then
                            return
                        end

                        return a1:getInterfaces()
                    end,
                },
            },
            {
                "possibleTypes",
                {
                    type = GraphQLList.new(GraphQLNonNull.new(u71)),
                    resolve = function(a1, a2, a3, a4) -- Line: 445; upvalues: isAbstractType (upval)
                        local schema = a4.schema

                        if isAbstractType(a1) then
                            return schema:getPossibleTypes(a1)
                        end

                        return nil
                    end,
                },
            },
            {
                "enumValues",
                {
                    type = GraphQLList.new(GraphQLNonNull.new(u74)),
                    args = {includeDeprecated = {defaultValue = false, type = GraphQLBoolean}},
                    resolve = function(a1, a2) -- Line: 465; upvalues: isEnumType (upval), Array (upval)
                        local includeDeprecated = a2.includeDeprecated

                        if not isEnumType(a1) then
                            return
                        end

                        local v1 = a1:getValues()

                        return includeDeprecated and v1
                            or Array.filter(
                                v1,
                                function(a1) -- Line: 472
                                    return a1.deprecationReason == nil
                                end
                            )
                    end,
                },
            },
            {
                "inputFields",
                {
                    type = GraphQLList.new(GraphQLNonNull.new(u73)),
                    args = {includeDeprecated = {defaultValue = false, type = GraphQLBoolean}},
                    resolve = function(a1, a2) -- Line: 490; upvalues: isInputObjectType (upval), Array (upval)
                        local includeDeprecated = a2.includeDeprecated

                        if not isInputObjectType(a1) then
                            return
                        end

                        local v1 = a1:getFields():values()

                        return includeDeprecated and v1
                            or Array.filter(
                                v1,
                                function(a1) -- Line: 498
                                    return a1.deprecationReason == nil
                                end
                            )
                    end,
                },
            },
            {
                "ofType",
                {
                    type = u71,
                    resolve = function(a1) -- Line: 510
                        if a1.ofType ~= nil then
                            return a1.ofType
                        end

                        return nil
                    end,
                },
            },
        })
    end,
})
u72 = GraphQLObjectType.new({
    name = "__Field",
    description = "Object and Interface types are described by a list of Fields, each of which has a name, potentially a list of arguments, and a return type.",
    fields = function()
        -- Line: 522
        -- upvalues: Map (val), GraphQLNonNull (val), GraphQLString (val), GraphQLList (val), u73 (ref)
        -- upvalues: GraphQLBoolean (val), Array (val), u71 (ref), isNotNillish (val)
        return Map.new({
            {
                "name",
                {
                    type = GraphQLNonNull.new(GraphQLString),
                    resolve = function(a1) -- Line: 528
                        return a1.name
                    end,
                },
            },
            {
                "description",
                {
                    type = GraphQLString,
                    resolve = function(a1) -- Line: 537
                        return a1.description
                    end,
                },
            },
            {
                "args",
                {
                    type = GraphQLNonNull.new(GraphQLList.new(GraphQLNonNull.new(u73))),
                    args = {includeDeprecated = {defaultValue = false, type = GraphQLBoolean}},
                    resolve = function(a1, a2) -- Line: 552; upvalues: Array (upval)
                        if a2.includeDeprecated then
                            return a1.args
                        end

                        return (Array.filter(
                            a1.args,
                            function(a1) -- Line: 557
                                return a1.deprecationReason == nil
                            end
                        ))
                    end,
                },
            },
            {
                "type",
                {
                    type = GraphQLNonNull.new(u71),
                    resolve = function(a1) -- Line: 567
                        return a1.type
                    end,
                },
            },
            {
                "isDeprecated",
                {
                    type = GraphQLNonNull.new(GraphQLBoolean),
                    resolve = function(a1) -- Line: 576; upvalues: isNotNillish (upval)
                        return isNotNillish(a1.deprecationReason)
                    end,
                },
            },
            {
                "deprecationReason",
                {
                    type = GraphQLString,
                    resolve = function(a1) -- Line: 585
                        return a1.deprecationReason
                    end,
                },
            },
        })
    end,
})
u73 = GraphQLObjectType.new({
    name = "__InputValue",
    description = "Arguments provided to Fields or Directives and the input fields of an InputObject are represented as Input Values which describe their type and optionally a default value.",
    fields = function()
        -- Line: 597
        -- upvalues: Map (val), GraphQLNonNull (val), GraphQLString (val), u71 (ref), astFromValue (val), print (val)
        -- upvalues: GraphQLBoolean (val), isNotNillish (val)
        return Map.new({
            {
                "name",
                {
                    type = GraphQLNonNull.new(GraphQLString),
                    resolve = function(a1) -- Line: 603
                        return a1.name
                    end,
                },
            },
            {
                "description",
                {
                    type = GraphQLString,
                    resolve = function(a1) -- Line: 612
                        return a1.description
                    end,
                },
            },
            {
                "type",
                {
                    type = GraphQLNonNull.new(u71),
                    resolve = function(a1) -- Line: 621
                        return a1.type
                    end,
                },
            },
            {
                "defaultValue",
                {
                    description = "A GraphQL-formatted string representing the default value for this input value.",
                    type = GraphQLString,
                    resolve = function(a1) -- Line: 631; upvalues: astFromValue (upval), print (upval)
                        local type = a1.type
                        local defaultValue = a1.defaultValue
                        local v1 = astFromValue(defaultValue, type)

                        if v1 then
                            return (print(v1))
                        end

                        return nil
                    end,
                },
            },
            {
                "isDeprecated",
                {
                    type = GraphQLNonNull.new(GraphQLBoolean),
                    resolve = function(a1) -- Line: 643; upvalues: isNotNillish (upval)
                        return isNotNillish(a1.deprecationReason)
                    end,
                },
            },
            {
                "deprecationReason",
                {
                    type = GraphQLString,
                    resolve = function(a1) -- Line: 652
                        return a1.deprecationReason
                    end,
                },
            },
        })
    end,
})
u74 = GraphQLObjectType.new({
    name = "__EnumValue",
    description = "One possible value for a given Enum. Enum values are unique values, not a placeholder for a string or numeric value. However an Enum value is returned in a JSON response as a string.",
    fields = function()
        -- Line: 664
        -- upvalues: Map (val), GraphQLNonNull (val), GraphQLString (val), GraphQLBoolean (val), isNotNillish (val)
        return Map.new({
            {
                "name",
                {
                    type = GraphQLNonNull.new(GraphQLString),
                    resolve = function(a1) -- Line: 670
                        return a1.name
                    end,
                },
            },
            {
                "description",
                {
                    type = GraphQLString,
                    resolve = function(a1) -- Line: 679
                        return a1.description
                    end,
                },
            },
            {
                "isDeprecated",
                {
                    type = GraphQLNonNull.new(GraphQLBoolean),
                    resolve = function(a1) -- Line: 688; upvalues: isNotNillish (upval)
                        return isNotNillish(a1.deprecationReason)
                    end,
                },
            },
            {
                "deprecationReason",
                {
                    type = GraphQLString,
                    resolve = function(a1) -- Line: 697
                        return a1.deprecationReason
                    end,
                },
            },
        })
    end,
})
u67 = Object.freeze({
    SCALAR = "SCALAR",
    OBJECT = "OBJECT",
    INTERFACE = "INTERFACE",
    UNION = "UNION",
    ENUM = "ENUM",
    INPUT_OBJECT = "INPUT_OBJECT",
    LIST = "LIST",
    NON_NULL = "NON_NULL",
})
u68 = GraphQLEnumType.new({
    name = "__TypeKind",
    description = "An enum describing what kind of type a given `__Type` is.",
    values = Map.new({
        {"SCALAR", {description = "Indicates this type is a scalar.", value = u67.SCALAR}},
        {
            "OBJECT",
            {
                description = "Indicates this type is an object. `fields` and `interfaces` are valid fields.",
                value = u67.OBJECT,
            },
        },
        {
            "INTERFACE",
            {
                description = "Indicates this type is an interface. `fields`, `interfaces`, and `possibleTypes` are valid fields.",
                value = u67.INTERFACE,
            },
        },
        {
            "UNION",
            {
                description = "Indicates this type is a union. `possibleTypes` is a valid field.",
                value = u67.UNION,
            },
        },
        {
            "ENUM",
            {
                description = "Indicates this type is an enum. `enumValues` is a valid field.",
                value = u67.ENUM,
            },
        },
        {
            "INPUT_OBJECT",
            {
                description = "Indicates this type is an input object. `inputFields` is a valid field.",
                value = u67.INPUT_OBJECT,
            },
        },
        {
            "LIST",
            {
                description = "Indicates this type is a list. `ofType` is a valid field.",
                value = u67.LIST,
            },
        },
        {
            "NON_NULL",
            {
                description = "Indicates this type is a non-null. `ofType` is a valid field.",
                value = u67.NON_NULL,
            },
        },
    }),
})
local v2 = {
    name = "__schema",
    description = "Access the current type schema of this server.",
    type = GraphQLNonNull.new(v1),
    args = {},
    resolve = function(a1, a2, a3, a4) -- Line: 790
        return a4.schema
    end,
}
local v3 = {
    name = "__type",
    description = "Request the type information of a single type.",
    type = u71,
    args = {{name = "name", type = GraphQLNonNull.new(GraphQLString)}},
    resolve = function(a1, a2, a3, a4) -- Line: 815
        return a4.schema:getType(a2.name)
    end,
}
local v4 = {
    name = "__typename",
    description = "The name of the current Object type at runtime.",
    type = GraphQLNonNull.new(GraphQLString),
    args = {},
    resolve = function(a1, a2, a3, a4) -- Line: 831
        return a4.parentType.name
    end,
}
local u259 = Object.freeze({v1, u69, u70, u71, u72, u73, u74, u68})

return {
    introspectionTypes = u259,
    isIntrospectionType = function(a1) -- Line: 852; upvalues: Array (val), u259 (val)
        return Array.some(
            u259,
            function(a1_2) -- Line: 853; upvalues: a1 (val)
                return a1.name == a1_2.name
            end
        )
    end,
    TypeNameMetaFieldDef = v4,
    TypeMetaFieldDef = v3,
    SchemaMetaFieldDef = v2,
    TypeKind = u67,
    __TypeKind = u68,
    __Schema = v1,
    __Directive = u69,
    __DirectiveLocation = u70,
    __Type = u71,
    __Field = u72,
    __InputValue = u73,
    __EnumValue = u74,
}