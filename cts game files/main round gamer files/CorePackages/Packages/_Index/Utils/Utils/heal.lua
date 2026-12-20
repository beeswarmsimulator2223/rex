-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.heal
-- Decompile time: 9.95 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Error = LuauPolyfill.Error
local console = LuauPolyfill.console
local v1 = {}
local GraphQL = require(Parent.GraphQL)
local GraphQLList = GraphQL.GraphQLList
local GraphQLNonNull = GraphQL.GraphQLNonNull
local isNamedType = GraphQL.isNamedType
local isObjectType = GraphQL.isObjectType
local isInterfaceType = GraphQL.isInterfaceType
local isUnionType = GraphQL.isUnionType
local isInputObjectType = GraphQL.isInputObjectType
local isLeafType = GraphQL.isLeafType
local isListType = GraphQL.isListType
local isNonNullType = GraphQL.isNonNullType
local Map = LuauPolyfill.Map
local String = LuauPolyfill.String
local healTypes = nil

function v1.healSchema(a1) -- Line: 96; upvalues: healTypes (ref)
    healTypes(a1:getTypeMap(), a1:getDirectives())
    return a1
end

function healTypes(a1, a2)
    -- Line: 106
    -- upvalues: Boolean (val), isObjectType (val), isInterfaceType (val), isUnionType (val), isInputObjectType (val)
    -- upvalues: isLeafType (val), Error (val), Array (val), isListType (val), GraphQLList (val), isNonNullType (val)
    -- upvalues: GraphQLNonNull (val), isNamedType (val), Map (val), String (val), console (val)
    local name, v1, v2
    local healFields = nil
    local healInterfaces = nil
    local healInputFields = nil
    local healUnderlyingTypes = nil
    local healType = nil

    local function healNamedType(a1)
        -- Line: 187
        -- upvalues: Boolean (upval), isObjectType (upval), healFields (ref), healInterfaces (ref)
        -- upvalues: isInterfaceType (upval), isUnionType (upval), healUnderlyingTypes (ref), isInputObjectType (upval)
        -- upvalues: healInputFields (ref), isLeafType (upval), Error (upval)
        if Boolean.toJSBoolean(isObjectType(a1)) then
            healFields(a1)
            healInterfaces(a1)

            return
        end

        if Boolean.toJSBoolean(isInterfaceType(a1)) then
            healFields(a1)

            if a1.getInterfaces ~= nil then
                healInterfaces(a1)
            end

            return
        end

        if Boolean.toJSBoolean(isUnionType(a1)) then
            healUnderlyingTypes(a1)
            return
        end

        if Boolean.toJSBoolean(isInputObjectType(a1)) then
            healInputFields(a1)
            return
        end

        if Boolean.toJSBoolean(isLeafType(a1)) then
            return
        end

        error(Error.new(("Unexpected schema type: %s"):format((tostring(a1)))))
    end

    function healFields(a1) -- Line: 234; upvalues: Array (upval), healType (ref), Boolean (upval)
        local v1, v2
        local v3 = a1:getFields()

        for i, j in v3:entries() do
            v1 = j[1]
            v2 = j[2]

            Array.filter(
                Array.map(
                    v2.args,
                    function(a1) -- Line: 250; upvalues: healType (upval)
                        a1.type = healType(a1.type)

                        if a1.type == nil then
                            return nil
                        end

                        return a1
                    end
                ),
                Boolean.toJSBoolean
            )

            v2.type = healType(v2.type)

            if v2.type == nil then
                v3[(tostring(v1))] = nil
            end
        end
    end

    function healInterfaces(a1) -- Line: 267; upvalues: Array (upval), healType (ref), Boolean (upval)
        if a1.getInterfaces ~= nil then
            local v1 = a1:getInterfaces()
            Array.concat(
                v1,
                (Array.filter(
                    Array.map(
                        Array.splice(v1, 1),
                        function(a1) -- Line: 285; upvalues: healType (upval)
                            return (healType(a1))
                        end
                    ),
                    Boolean.toJSBoolean
                ))
            )
        end
    end

    function healInputFields(a1) -- Line: 296; upvalues: healType (ref)
        local v1, v2
        local v3 = a1:getFields()

        for i, j in v3:entries() do
            v1 = j[1]
            v2 = j[2]
            v2.type = healType(v2.type)

            if v2.type == nil then
                v3[(tostring(v1))] = nil
            end
        end
    end

    function healUnderlyingTypes(a1) -- Line: 316; upvalues: Array (upval), healType (ref), Boolean (upval)
        local v1 = a1:getTypes()
        Array.concat(
            v1,
            (Array.filter(
                Array.map(
                    Array.splice(v1, 1),
                    function(a1) -- Line: 327; upvalues: healType (upval)
                        return (healType(a1))
                    end
                ),
                Boolean.toJSBoolean
            ))
        )
    end

    function healType(a1_2)
        -- Line: 337
        -- upvalues: Boolean (upval), isListType (upval), healType (ref), GraphQLList (upval), isNonNullType (upval)
        -- upvalues: GraphQLNonNull (upval), isNamedType (upval), a1 (val)
        local v1

        if Boolean.toJSBoolean(isListType(a1_2)) then
            v1 = healType(a1_2.ofType)

            if v1 ~= nil then
                return (GraphQLList.new(v1))
            end

            return nil
        end

        if Boolean.toJSBoolean(isNonNullType(a1_2)) then
            v1 = healType(a1_2.ofType)

            if v1 ~= nil then
                return (GraphQLNonNull.new(v1))
            end

            return nil
        end

        if Boolean.toJSBoolean(isNamedType(a1_2)) then
            v1 = a1:get(a1_2.name)
            local toJSBoolean = Boolean.toJSBoolean

            if toJSBoolean(if not Boolean.toJSBoolean(v1) then v1 else a1_2 ~= v1) then
                return v1
            end
        end

        return a1_2
    end

    local v3 = Map.new()

    for i, j in a1 do
        v1 = table.unpack(j)
        v2 = a1:get(v1)

        if v2 ~= nil and not String.startsWith(v1, "__") then
            name = v2.name

            if not String.startsWith(name, "__") then
                if v3:get(name) == nil then
                    v3:set(name, v2)
                else
                    console.warn(("Duplicate schema type name %s found; keeping the existing one found in the schema"):format(name))
                end
            end
        end
    end

    for k, n in v3 do
        v1 = table.unpack(n)
        a1:set(v1, (v3:get(v1)))
    end

    for m, i5 in a2 do
        i5.args = Array.filter(
            i5.args,
            function(a1) -- Line: 422; upvalues: healType (ref)
                a1.type = healType(a1.type)
                return a1.type ~= nil
            end
        )
    end

    for i6, i7 in a1 do
        v1 = table.unpack(i7)
        v2 = a1:get(v1)

        if not String.startsWith(v1, "__")
            and Array.indexOf(v3:keys(), v1) ~= -1
            and v2 ~= nil then
            healNamedType(v2)
        end
    end

    for i8, i9 in a1 do
        v1 = table.unpack(i9)

        if not String.startsWith(v1, "__") and Array.indexOf(v3:keys(), v1) == -1 then
            a1:set(v1, nil)
        end
    end
end

v1.healTypes = healTypes

return v1