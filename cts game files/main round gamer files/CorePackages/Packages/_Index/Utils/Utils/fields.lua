-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.fields
-- Decompile time: 6.70 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local v1 = {}
local GraphQLObjectType = require(Parent.GraphQL).GraphQLObjectType
local MapperKind = require(script.Parent.Interfaces).MapperKind
local mapSchema_2 = require(script.Parent.mapSchema)
local mapSchema = mapSchema_2.mapSchema
local correctASTNodes = mapSchema_2.correctASTNodes
local addTypes = (require(script.Parent.addTypes)).addTypes
local Map = LuauPolyfill.Map

function v1.appendObjectFields(a1, a2, a3)
    -- Line: 41
    -- upvalues: addTypes (val), GraphQLObjectType (val), mapSchema (val), MapperKind (val), Map (val)
    -- upvalues: correctASTNodes (val), Object (val)
    -- types: a2: string
    if a1:getType(a2) == nil then
        return addTypes(
            a1,
            {GraphQLObjectType.new({name = a2, fields = a3})}
        )
    end

    local v1 = {}

    v1[MapperKind.OBJECT_TYPE] = function(a1)
        -- Line: 54
        -- upvalues: a2 (val), Map (upval), a3 (val), correctASTNodes (upval), GraphQLObjectType (upval), Object (upval)
        local v1

        if a1.name ~= a2 then
            return nil
        end

        local v2 = a1:toConfig()
        local fields = v2.fields
        local v3 = Map.new()

        for i, j in fields do
            v1 = j[1]
            v3:set(v1, (fields:get(v1)))
        end

        for k, n in a3 do
            v1 = n[1]
            v3:set(v1, (a3:get(v1)))
        end

        return (correctASTNodes(
            GraphQLObjectType.new(
                Object.assign(
                    {},
                    v2,
                    {fields = v3}
                )
            )
        ))
    end

    return mapSchema(a1, v1)
end

function v1.removeObjectFields(a1, a2, a3)
    -- Line: 100
    -- upvalues: Map (val), mapSchema (val), MapperKind (val), Boolean (val), correctASTNodes (val)
    -- upvalues: GraphQLObjectType (val), Object (val)
    -- types: a2: string, a3: function
    local u5 = Map.new()
    local v1 = {}

    v1[MapperKind.OBJECT_TYPE] = function(a1)
        -- Line: 112
        -- upvalues: a2 (val), Map (upval), Boolean (upval), a3 (val), u5 (val), correctASTNodes (upval)
        -- upvalues: GraphQLObjectType (upval), Object (upval)
        local v1, v2

        if a1.name ~= a2 then
            return nil
        end

        local v3 = a1:toConfig()
        local fields = v3.fields
        local v4 = Map.new()

        for i, j in fields do
            v2 = table.unpack(j)
            v1 = fields:get(v2)

            if not Boolean.toJSBoolean(a3(v2, v1)) then
                v4:set(v2, v1)
            else
                u5:set(v2, v1)
            end
        end

        return (correctASTNodes(
            GraphQLObjectType.new(
                Object.assign(
                    {},
                    v3,
                    {fields = v4}
                )
            )
        ))
    end

    return {mapSchema(a1, v1), u5}
end

function v1.selectObjectFields(a1, a2, a3)
    -- Line: 160
    -- upvalues: Map (val), mapSchema (val), MapperKind (val), Boolean (val)
    -- types: a2: string, a3: function
    local u5 = Map.new()
    local v1 = {}
    local v2 = tostring(MapperKind.OBJECT_TYPE)

    v1[v2] = function(a1) -- Line: 170; upvalues: a2 (val), Boolean (upval), a3 (val), u5 (val)
        if a1.name == a2 then
            local v1, v2
            local fields = a1:toConfig().fields

            for i, j in fields do
                v1 = j[1]
                v2 = fields:get(v1)

                if Boolean.toJSBoolean(a3(v1, v2)) then
                    u5:set(v1, v2)
                end
            end
        end

        return nil
    end

    mapSchema(a1, v1)

    return u5
end

function v1.modifyObjectFields(a1, a2, a3, a4)
    -- Line: 200
    -- upvalues: Map (val), mapSchema (val), MapperKind (val), Boolean (val), correctASTNodes (val)
    -- upvalues: GraphQLObjectType (val), Object (val)
    -- types: a2: string, a3: function
    local u6 = Map.new()
    local v1 = {}

    v1[MapperKind.OBJECT_TYPE] = function(a1)
        -- Line: 213
        -- upvalues: a2 (val), Map (upval), Boolean (upval), a3 (val), u6 (val), a4 (val), correctASTNodes (upval)
        -- upvalues: GraphQLObjectType (upval), Object (upval)
        local v1, v2

        if a1.name ~= a2 then
            return nil
        end

        local v3 = a1:toConfig()
        local fields = v3.fields
        local v4 = Map.new()

        for i, j in fields do
            v2 = j[1]
            v1 = fields:get(v2)

            if not Boolean.toJSBoolean(a3(v2, v1)) then
                v4:set(v2, v1)
            else
                u6:set(v2, v1)
            end
        end

        for k, n in a4 do
            v2 = n[1]
            v4:set(v2, (a4:get(v2)))
        end

        return (correctASTNodes(
            GraphQLObjectType.new(
                Object.assign(
                    {},
                    v3,
                    {fields = v4}
                )
            )
        ))
    end

    return {mapSchema(a1, v1), u6}
end

return v1