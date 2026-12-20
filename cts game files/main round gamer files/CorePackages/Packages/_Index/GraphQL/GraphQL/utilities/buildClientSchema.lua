-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.utilities.buildClientSchema
-- Decompile time: 14.58 ms

local Parent_2 = script.Parent.Parent
local luaUtils = Parent_2.luaUtils
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Error = LuauPolyfill.Error
local null = require(luaUtils.null)
local isNillish_2 = require(luaUtils.isNillish)
local isNillish = isNillish_2.isNillish
local isNotNillish = isNillish_2.isNotNillish
local inspect = require(Parent_2.jsutils.inspect).inspect
local devAssert = require(Parent_2.jsutils.devAssert).devAssert
local keyValMap = require(Parent_2.jsutils.keyValMap).keyValMap
local isObjectLike = require(Parent_2.jsutils.isObjectLike).isObjectLike
local parseValue = require(Parent_2.language.parser).parseValue
local schema = require(Parent_2.type.schema)
local definition = require(Parent_2.type.definition)
local GraphQLSchema = schema.GraphQLSchema
local GraphQLDirective = require(Parent_2.type.directives).GraphQLDirective
local specifiedScalarTypes = (require(Parent_2.type.scalars)).specifiedScalarTypes
local introspection = require(Parent_2.type.introspection)
local introspectionTypes = introspection.introspectionTypes
local TypeKind = introspection.TypeKind
local isInputType = definition.isInputType
local isOutputType = definition.isOutputType
local GraphQLList = definition.GraphQLList
local GraphQLNonNull = definition.GraphQLNonNull
local GraphQLScalarType = definition.GraphQLScalarType
local GraphQLObjectType = definition.GraphQLObjectType
local GraphQLInterfaceType = definition.GraphQLInterfaceType
local GraphQLUnionType = definition.GraphQLUnionType
local GraphQLEnumType = definition.GraphQLEnumType
local GraphQLInputObjectType = definition.GraphQLInputObjectType
local assertNullableType = definition.assertNullableType
local assertObjectType = definition.assertObjectType
local assertInterfaceType = definition.assertInterfaceType

require(script.Parent.getIntrospectionQuery)

local valueFromAST = (require(script.Parent.valueFromAST)).valueFromAST

return {
    buildClientSchema = function(a1, a2)
        -- Line: 100
        -- upvalues: TypeKind (val), Error (val), GraphQLList (val), GraphQLNonNull (val), assertNullableType (val)
        -- upvalues: isNillish (val), inspect (val), assertObjectType (val), assertInterfaceType (val)
        -- upvalues: isNotNillish (val), GraphQLScalarType (val), Array (val), GraphQLObjectType (val)
        -- upvalues: GraphQLInterfaceType (val), GraphQLUnionType (val), GraphQLEnumType (val), keyValMap (val)
        -- upvalues: GraphQLInputObjectType (val), isOutputType (val), isInputType (val), valueFromAST (val)
        -- upvalues: parseValue (val), GraphQLDirective (val), devAssert (val), isObjectLike (val)
        -- upvalues: specifiedScalarTypes (val), introspectionTypes (val), null (val), GraphQLSchema (val)
        local getType, name, name_2
        local getNamedType = nil
        local buildScalarDef = nil
        local buildObjectDef = nil
        local buildInterfaceDef = nil
        local buildUnionDef = nil
        local buildEnumDef = nil
        local buildInputObjectDef = nil
        local buildFieldDefMap = nil
        local buildField = nil
        local buildInputValueDefMap = nil
        local buildInputValue = nil
        local u20 = nil

        function getType(a1)
            -- Line: 132
            -- upvalues: TypeKind (upval), Error (upval), GraphQLList (upval), getType (ref), GraphQLNonNull (upval)
            -- upvalues: assertNullableType (upval), getNamedType (ref)
            if a1.kind == TypeKind.LIST then
                local ofType = a1.ofType

                if not ofType then
                    error(Error.new("Decorated type deeper than introspection query."))
                end

                return GraphQLList.new(getType(ofType))
            end

            if a1.kind ~= TypeKind.NON_NULL then
                return getNamedType(a1)
            end

            local ofType_2 = a1.ofType

            if not ofType_2 then
                error(Error.new("Decorated type deeper than introspection query."))
            end

            return GraphQLNonNull.new(assertNullableType((getType(ofType_2))))
        end

        function getNamedType(a1) -- Line: 155; upvalues: isNillish (upval), Error (upval), inspect (upval), u20 (ref)
            local name = a1.name

            if isNillish(name) then
                error(Error.new(("Unknown type reference: %s."):format((inspect(a1)))))
            end

            local v1 = u20:get(name)

            if isNillish(v1) then
                error(Error.new(("Invalid or incomplete schema, unknown type: %s. Ensure that a full introspection query is used in order to build a client schema."):format(name)))
            end

            return v1
        end

        local function getObjectType(a1) -- Line: 176; upvalues: assertObjectType (upval), getNamedType (ref)
            return assertObjectType(getNamedType(a1))
        end

        local function getInterfaceType(a1) -- Line: 182; upvalues: assertInterfaceType (upval), getNamedType (ref)
            return assertInterfaceType(getNamedType(a1))
        end

        local function buildType(a1)
            -- Line: 190
            -- upvalues: isNotNillish (upval), TypeKind (upval), buildScalarDef (ref), buildObjectDef (ref)
            -- upvalues: buildInterfaceDef (ref), buildUnionDef (ref), buildEnumDef (ref), buildInputObjectDef (ref)
            -- upvalues: inspect (upval), Error (upval)
            if isNotNillish(a1) and isNotNillish(a1.name) and isNotNillish(a1.kind) then
                if a1.kind == TypeKind.SCALAR then
                    return buildScalarDef(a1)
                end

                if a1.kind == TypeKind.OBJECT then
                    return buildObjectDef(a1)
                end

                if a1.kind == TypeKind.INTERFACE then
                    return buildInterfaceDef(a1)
                end

                if a1.kind == TypeKind.UNION then
                    return buildUnionDef(a1)
                end

                if a1.kind == TypeKind.ENUM then
                    return buildEnumDef(a1)
                end

                if a1.kind == TypeKind.INPUT_OBJECT then
                    return buildInputObjectDef(a1)
                end
            end

            local v1 = inspect(a1)
            error(Error.new(("Invalid or incomplete introspection result. Ensure that a full introspection query is used in order to build a client schema: %s."):format(v1)))
        end

        function buildScalarDef(a1) -- Line: 217; upvalues: GraphQLScalarType (upval)
            return GraphQLScalarType.new({
                name = a1.name,
                description = a1.description,
                specifiedByUrl = a1.specifiedByUrl,
            })
        end

        local function buildImplementationsList(a1)
            -- Line: 225
            -- upvalues: TypeKind (upval), inspect (upval), Error (upval), Array (upval), getInterfaceType (ref)
            if a1.interfaces == nil and a1.kind == TypeKind.INTERFACE then
                return {}
            end

            if not a1.interfaces then
                local v1 = inspect(a1)
                error(Error.new(("Introspection result missing interfaces: %s."):format(v1)))
            end

            return Array.map(a1.interfaces, getInterfaceType)
        end

        function buildObjectDef(a1)
            -- Line: 251
            -- upvalues: GraphQLObjectType (upval), buildImplementationsList (ref), buildFieldDefMap (ref)
            return GraphQLObjectType.new({
                name = a1.name,
                description = a1.description,
                interfaces = function() -- Line: 255; upvalues: buildImplementationsList (upval), a1 (val)
                    return buildImplementationsList(a1)
                end,
                fields = function() -- Line: 258; upvalues: buildFieldDefMap (upval), a1 (val)
                    return buildFieldDefMap(a1)
                end,
            })
        end

        function buildInterfaceDef(a1)
            -- Line: 264
            -- upvalues: GraphQLInterfaceType (upval), buildImplementationsList (ref), buildFieldDefMap (ref)
            return GraphQLInterfaceType.new({
                name = a1.name,
                description = a1.description,
                interfaces = function() -- Line: 270; upvalues: buildImplementationsList (upval), a1 (val)
                    return buildImplementationsList(a1)
                end,
                fields = function() -- Line: 273; upvalues: buildFieldDefMap (upval), a1 (val)
                    return buildFieldDefMap(a1)
                end,
            })
        end

        function buildUnionDef(a1)
            -- Line: 279
            -- upvalues: inspect (upval), Error (upval), GraphQLUnionType (upval), Array (upval), getObjectType (ref)
            if not a1.possibleTypes then
                local v1 = inspect(a1)
                error(Error.new(("Introspection result missing possibleTypes: %s."):format(v1)))
            end

            return GraphQLUnionType.new({
                name = a1.name,
                description = a1.description,
                types = function() -- Line: 294; upvalues: Array (upval), a1 (val), getObjectType (upval)
                    return Array.map(a1.possibleTypes, getObjectType)
                end,
            })
        end

        function buildEnumDef(a1)
            -- Line: 300
            -- upvalues: inspect (upval), Error (upval), GraphQLEnumType (upval), keyValMap (upval)
            if not a1.enumValues then
                local v1 = inspect(a1)
                error(Error.new(("Introspection result missing enumValues: %s."):format(v1)))
            end

            return GraphQLEnumType.new({
                name = a1.name,
                description = a1.description,
                values = keyValMap(
                    a1.enumValues,
                    function(a1) -- Line: 312
                        return a1.name
                    end,
                    function(a1) -- Line: 314
                        return {
                            description = a1.description,
                            deprecationReason = a1.deprecationReason,
                        }
                    end
                ),
            })
        end

        function buildInputObjectDef(a1)
            -- Line: 324
            -- upvalues: inspect (upval), Error (upval), GraphQLInputObjectType (upval), buildInputValueDefMap (ref)
            if not a1.inputFields then
                local v1 = inspect(a1)
                error(Error.new(("Introspection result missing inputFields: %s."):format(v1)))
            end

            return GraphQLInputObjectType.new({
                name = a1.name,
                description = a1.description,
                fields = function() -- Line: 340; upvalues: buildInputValueDefMap (upval), a1 (val)
                    return buildInputValueDefMap(a1.inputFields)
                end,
            })
        end

        function buildFieldDefMap(a1)
            -- Line: 346
            -- upvalues: Error (upval), inspect (upval), keyValMap (upval), buildField (ref)
            if not a1.fields then
                error(Error.new(("Introspection result missing fields: %s."):format((inspect(a1)))))
            end

            return keyValMap(
                a1.fields,
                function(a1) -- Line: 358
                    return a1.name
                end,
                buildField
            )
        end

        function buildField(a1)
            -- Line: 363
            -- upvalues: getType (ref), isOutputType (upval), inspect (upval), Error (upval)
            -- upvalues: buildInputValueDefMap (ref)
            local v1
            local v2 = getType(a1.type)

            if not isOutputType(v2) then
                v1 = inspect(v2)
                error(Error.new(("Introspection must provide output type for fields, but received: %s."):format(v1)))
            end

            if not a1.args then
                v1 = inspect(a1)
                error(Error.new(("Introspection result missing field args: %s."):format(v1)))
            end

            return {
                description = a1.description,
                deprecationReason = a1.deprecationReason,
                type = v2,
                args = buildInputValueDefMap(a1.args),
            }
        end

        function buildInputValueDefMap(a1) -- Line: 394; upvalues: keyValMap (upval), buildInputValue (ref)
            return keyValMap(
                a1,
                function(a1) -- Line: 395
                    return a1.name
                end,
                buildInputValue
            )
        end

        function buildInputValue(a1)
            -- Line: 400
            -- upvalues: getType (ref), isInputType (upval), inspect (upval), Error (upval), isNotNillish (upval)
            -- upvalues: valueFromAST (upval), parseValue (upval)
            local v1 = getType(a1.type)

            if not isInputType(v1) then
                local v2 = inspect(v1)
                error(Error.new(("Introspection must provide input type for arguments, but received: %s."):format(v2)))
            end

            return {
                description = a1.description,
                type = v1,
                defaultValue = if not isNotNillish(a1.defaultValue) then
                    nil
                else
                    valueFromAST(parseValue(a1.defaultValue), v1),
                deprecationReason = a1.deprecationReason,
            }
        end

        local v1 = inspect(a1)

        devAssert(isObjectLike(a1) and isObjectLike(a1.__schema), ("Invalid or incomplete introspection result. Ensure that you are passing \"data\" property of introspection response and no \"errors\" was returned alongside: %s."):format(v1))

        local __schema = a1.__schema
        u20 = keyValMap(
            __schema.types,
            function(a1) -- Line: 471
                return a1.name
            end,
            function(a1) -- Line: 473; upvalues: buildType (ref)
                return buildType(a1)
            end
        )

        for i, v in ipairs(Array.concat(specifiedScalarTypes, introspectionTypes)) do
            name = v.name

            if u20:get(name) then
                name_2 = v.name
                u20:set(name_2, v)
            end
        end

        return (GraphQLSchema.new({
            description = __schema.description,
            query = if not isNotNillish(__schema.queryType) then
                null
            else
                getObjectType(__schema.queryType),
            mutation = if not isNotNillish(__schema.mutationType) then
                null
            else
                getObjectType(__schema.mutationType),
            subscription = if not isNotNillish(__schema.subscriptionType) then
                null
            else
                getObjectType(__schema.subscriptionType),
            types = u20:values(),
            directives = if not isNotNillish(__schema.directives) then
                {}
            else
                Array.map(
                    __schema.directives,
                    function(a1)
                        -- Line: 429
                        -- upvalues: inspect (upval), Error (upval), GraphQLDirective (upval), Array (upval)
                        -- upvalues: buildInputValueDefMap (ref)
                        local v1

                        if not a1.args then
                            v1 = inspect(a1)
                            error(Error.new(("Introspection result missing directive args: %s."):format(v1)))
                        end

                        if not a1.locations then
                            v1 = inspect(a1)
                            error(Error.new(("Introspection result missing directive locations: %s."):format(v1)))
                        end

                        return GraphQLDirective.new({
                            name = a1.name,
                            description = a1.description,
                            isRepeatable = a1.isRepeatable,
                            locations = Array.slice(a1.locations),
                            args = buildInputValueDefMap(a1.args),
                        })
                    end
                ),
            assumeValid = if not a2 then nil else a2.assumeValid,
        }))
    end,
}