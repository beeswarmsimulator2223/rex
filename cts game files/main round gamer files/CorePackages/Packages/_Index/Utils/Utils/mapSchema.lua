-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.mapSchema
-- Decompile time: 49.98 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local v1 = {}
local GraphQL = require(Parent.GraphQL)
local GraphQLObjectType = GraphQL.GraphQLObjectType
local GraphQLSchema = GraphQL.GraphQLSchema
local isInterfaceType = GraphQL.isInterfaceType
local isEnumType = GraphQL.isEnumType
local isObjectType = GraphQL.isObjectType
local isScalarType = GraphQL.isScalarType
local isUnionType = GraphQL.isUnionType
local isInputObjectType = GraphQL.isInputObjectType
local GraphQLInputObjectType = GraphQL.GraphQLInputObjectType
local GraphQLInterfaceType = GraphQL.GraphQLInterfaceType
local isLeafType = GraphQL.isLeafType
local isListType = GraphQL.isListType
local isNonNullType = GraphQL.isNonNullType
local isNamedType = GraphQL.isNamedType
local GraphQLList = GraphQL.GraphQLList
local GraphQLNonNull = GraphQL.GraphQLNonNull
local GraphQLEnumType = GraphQL.GraphQLEnumType
local Kind = GraphQL.Kind
local getObjectTypeFromTypeMap = require(script.Parent.getObjectTypeFromTypeMap).getObjectTypeFromTypeMap
local MapperKind = require(script.Parent.Interfaces).MapperKind
local rewireTypes = require(script.Parent.rewire).rewireTypes
local transformInputValue = require(script.Parent.transformInputValue)
local serializeInputValue = transformInputValue.serializeInputValue
local parseInputValue = transformInputValue.parseInputValue
local Map = LuauPolyfill.Map
local String = LuauPolyfill.String
local mapTypes = nil
local mapArguments = nil
local mapFields = nil
local mapDefaultValues = nil
local mapEnumValues = nil
local getEnumValueMapper = nil
local getDirectiveMapper = nil
local mapDirectives = nil
local getFieldMapper = nil
local getTypeMapper = nil
local getArgumentMapper = nil
local getNewType = nil
local correctASTNodes = nil

function v1.mapSchema(a1, a2)
    -- Line: 172
    -- upvalues: mapArguments (ref), mapFields (ref), mapTypes (ref), mapDefaultValues (ref), mapEnumValues (ref)
    -- upvalues: serializeInputValue (val), isLeafType (val), parseInputValue (val), Boolean (val), mapDirectives (ref)
    -- upvalues: rewireTypes (val), GraphQLSchema (val), Object (val), getObjectTypeFromTypeMap (val)
    local v1
    local v2 = mapArguments(
        mapFields(
            mapTypes(
                mapDefaultValues(
                    mapEnumValues(
                        mapTypes(
                            mapDefaultValues(a1:getTypeMap(), a1, serializeInputValue),
                            a1,
                            if a2 == nil then {} else a2,
                            function(a1) -- Line: 183; upvalues: isLeafType (upval)
                                return isLeafType(a1)
                            end
                        ),
                        a1,
                        v1
                    ),
                    a1,
                    parseInputValue
                ),
                a1,
                v1,
                function(a1) -- Line: 195; upvalues: Boolean (upval), isLeafType (upval)
                    return not Boolean.toJSBoolean(isLeafType(a1))
                end
            ),
            a1,
            v1
        ),
        a1,
        v1
    )
    local v3 = a1:getDirectives()
    local v4 = rewireTypes(v2, (mapDirectives(v3, a1, v1)))
    local typeMap = v4.typeMap
    local directives = v4.directives
    local new = GraphQLSchema.new
    local assign = Object.assign
    local v5 = a1:toConfig()
    local v6 = {}
    local None = getObjectTypeFromTypeMap(typeMap, getObjectTypeFromTypeMap(v2, a1:getQueryType()))
        or Object.None
    v6.query = None
    local None_2 = getObjectTypeFromTypeMap(typeMap, getObjectTypeFromTypeMap(v2, a1:getMutationType()))
        or Object.None
    v6.mutation = None_2
    local None_3 = getObjectTypeFromTypeMap(typeMap, getObjectTypeFromTypeMap(v2, a1:getSubscriptionType()))
        or Object.None
    v6.subscription = None_3
    local None_4 = typeMap:values() or Object.None
    v6.types = None_4
    v6.directives = directives or Object.None

    return new(
        assign(
            {},
            v5,
            v6
        )
    )
end

function mapTypes(a1, a2, a3, a4)
    -- Line: 241
    -- upvalues: Map (val), String (val), Object (val), getTypeMapper (ref)
    -- types: a4: function?
    local v1, v2, v3, v4
    local v5 = if a4 == nil then
        function() -- Line: 256
            return true
        end
    else
        a4
    local v6 = Map.new()
    local v7 = nil
    local v8 = nil
    local v9, v10, v11 = a1, a2, a3

    for i, j in a1, v7, v8 do
        v1 = table.unpack(j)

        if not String.startsWith(v1, "__") then
            v2 = v9:get(v1)

            if v2 == nil or v2 == Object.None then
                v6:set(v1, v2)
            elseif v5(v2) then
                v3 = getTypeMapper(v10, v11, v1)

                if v3 == nil then
                    v6:set(v1, v2)
                elseif v3 ~= Object.None then
                    v4 = v3(v2, v10)

                    if v4 ~= nil then
                        v6:set(v1, v4)
                    else
                        v6:set(v1, v2)
                    end
                else
                    v6:set(v1, v2)
                end
            else
                v6:set(v1, v2)
            end
        end
    end

    return v6
end

function mapEnumValues(a1, a2, a3)
    -- Line: 313
    -- upvalues: getEnumValueMapper (ref), Boolean (val), mapTypes (ref), MapperKind (val), Map (val), Array (val)
    -- upvalues: Object (val), correctASTNodes (ref), GraphQLEnumType (val), isEnumType (val)
    local u5 = getEnumValueMapper(a3)

    if not Boolean.toJSBoolean(u5) then
        return a1
    end

    local v1 = mapTypes
    local v2 = {}
    local v3 = tostring(MapperKind.ENUM_TYPE)

    v2[v3] = function(a1)
        -- Line: 337
        -- upvalues: Map (upval), u5 (val), a2 (val), Boolean (upval), Array (upval), Object (upval)
        -- upvalues: correctASTNodes (upval), GraphQLEnumType (upval)
        local v1, v2, v3, v4, v5
        local v6 = a1:toConfig()
        local values = v6.values
        local v7 = Map.new()
        local v8 = nil
        local v9 = nil

        for i, j in values, v8, v9 do
            v5 = table.unpack(j)
            v1 = values:get(v5)
            v2 = u5(v1, a1.name, a2, v5)

            if v2 == nil then
                v7:set(v5, v1)
            elseif Boolean.toJSBoolean(Array.isArray(v2)) then
                v3, v4 = table.unpack(v2, 1, 2)
                v7:set(v3, if v4 ~= nil then v4 else v1)
            elseif v2 ~= Object.None then
                v7:set(v5, v2)
            end
        end

        return (correctASTNodes(
            GraphQLEnumType.new(
                Object.assign(
                    {},
                    v6,
                    {values = v7}
                )
            )
        ))
    end

    return v1(
        a1,
        a2,
        v2,
        function(a1) -- Line: 391; upvalues: isEnumType (upval)
            return isEnumType(a1)
        end
    )
end

function mapDefaultValues(a1, a2, a3)
    -- Line: 399
    -- upvalues: mapArguments (ref), MapperKind (val), getNewType (ref), Object (val), mapFields (ref)
    local v1 = mapArguments
    local v2 = {}

    v2[MapperKind.ARGUMENT] = function(a1_2)
        -- Line: 421
        -- upvalues: getNewType (upval), a1 (val), Object (upval), a3 (val)
        if a1_2.defaultValue == nil then
            return a1_2
        end

        local v1 = getNewType(a1, a1_2.type)

        if v1 ~= nil then
            return Object.assign(
                {},
                a1_2,
                {defaultValue = a3(v1, a1_2.defaultValue)}
            )
        end

        return nil
    end

    local u10 = v1(a1, a2, v2)
    local v3 = mapFields
    local v4 = {}

    v4[MapperKind.INPUT_OBJECT_FIELD] = function(a1)
        -- Line: 456
        -- upvalues: getNewType (upval), u10 (val), Object (upval), a3 (val)
        if a1.defaultValue == nil then
            return a1
        end

        local v1 = getNewType(u10, a1.type)

        if v1 ~= nil then
            return Object.assign(
                {},
                a1,
                {defaultValue = a3(v1, a1.defaultValue)}
            )
        end

        return nil
    end

    return v3(u10, a2, v4)
end

function getNewType(a1, a2)
    -- Line: 487
    -- upvalues: Boolean (val), isListType (val), getNewType (ref), GraphQLList (val), isNonNullType (val)
    -- upvalues: GraphQLNonNull (val), isNamedType (val)
    local v1

    if Boolean.toJSBoolean(isListType(a2)) then
        v1 = getNewType(a1, a2.ofType)

        if v1 ~= nil then
            return (GraphQLList.new(v1))
        end

        return nil
    end

    if Boolean.toJSBoolean(isNonNullType(a2)) then
        v1 = getNewType(a1, a2.ofType)

        if v1 ~= nil then
            return (GraphQLNonNull.new(v1))
        end

        return nil
    end

    if not Boolean.toJSBoolean(isNamedType(a2)) then
        return nil
    end

    v1 = a1:get(a2.name)

    if v1 ~= nil then
        return v1
    end

    return nil
end

function mapFields(a1, a2, a3)
    -- Line: 521
    -- upvalues: Map (val), String (val), Boolean (val), isObjectType (val), isInterfaceType (val)
    -- upvalues: isInputObjectType (val), getFieldMapper (ref), Object (val), Array (val), correctASTNodes (ref)
    -- upvalues: GraphQLObjectType (val), GraphQLInterfaceType (val), GraphQLInputObjectType (val)
    local fields, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
    local v13 = Map.new()
    local v14 = nil
    local v15 = nil
    local v16, v17, v18 = a1, a2, a3

    for i, j in a1, v14, v15 do
        v12 = table.unpack(j)

        if not String.startsWith(v12, "__") then
            v1 = v16:get(v12)

            if Boolean.toJSBoolean(isObjectType(v1)) then
                v2 = getFieldMapper(v17, v18, v12)

                if v2 == nil then
                    v13:set(v12, v1)
                elseif v2 ~= Object.None then
                    v3 = v1:toConfig()
                    fields = v3.fields
                    v4 = Map.new()
                    v5 = nil
                    v6 = nil

                    for k, n in fields, v5, v6 do
                        v7 = table.unpack(n)
                        v8 = fields:get(v7)
                        v9 = v2(v8, v7, v12, v17)

                        if v9 == nil then
                            v4:set(v7, v8)
                        elseif Boolean.toJSBoolean(Array.isArray(v9)) then
                            v10, v11 = table.unpack(v9, 1, 2)

                            if v11.astNode ~= nil and v11.astNode ~= Object.None then
                                v11.astNode = Object.assign(
                                    {},
                                    v11.astNode,
                                    {
                                        name = Object.assign(
                                            {},
                                            v11.astNode.name,
                                            {value = v10}
                                        ),
                                    }
                                )
                            end

                            v4:set(v10, if v11 ~= nil then v11 else v8)
                        elseif v9 ~= Object.None then
                            v4:set(v7, v9)
                        end
                    end

                    if Boolean.toJSBoolean(isObjectType(v1)) then
                        v13:set(
                            v12,
                            (correctASTNodes(
                                (GraphQLObjectType.new(
                                    (Object.assign(
                                        {},
                                        v3,
                                        {fields = v4}
                                    ))
                                ))
                            ))
                        )
                    elseif not Boolean.toJSBoolean(isInterfaceType(v1)) then
                        v13:set(
                            v12,
                            (correctASTNodes(
                                (GraphQLInputObjectType.new(
                                    (Object.assign(
                                        {},
                                        v3,
                                        {fields = v4}
                                    ))
                                ))
                            ))
                        )
                    else
                        v13:set(
                            v12,
                            (correctASTNodes(
                                (GraphQLInterfaceType.new(
                                    (Object.assign(
                                        {},
                                        v3,
                                        {fields = v4}
                                    ))
                                ))
                            ))
                        )
                    end
                else
                    v13:set(v12, v1)
                end
            elseif Boolean.toJSBoolean(isInterfaceType(v1)) then
                v2 = getFieldMapper(v17, v18, v12)

                if v2 == nil then
                    v13:set(v12, v1)
                elseif v2 ~= Object.None then
                    v3 = v1:toConfig()
                    fields = v3.fields
                    v4 = Map.new()
                    v5 = nil
                    v6 = nil

                    for m, i5 in fields, v5, v6 do
                        v7 = table.unpack(i5)
                        v8 = fields:get(v7)
                        v9 = v2(v8, v7, v12, v17)

                        if v9 == nil then
                            v4:set(v7, v8)
                        elseif Boolean.toJSBoolean(Array.isArray(v9)) then
                            v10, v11 = table.unpack(v9, 1, 2)

                            if v11.astNode ~= nil and v11.astNode ~= Object.None then
                                v11.astNode = Object.assign(
                                    {},
                                    v11.astNode,
                                    {
                                        name = Object.assign(
                                            {},
                                            v11.astNode.name,
                                            {value = v10}
                                        ),
                                    }
                                )
                            end

                            v4:set(v10, if v11 ~= nil then v11 else v8)
                        elseif v9 ~= Object.None then
                            v4:set(v7, v9)
                        end
                    end

                    if Boolean.toJSBoolean(isObjectType(v1)) then
                        v13:set(
                            v12,
                            (correctASTNodes(
                                (GraphQLObjectType.new(
                                    (Object.assign(
                                        {},
                                        v3,
                                        {fields = v4}
                                    ))
                                ))
                            ))
                        )
                    elseif not Boolean.toJSBoolean(isInterfaceType(v1)) then
                        v13:set(
                            v12,
                            (correctASTNodes(
                                (GraphQLInputObjectType.new(
                                    (Object.assign(
                                        {},
                                        v3,
                                        {fields = v4}
                                    ))
                                ))
                            ))
                        )
                    else
                        v13:set(
                            v12,
                            (correctASTNodes(
                                (GraphQLInterfaceType.new(
                                    (Object.assign(
                                        {},
                                        v3,
                                        {fields = v4}
                                    ))
                                ))
                            ))
                        )
                    end
                else
                    v13:set(v12, v1)
                end
            elseif Boolean.toJSBoolean(isInputObjectType(v1)) then
                v2 = getFieldMapper(v17, v18, v12)

                if v2 == nil then
                    v13:set(v12, v1)
                elseif v2 ~= Object.None then
                    v3 = v1:toConfig()
                    fields = v3.fields
                    v4 = Map.new()
                    v5 = nil
                    v6 = nil

                    for i6, i7 in fields, v5, v6 do
                        v7 = table.unpack(i7)
                        v8 = fields:get(v7)
                        v9 = v2(v8, v7, v12, v17)

                        if v9 == nil then
                            v4:set(v7, v8)
                        elseif Boolean.toJSBoolean(Array.isArray(v9)) then
                            v10, v11 = table.unpack(v9, 1, 2)

                            if v11.astNode ~= nil and v11.astNode ~= Object.None then
                                v11.astNode = Object.assign(
                                    {},
                                    v11.astNode,
                                    {
                                        name = Object.assign(
                                            {},
                                            v11.astNode.name,
                                            {value = v10}
                                        ),
                                    }
                                )
                            end

                            v4:set(v10, if v11 ~= nil then v11 else v8)
                        elseif v9 ~= Object.None then
                            v4:set(v7, v9)
                        end
                    end

                    if Boolean.toJSBoolean(isObjectType(v1)) then
                        v13:set(
                            v12,
                            (correctASTNodes(
                                (GraphQLObjectType.new(
                                    (Object.assign(
                                        {},
                                        v3,
                                        {fields = v4}
                                    ))
                                ))
                            ))
                        )
                    elseif not Boolean.toJSBoolean(isInterfaceType(v1)) then
                        v13:set(
                            v12,
                            (correctASTNodes(
                                (GraphQLInputObjectType.new(
                                    (Object.assign(
                                        {},
                                        v3,
                                        {fields = v4}
                                    ))
                                ))
                            ))
                        )
                    else
                        v13:set(
                            v12,
                            (correctASTNodes(
                                (GraphQLInterfaceType.new(
                                    (Object.assign(
                                        {},
                                        v3,
                                        {fields = v4}
                                    ))
                                ))
                            ))
                        )
                    end
                else
                    v13:set(v12, v1)
                end
            else
                v13:set(v12, v1)
            end
        end
    end

    return v13
end

function mapArguments(a1, a2, a3)
    -- Line: 688
    -- upvalues: Map (val), String (val), Boolean (val), isObjectType (val), isInterfaceType (val)
    -- upvalues: getArgumentMapper (ref), Object (val), Array (val), GraphQLObjectType (val), GraphQLInterfaceType (val)
    -- upvalues: GraphQLInputObjectType (val)
    local args, fields, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15
    local v16 = Map.new()
    local v17 = nil
    local v18 = nil
    local v19, v20, v21 = a1, a3, a2

    for i, j in a1, v17, v18 do
        v15 = table.unpack(j)

        if not String.startsWith(v15, "__") then
            v1 = v19:get(v15)

            if Boolean.toJSBoolean(isObjectType(v1)) then
                v2 = getArgumentMapper(v20)

                if v2 == nil then
                    v16:set(v15, v1)
                elseif v2 ~= Object.None then
                    v3 = v1:toConfig()
                    fields = v3.fields
                    v4 = Map.new()
                    v5 = nil
                    v6 = nil

                    for k, n in fields, v5, v6 do
                        v7 = table.unpack(n)
                        v8 = fields:get(v7)
                        args = v8.args

                        if args == nil then
                            v4:set(v7, v8)
                        elseif args ~= Object.None then
                            v9 = args:keys()

                            if #v9 > 0 then
                                v10 = Map.new()

                                for m, i5 in v9 do
                                    v11 = args:get(i5)
                                    v12 = v2(v11, v7, v15, v21)

                                    if v12 == nil then
                                        v10:set(i5, v11)
                                    elseif Boolean.toJSBoolean(Array.isArray(v12)) then
                                        v13, v14 = table.unpack(v12, 1, 2)
                                        v10:set(v13, v14)
                                    elseif v12 ~= Object.None then
                                        v10:set(i5, v12)
                                    end
                                end

                                v4:set(
                                    v7,
                                    (Object.assign(
                                        {},
                                        v8,
                                        {args = v10}
                                    ))
                                )
                            else
                                v4:set(v7, v8)
                            end
                        else
                            v4:set(v7, v8)
                        end
                    end

                    if Boolean.toJSBoolean(isObjectType(v1)) then
                        v16:set(
                            v15,
                            (GraphQLObjectType.new(
                                (Object.assign(
                                    {},
                                    v3,
                                    {fields = v4}
                                ))
                            ))
                        )
                    elseif not Boolean.toJSBoolean(isInterfaceType(v1)) then
                        v16:set(
                            v15,
                            (GraphQLInputObjectType.new(
                                (Object.assign(
                                    {},
                                    v3,
                                    {fields = v4}
                                ))
                            ))
                        )
                    else
                        v16:set(
                            v15,
                            (GraphQLInterfaceType.new(
                                (Object.assign(
                                    {},
                                    v3,
                                    {fields = v4}
                                ))
                            ))
                        )
                    end
                else
                    v16:set(v15, v1)
                end
            elseif Boolean.toJSBoolean(isInterfaceType(v1)) then
                v2 = getArgumentMapper(v20)

                if v2 == nil then
                    v16:set(v15, v1)
                elseif v2 ~= Object.None then
                    v3 = v1:toConfig()
                    fields = v3.fields
                    v4 = Map.new()
                    v5 = nil
                    v6 = nil

                    for i6, i7 in fields, v5, v6 do
                        v7 = table.unpack(i7)
                        v8 = fields:get(v7)
                        args = v8.args

                        if args == nil then
                            v4:set(v7, v8)
                        elseif args ~= Object.None then
                            v9 = args:keys()

                            if #v9 > 0 then
                                v10 = Map.new()

                                for i8, i9 in v9 do
                                    v11 = args:get(i9)
                                    v12 = v2(v11, v7, v15, v21)

                                    if v12 == nil then
                                        v10:set(i9, v11)
                                    elseif Boolean.toJSBoolean(Array.isArray(v12)) then
                                        v13, v14 = table.unpack(v12, 1, 2)
                                        v10:set(v13, v14)
                                    elseif v12 ~= Object.None then
                                        v10:set(i9, v12)
                                    end
                                end

                                v4:set(
                                    v7,
                                    (Object.assign(
                                        {},
                                        v8,
                                        {args = v10}
                                    ))
                                )
                            else
                                v4:set(v7, v8)
                            end
                        else
                            v4:set(v7, v8)
                        end
                    end

                    if Boolean.toJSBoolean(isObjectType(v1)) then
                        v16:set(
                            v15,
                            (GraphQLObjectType.new(
                                (Object.assign(
                                    {},
                                    v3,
                                    {fields = v4}
                                ))
                            ))
                        )
                    elseif not Boolean.toJSBoolean(isInterfaceType(v1)) then
                        v16:set(
                            v15,
                            (GraphQLInputObjectType.new(
                                (Object.assign(
                                    {},
                                    v3,
                                    {fields = v4}
                                ))
                            ))
                        )
                    else
                        v16:set(
                            v15,
                            (GraphQLInterfaceType.new(
                                (Object.assign(
                                    {},
                                    v3,
                                    {fields = v4}
                                ))
                            ))
                        )
                    end
                else
                    v16:set(v15, v1)
                end
            else
                v16:set(v15, v1)
            end
        end
    end

    return v16
end

function mapDirectives(a1, a2, a3) -- Line: 884; upvalues: getDirectiveMapper (ref), Object (val), Array (val)
    local v1 = getDirectiveMapper(a3)

    if v1 ~= nil and v1 ~= Object.None then
        local v2
        local v3 = {}

        for i, j in a1 do
            v2 = v1(j, a2)

            if v2 == nil then
                table.insert(v3, j)
            elseif v2 ~= Object.None then
                table.insert(v3, v2)
            end
        end

        return v3
    end

    return Array.slice(a1)
end

local function getTypeSpecifiers(a1, a2)
    -- Line: 916
    -- upvalues: MapperKind (val), Boolean (val), isObjectType (val), Array (val), isInputObjectType (val)
    -- upvalues: isInterfaceType (val), isUnionType (val), isEnumType (val), isScalarType (val)
    -- types: a2: string
    local v1 = a1:getType(a2)
    local v2 = {MapperKind.TYPE}

    if Boolean.toJSBoolean(isObjectType(v1)) then
        v2 = Array.concat(
            v2,
            {MapperKind.COMPOSITE_TYPE, MapperKind.OBJECT_TYPE}
        )

        if a2 == (if typeof((a1:getQueryType())) ~= "table" then nil else a1:getQueryType().name) then
            return (Array.concat(
                v2,
                {MapperKind.ROOT_OBJECT, MapperKind.QUERY}
            ))
        end

        if a2 == (if typeof((a1:getMutationType())) ~= "table" then nil else a1:getMutationType().name) then
            return (Array.concat(
                v2,
                {MapperKind.ROOT_OBJECT, MapperKind.MUTATION}
            ))
        end

        if a2
            == (if typeof((a1:getSubscriptionType())) ~= "table" then
                nil
            else
                a1:getSubscriptionType().name) then
            return (Array.concat(
                v2,
                {MapperKind.ROOT_OBJECT, MapperKind.SUBSCRIPTION}
            ))
        end

        return v2
    end

    if Boolean.toJSBoolean(isInputObjectType(v1)) then
        table.insert(v2, MapperKind.INPUT_OBJECT_TYPE)
        return v2
    end

    if Boolean.toJSBoolean(isInterfaceType(v1)) then
        return (Array.concat(
            v2,
            {
                MapperKind.COMPOSITE_TYPE,
                MapperKind.ABSTRACT_TYPE,
                MapperKind.INTERFACE_TYPE,
            }
        ))
    end

    if Boolean.toJSBoolean(isUnionType(v1)) then
        return (Array.concat(
            v2,
            {
                MapperKind.COMPOSITE_TYPE,
                MapperKind.ABSTRACT_TYPE,
                MapperKind.UNION_TYPE,
            }
        ))
    end

    if Boolean.toJSBoolean(isEnumType(v1)) then
        table.insert(v2, MapperKind.ENUM_TYPE)
        return v2
    end

    if Boolean.toJSBoolean(isScalarType(v1)) then
        table.insert(v2, MapperKind.SCALAR_TYPE)
    end

    return v2
end

function getTypeMapper(a1, a2, a3)
    -- Line: 996
    -- upvalues: getTypeSpecifiers (val), Array (val), Boolean (val)
    -- types: a3: string
    local v1 = nil
    local v2 = Array.concat(
        {},
        (getTypeSpecifiers(a1, a3))
    )

    while not Boolean.toJSBoolean(v1) do
        if not (#v2 > 0) then
            break
        end

        v1 = a2[tostring((table.remove(v2)))]
    end

    if v1 ~= nil then
        return v1
    end

    return nil
end

local function getFieldSpecifiers(a1, a2)
    -- Line: 1023
    -- upvalues: MapperKind (val), Boolean (val), isObjectType (val), Array (val), isInterfaceType (val)
    -- upvalues: isInputObjectType (val)
    -- types: a2: string
    local v1 = a1:getType(a2)
    local v2 = {MapperKind.FIELD}

    if not Boolean.toJSBoolean(isObjectType(v1)) then
        if Boolean.toJSBoolean(isInterfaceType(v1)) then
            return (Array.concat(
                v2,
                {MapperKind.COMPOSITE_FIELD, MapperKind.INTERFACE_FIELD}
            ))
        end

        if Boolean.toJSBoolean(isInputObjectType(v1)) then
            table.insert(v2, MapperKind.INPUT_OBJECT_FIELD)
        end

        return v2
    end

    v2 = Array.concat(
        v2,
        {MapperKind.COMPOSITE_FIELD, MapperKind.OBJECT_FIELD}
    )

    if a2 == (if typeof((a1:getQueryType())) ~= "table" then nil else a1:getQueryType().name) then
        return (Array.concat(
            v2,
            {MapperKind.ROOT_FIELD, MapperKind.QUERY_ROOT_FIELD}
        ))
    end

    if a2 == (if typeof((a1:getMutationType())) ~= "table" then nil else a1:getMutationType().name) then
        return (Array.concat(
            v2,
            {MapperKind.ROOT_FIELD, MapperKind.MUTATION_ROOT_FIELD}
        ))
    end

    if a2
        == (if typeof((a1:getSubscriptionType())) ~= "table" then
            nil
        else
            a1:getSubscriptionType().name) then
        return (Array.concat(
            v2,
            {MapperKind.ROOT_FIELD, MapperKind.SUBSCRIPTION_ROOT_FIELD}
        ))
    end

    return v2
end

function getFieldMapper(a1, a2, a3)
    -- Line: 1102
    -- upvalues: getFieldSpecifiers (val), Array (val), Boolean (val)
    -- types: a3: string
    local v1 = nil
    local v2 = Array.concat(
        {},
        table.unpack((getFieldSpecifiers(a1, a3)))
    )

    while not Boolean.toJSBoolean(v1) do
        if not (#v2 > 0) then
            break
        end

        v1 = a2[tostring((table.remove(v2)))]
    end

    if v1 ~= nil then
        return v1
    end

    return nil
end

function getArgumentMapper(a1) -- Line: 1129; upvalues: MapperKind (val)
    local v1 = a1[tostring(MapperKind.ARGUMENT)]

    if v1 ~= nil then
        return v1
    end

    return nil
end

function getDirectiveMapper(a1) -- Line: 1140; upvalues: MapperKind (val)
    local v1 = a1[tostring(MapperKind.DIRECTIVE)]

    if v1 ~= nil then
        return v1
    end

    return nil
end

function getEnumValueMapper(a1) -- Line: 1151; upvalues: MapperKind (val)
    local v1 = a1[tostring(MapperKind.ENUM_VALUE)]

    if v1 ~= nil then
        return v1
    end

    return nil
end

function correctASTNodes(a1)
    -- Line: 1175
    -- upvalues: Boolean (val), isObjectType (val), Object (val), Kind (val), Array (val), GraphQLObjectType (val)
    -- upvalues: isInterfaceType (val), GraphQLInterfaceType (val), isInputObjectType (val)
    -- upvalues: GraphQLInputObjectType (val), isEnumType (val), GraphQLEnumType (val)
    local v1, v2, v3

    if Boolean.toJSBoolean(isObjectType(a1)) then
        v1 = a1:toConfig()

        if v1.astNode ~= nil then
            v2 = {}

            for i6, i7 in v1.fields do
                v3 = v1.fields:get((table.unpack(i7)))

                if v3.astNode ~= nil then
                    table.insert(v2, v3.astNode)
                end
            end

            v1.astNode = Object.assign(
                {},
                v1.astNode,
                {kind = Kind.OBJECT_TYPE_DEFINITION, fields = v2}
            )
        end

        if v1.extensionASTNodes ~= nil then
            v1.extensionASTNodes = Array.map(
                v1.extensionASTNodes,
                function(a1) -- Line: 1206; upvalues: Object (upval), Kind (upval)
                    return Object.assign(
                        {},
                        a1,
                        {kind = Kind.OBJECT_TYPE_EXTENSION, fields = Object.None}
                    )
                end
            )
        end

        return GraphQLObjectType.new(v1)
    end

    if Boolean.toJSBoolean(isInterfaceType(a1)) then
        v1 = a1:toConfig()

        if v1.astNode ~= nil then
            v2 = {}

            for m, i5 in v1.fields do
                v3 = v1.fields:get((table.unpack(i5)))

                if v3.astNode ~= nil then
                    table.insert(v2, v3.astNode)
                end
            end

            v1.astNode = Object.assign(
                {},
                v1.astNode,
                {kind = Kind.INTERFACE_TYPE_DEFINITION, fields = v2}
            )
        end

        if v1.extensionASTNodes ~= nil then
            v1.extensionASTNodes = Array.map(
                v1.extensionASTNodes,
                function(a1) -- Line: 1239; upvalues: Object (upval), Kind (upval)
                    return Object.assign(
                        {},
                        a1,
                        {kind = Kind.INTERFACE_TYPE_EXTENSION, fields = Object.None}
                    )
                end
            )
        end

        return GraphQLInterfaceType.new(v1)
    end

    if Boolean.toJSBoolean(isInputObjectType(a1)) then
        v1 = a1:toConfig()

        if v1.astNode ~= nil then
            v2 = {}

            for k, n in v1.fields do
                v3 = v1.fields:get((table.unpack(n)))

                if v3.astNode ~= nil then
                    table.insert(v2, v3.astNode)
                end
            end

            v1.astNode = Object.assign(
                {},
                v1.astNode,
                {kind = Kind.INPUT_OBJECT_TYPE_DEFINITION, fields = v2}
            )
        end

        if v1.extensionASTNodes ~= nil then
            v1.extensionASTNodes = Array.map(
                v1.extensionASTNodes,
                function(a1) -- Line: 1275; upvalues: Object (upval), Kind (upval)
                    return Object.assign(
                        {},
                        a1,
                        {kind = Kind.INPUT_OBJECT_TYPE_EXTENSION, fields = Object.None}
                    )
                end
            )
        end

        return GraphQLInputObjectType.new(v1)
    end

    if not Boolean.toJSBoolean(isEnumType(a1)) then
        return a1
    end

    v1 = a1:toConfig()

    if v1.astNode ~= nil then
        v2 = {}

        for i, j in v1.values do
            v3 = v1.values:get((table.unpack(j)))

            if v3.astNode ~= nil then
                table.insert(v2, v3.astNode)
            end
        end

        v1.astNode = Object.assign(
            {},
            v1.astNode,
            {values = v2}
        )
    end

    if v1.extensionASTNodes ~= nil then
        v1.extensionASTNodes = Array.map(
            v1.extensionASTNodes,
            function(a1) -- Line: 1307; upvalues: Object (upval)
                return Object.assign(
                    {},
                    a1,
                    {values = Object.None}
                )
            end
        )
    end

    return GraphQLEnumType.new(v1)
end

v1.correctASTNodes = correctASTNodes

return v1