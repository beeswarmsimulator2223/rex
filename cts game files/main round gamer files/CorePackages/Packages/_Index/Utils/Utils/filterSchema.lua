-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.filterSchema
-- Decompile time: 10.16 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local v1 = {}
local GraphQL = require(Parent.GraphQL)
local GraphQLInputObjectType = GraphQL.GraphQLInputObjectType
local GraphQLInterfaceType = GraphQL.GraphQLInterfaceType
local GraphQLObjectType = GraphQL.GraphQLObjectType
local MapperKind = (require(script.Parent.Interfaces)).MapperKind
local mapSchema = require(script.Parent.mapSchema).mapSchema

require(script.Parent.types)

local filterRootFields = nil
local filterElementFields = nil

function v1.filterSchema(a1)
    -- Line: 64
    -- upvalues: mapSchema (val), MapperKind (val), filterRootFields (ref), Boolean (val), filterElementFields (ref)
    -- upvalues: GraphQLObjectType (val), Object (val), GraphQLInterfaceType (val), GraphQLInputObjectType (val)
    -- types: a1: table
    local schema = a1.schema
    local typeFilter = if a1.typeFilter ~= nil then
        a1.typeFilter
    else
        function(...) -- Line: 82
            return true
        end
    local fieldFilter = if a1.fieldFilter ~= nil then a1.fieldFilter else nil
    local rootFieldFilter = if a1.rootFieldFilter ~= nil then a1.rootFieldFilter else nil
    local objectFieldFilter = if a1.objectFieldFilter ~= nil then a1.objectFieldFilter else nil
    local interfaceFieldFilter = if a1.interfaceFieldFilter ~= nil then
        a1.interfaceFieldFilter
    else
        nil
    local inputObjectFieldFilter = if a1.inputObjectFieldFilter ~= nil then
        a1.inputObjectFieldFilter
    else
        nil
    local argumentFilter = if a1.argumentFilter ~= nil then a1.argumentFilter else nil
    local v1 = {}

    v1[MapperKind.QUERY] = function(a1)
        -- Line: 100
        -- upvalues: filterRootFields (upval), rootFieldFilter (val), argumentFilter (val)
        return filterRootFields(a1, "Query", rootFieldFilter, argumentFilter)
    end

    v1[MapperKind.MUTATION] = function(a1)
        -- Line: 106
        -- upvalues: filterRootFields (upval), rootFieldFilter (val), argumentFilter (val)
        return filterRootFields(a1, "Mutation", rootFieldFilter, argumentFilter)
    end

    v1[MapperKind.SUBSCRIPTION] = function(a1)
        -- Line: 112
        -- upvalues: filterRootFields (upval), rootFieldFilter (val), argumentFilter (val)
        return filterRootFields(a1, "Subscription", rootFieldFilter, argumentFilter)
    end

    v1[MapperKind.OBJECT_TYPE] = function(a1)
        -- Line: 118
        -- upvalues: Boolean (upval), typeFilter (val), filterElementFields (upval), GraphQLObjectType (upval)
        -- upvalues: objectFieldFilter (val), fieldFilter (val), argumentFilter (val), Object (upval)
        if Boolean.toJSBoolean(typeFilter(a1.name, a1)) then
            return (filterElementFields(GraphQLObjectType, a1, Boolean.toJSBoolean(objectFieldFilter) and objectFieldFilter or fieldFilter, argumentFilter))
        end

        return Object.None
    end

    v1[MapperKind.INTERFACE_TYPE] = function(a1)
        -- Line: 134
        -- upvalues: Boolean (upval), typeFilter (val), filterElementFields (upval), GraphQLInterfaceType (upval)
        -- upvalues: interfaceFieldFilter (val), fieldFilter (val), argumentFilter (val), Object (upval)
        if Boolean.toJSBoolean(typeFilter(a1.name, a1)) then
            return (filterElementFields(GraphQLInterfaceType, a1, Boolean.toJSBoolean(interfaceFieldFilter) and interfaceFieldFilter or fieldFilter, argumentFilter))
        end

        return Object.None
    end

    v1[MapperKind.INPUT_OBJECT_TYPE] = function(a1)
        -- Line: 150
        -- upvalues: Boolean (upval), typeFilter (val), filterElementFields (upval), GraphQLInputObjectType (upval)
        -- upvalues: inputObjectFieldFilter (val), fieldFilter (val), Object (upval)
        if Boolean.toJSBoolean(typeFilter(a1.name, a1)) then
            return (filterElementFields(GraphQLInputObjectType, a1, Boolean.toJSBoolean(inputObjectFieldFilter) and inputObjectFieldFilter or fieldFilter))
        end

        return Object.None
    end

    v1[MapperKind.UNION_TYPE] = function(a1) -- Line: 165; upvalues: Boolean (upval), typeFilter (val), Object (upval)
        if Boolean.toJSBoolean(typeFilter(a1.name, a1)) then
            return nil
        end

        return Object.None
    end

    v1[MapperKind.ENUM_TYPE] = function(a1) -- Line: 174; upvalues: Boolean (upval), typeFilter (val), Object (upval)
        if Boolean.toJSBoolean(typeFilter(a1.name, a1)) then
            return nil
        end

        return Object.None
    end

    v1[MapperKind.SCALAR_TYPE] = function(a1)
        -- Line: 183
        -- upvalues: Boolean (upval), typeFilter (val), Object (upval)
        if Boolean.toJSBoolean(typeFilter(a1.name, a1)) then
            return nil
        end

        return Object.None
    end

    return (mapSchema(schema, v1))
end

function filterRootFields(a1, a2, a3, a4)
    -- Line: 199
    -- upvalues: Boolean (val), GraphQLObjectType (val)
    -- types: a2: string
    local toJSBoolean_2, v1, v2, v3
    local toJSBoolean = Boolean.toJSBoolean

    if not toJSBoolean(Boolean.toJSBoolean(a3) and a3 or a4) then
        return a1
    end

    local v4 = a1:toConfig()
    local v5 = nil
    local v6 = nil

    for i, j in v4.fields, v5, v6 do
        v1 = table.unpack(j)
        v2 = v4.fields:get(v1)

        if not (if not a3 then a3 else not a3(a2, v1, (v4.fields:get(v1)))) then
            toJSBoolean_2 = Boolean.toJSBoolean

            if toJSBoolean_2(if not Boolean.toJSBoolean(a4) then a4 else v2.args) then
                for k, n in v2.args do
                    v3 = table.unpack(n)

                    if not a4(a2, v1, v3, v2.args:get(v3)) then
                        v2.args:delete(v3)
                    end
                end
            end
        else
            v4.fields:delete(v1)
        end
    end

    return GraphQLObjectType.new(v4)
end

function filterElementFields(a1, a2, a3, a4) -- Line: 273; upvalues: Boolean (val), Array (val), Object (val)
    local toJSBoolean_2, toJSBoolean_3, v1, v2, v3
    local toJSBoolean = Boolean.toJSBoolean

    if not toJSBoolean(Boolean.toJSBoolean(a3) and a3 or a4) then
        return nil
    end

    local v4 = a2:toConfig()
    local v5 = nil
    local v6 = nil

    for i, j in v4.fields, v5, v6 do
        v1 = table.unpack(j)
        v2 = v4.fields:get(v1)
        toJSBoolean_2 = Boolean.toJSBoolean

        if not toJSBoolean_2(if not a3 then a3 else not a3(a2.name, v1, v4.fields:get(v1))) then
            toJSBoolean_3 = Boolean.toJSBoolean

            if toJSBoolean_3(if not Boolean.toJSBoolean(a4) then a4 else Array.indexOf(Object.keys(v2), "args") ~= -1) then
                for k, n in v2.args do
                    v3 = table.unpack(n)

                    if not Boolean.toJSBoolean(a4(a2.name, v1, v3, v2.args:get(v3))) then
                        v2.args:delete(v3)
                    end
                end
            end
        else
            v4.fields:delete(v1)
        end
    end

    return a1.new(v4)
end

return v1