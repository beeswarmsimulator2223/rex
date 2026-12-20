-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.prune
-- Decompile time: 14.95 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Map = LuauPolyfill.Map
local Object = LuauPolyfill.Object
local Set = LuauPolyfill.Set
local v1 = {}
local GraphQL = require(Parent.GraphQL)
local getNamedType = GraphQL.getNamedType
local isObjectType = GraphQL.isObjectType
local isInterfaceType = GraphQL.isInterfaceType
local isUnionType = GraphQL.isUnionType
local isInputObjectType = GraphQL.isInputObjectType
local isSpecifiedScalarType = GraphQL.isSpecifiedScalarType
local isScalarType = GraphQL.isScalarType
local isEnumType = GraphQL.isEnumType

require(script.Parent.types)

local mapSchema = require(script.Parent.mapSchema).mapSchema
local MapperKind = require(script.Parent.Interfaces).MapperKind
local getRootTypes = require(script.Parent.rootTypes).getRootTypes
local getImplementingTypes = (require(script.Parent["get-implementing-types"])).getImplementingTypes
local String = LuauPolyfill.String
local visitSchema = nil
local visitQueue = nil
local getDirectivesArgumentsTypeNames = nil

function v1.pruneSchema(a1, a2)
    -- Line: 69
    -- upvalues: visitSchema (ref), String (val), visitQueue (ref), mapSchema (val), MapperKind (val), Boolean (val)
    -- upvalues: isSpecifiedScalarType (val), isUnionType (val), isInputObjectType (val), isInterfaceType (val)
    -- upvalues: isObjectType (val), isScalarType (val), Object (val)
    local u58, v1, v2, v3, v4, v5
    local skipEmptyCompositeTypePruning = (if a2 == nil then {} else a2).skipEmptyCompositeTypePruning
    local skipEmptyUnionPruning = v5.skipEmptyUnionPruning
    local skipPruning = v5.skipPruning
    local skipUnimplementedInterfacesPruning = v5.skipUnimplementedInterfacesPruning
    local skipUnusedTypesPruning = v5.skipUnusedTypesPruning
    local v6 = a1

    repeat
        local u39 = visitSchema(v6)

        if skipPruning then
            v1 = {}

            for i, j in v6:getTypeMap() do
                v3 = j[1]

                if not String.startsWith(v3, "__") then
                    v4 = v6:getType(v3)

                    if v4 and skipPruning(v4) then
                        table.insert(v1, v3)
                    end
                end
            end

            u39 = visitQueue(v1, v6, u39)
        end

        u58 = {}
        v2 = {}

        v2[MapperKind.TYPE] = function(a1)
            -- Line: 111
            -- upvalues: Boolean (upval), u39 (ref), isSpecifiedScalarType (upval), isUnionType (upval)
            -- upvalues: isInputObjectType (upval), isInterfaceType (upval), isObjectType (upval), isScalarType (upval)
            -- upvalues: skipUnusedTypesPruning (val), skipEmptyUnionPruning (val), skipEmptyCompositeTypePruning (val)
            -- upvalues: skipUnimplementedInterfacesPruning (val), u58 (ref), Object (upval)
            if not Boolean.toJSBoolean(u39:has(a1.name))
                and not Boolean.toJSBoolean(isSpecifiedScalarType(a1)) then
                if not isUnionType(a1)
                    and not isInputObjectType(a1)
                    and not isInterfaceType(a1)
                    and not isObjectType(a1)
                    and not isScalarType(a1) then
                    table.insert(u58, a1.name)
                    u39:delete(a1.name)

                    return Object.None
                end

                if Boolean.toJSBoolean(skipUnusedTypesPruning) then
                    return a1
                end

                if isUnionType(a1)
                    and skipEmptyUnionPruning
                    and not Boolean.toJSBoolean(#a1.getTypes(a1)) then
                    return a1
                end

                if not isInputObjectType(a1)
                    and not isInterfaceType(a1)
                    and not isObjectType(a1) then
                    if isInterfaceType(a1) and skipUnimplementedInterfacesPruning then
                        return a1
                    end

                    table.insert(u58, a1.name)
                    u39:delete(a1.name)

                    return Object.None
                end

                if skipEmptyCompositeTypePruning
                    and not Boolean.toJSBoolean(#a1.getFields(a1):keys()) then
                    return a1
                end

                if isInterfaceType(a1) and skipUnimplementedInterfacesPruning then
                    return a1
                end

                table.insert(u58, a1.name)
                u39:delete(a1.name)

                return Object.None
            end

            return a1
        end

        v6 = mapSchema(v6, v2)
    until #u58 == 0

    return v6
end

function visitSchema(a1) -- Line: 216; upvalues: getRootTypes (val), visitQueue (ref)
    local v1 = {}

    for i, j in getRootTypes(a1) do
        table.insert(v1, j.name)
    end

    return visitQueue(v1, a1)
end

function visitQueue(a1, a2, a3)
    -- Line: 227
    -- upvalues: Set (val), Map (val), Boolean (val), isUnionType (val), Array (val), isInterfaceType (val)
    -- upvalues: getImplementingTypes (val), isEnumType (val), getDirectivesArgumentsTypeNames (ref), isObjectType (val)
    -- upvalues: getNamedType (val)
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = if a3 == nil then Set.new() else a3
    local v9 = Map.new()
    local v10 = a1

    while #v10 ~= 0 do
        v5 = table.remove(v10)

        if not v8:has(v5) then
            v6 = a2:getType(v5)

            if Boolean.toJSBoolean(v6) and v6 then
                if Boolean.toJSBoolean(isUnionType(v6)) then
                    v10 = Array.concat(
                        v10,
                        Array.map(
                            v6:getTypes(),
                            function(a1) -- Line: 262
                                return a1.name
                            end
                        )
                    )
                end

                if isInterfaceType(v6) and v9[v5] == true then
                    v10 = Array.concat(v10, getImplementingTypes(v6.name, a2))
                    v9[(tostring(v5))] = false
                end

                if Boolean.toJSBoolean(isEnumType(v6)) then
                    v10 = Array.concat(
                        v10,
                        Array.flatMap(
                            v6:getValues(),
                            function(a1) -- Line: 301; upvalues: getDirectivesArgumentsTypeNames (upval), a2 (val)
                                if a1.astNode then
                                    return getDirectivesArgumentsTypeNames(a2, a1.astNode)
                                end

                                return {}
                            end
                        )
                    )
                end

                if v6.getInterfaces ~= nil then
                    v10 = Array.concat(
                        v10,
                        Array.map(
                            v6:getInterfaces(),
                            function(a1) -- Line: 322
                                return a1.name
                            end
                        )
                    )
                end

                if v6.getFields == nil then
                    if Boolean.toJSBoolean(v6.astNode) then
                        v10 = Array.concat(v10, getDirectivesArgumentsTypeNames(a2, v6.astNode))
                    end

                    v8:add(v5)
                else
                    v7 = v6:getFields():entries()

                    if #v7 ~= 0 then
                        v1 = nil
                        v2 = nil

                        for i, j in v7, v1, v2 do
                            v3 = j[2]

                            if Boolean.toJSBoolean(isObjectType(v6)) then
                                v10 = Array.concat(
                                    v10,
                                    Array.flatMap(
                                        v3.args,
                                        function(a1)
                                            -- Line: 368
                                            -- upvalues: getNamedType (upval), Array (upval)
                                            -- upvalues: getDirectivesArgumentsTypeNames (upval), a2 (val)
                                            local v1 = {getNamedType(a1.type).name}

                                            if a1.astNode then
                                                v1 = Array.concat(v1, getDirectivesArgumentsTypeNames(a2, a1.astNode))
                                            end

                                            return v1
                                        end
                                    )
                                )
                            end

                            v4 = getNamedType(v3.type)
                            table.insert(v10, v4.name)

                            if Boolean.toJSBoolean(v3.astNode) then
                                v10 = Array.concat(v10, getDirectivesArgumentsTypeNames(a2, v3.astNode))
                            end

                            if isInterfaceType(v4) and not v9:has(v4.name) then
                                v9[(tostring(v4.name))] = true
                            end
                        end

                        if Boolean.toJSBoolean(v6.astNode) then
                            v10 = Array.concat(v10, getDirectivesArgumentsTypeNames(a2, v6.astNode))
                        end

                        v8:add(v5)
                    end
                end
            end
        elseif v9[v5] == true then
            v6 = a2:getType(v5)

            if Boolean.toJSBoolean(v6) and v6 then
                if Boolean.toJSBoolean(isUnionType(v6)) then
                    v10 = Array.concat(
                        v10,
                        Array.map(
                            v6:getTypes(),
                            function(a1) -- Line: 262
                                return a1.name
                            end
                        )
                    )
                end

                if isInterfaceType(v6) and v9[v5] == true then
                    v10 = Array.concat(v10, getImplementingTypes(v6.name, a2))
                    v9[(tostring(v5))] = false
                end

                if Boolean.toJSBoolean(isEnumType(v6)) then
                    v10 = Array.concat(
                        v10,
                        Array.flatMap(
                            v6:getValues(),
                            function(a1) -- Line: 301; upvalues: getDirectivesArgumentsTypeNames (upval), a2 (val)
                                if a1.astNode then
                                    return getDirectivesArgumentsTypeNames(a2, a1.astNode)
                                end

                                return {}
                            end
                        )
                    )
                end

                if v6.getInterfaces ~= nil then
                    v10 = Array.concat(
                        v10,
                        Array.map(
                            v6:getInterfaces(),
                            function(a1) -- Line: 322
                                return a1.name
                            end
                        )
                    )
                end

                if v6.getFields == nil then
                    if Boolean.toJSBoolean(v6.astNode) then
                        v10 = Array.concat(v10, getDirectivesArgumentsTypeNames(a2, v6.astNode))
                    end

                    v8:add(v5)
                else
                    v7 = v6:getFields():entries()

                    if #v7 ~= 0 then
                        v1 = nil
                        v2 = nil

                        for k, n in v7, v1, v2 do
                            v3 = n[2]

                            if Boolean.toJSBoolean(isObjectType(v6)) then
                                v10 = Array.concat(
                                    v10,
                                    Array.flatMap(
                                        v3.args,
                                        function(a1)
                                            -- Line: 368
                                            -- upvalues: getNamedType (upval), Array (upval)
                                            -- upvalues: getDirectivesArgumentsTypeNames (upval), a2 (val)
                                            local v1 = {getNamedType(a1.type).name}

                                            if a1.astNode then
                                                v1 = Array.concat(v1, getDirectivesArgumentsTypeNames(a2, a1.astNode))
                                            end

                                            return v1
                                        end
                                    )
                                )
                            end

                            v4 = getNamedType(v3.type)
                            table.insert(v10, v4.name)

                            if Boolean.toJSBoolean(v3.astNode) then
                                v10 = Array.concat(v10, getDirectivesArgumentsTypeNames(a2, v3.astNode))
                            end

                            if isInterfaceType(v4) and not v9:has(v4.name) then
                                v9[(tostring(v4.name))] = true
                            end
                        end

                        if Boolean.toJSBoolean(v6.astNode) then
                            v10 = Array.concat(v10, getDirectivesArgumentsTypeNames(a2, v6.astNode))
                        end

                        v8:add(v5)
                    end
                end
            end
        end
    end

    return v8
end

function getDirectivesArgumentsTypeNames(a1, a2) -- Line: 421; upvalues: Array (val), getNamedType (val)
    return Array.flatMap(
        a2.directives or {},
        function(a1_2) -- Line: 432; upvalues: a1 (val), Array (upval), getNamedType (upval)
            local v1 = a1:getDirective(a1_2.name.value)
            local args = if typeof(v1) ~= "table" then nil else v1.args
            local v2 = if args == nil then
                nil
            else
                Array.map(
                    args,
                    function(a1) -- Line: 436; upvalues: getNamedType (upval)
                        return getNamedType(a1.type).name
                    end
                )

            if v2 ~= nil then
                return v2
            end

            return {}
        end
    )
end

return v1