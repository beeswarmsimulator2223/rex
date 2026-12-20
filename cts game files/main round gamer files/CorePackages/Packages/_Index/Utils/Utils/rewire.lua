-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.rewire
-- Decompile time: 8.72 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Error = LuauPolyfill.Error
local Object = LuauPolyfill.Object
local console = LuauPolyfill.console
local v1 = {}
local GraphQL = require(Parent.GraphQL)
local GraphQLDirective = GraphQL.GraphQLDirective
local GraphQLEnumType = GraphQL.GraphQLEnumType
local GraphQLInputObjectType = GraphQL.GraphQLInputObjectType
local GraphQLInterfaceType = GraphQL.GraphQLInterfaceType
local GraphQLList = GraphQL.GraphQLList
local GraphQLObjectType = GraphQL.GraphQLObjectType
local GraphQLNonNull = GraphQL.GraphQLNonNull
local GraphQLScalarType = GraphQL.GraphQLScalarType
local GraphQLUnionType = GraphQL.GraphQLUnionType
local isInterfaceType = GraphQL.isInterfaceType
local isEnumType = GraphQL.isEnumType
local isInputObjectType = GraphQL.isInputObjectType
local isListType = GraphQL.isListType
local isNamedType = GraphQL.isNamedType
local isNonNullType = GraphQL.isNonNullType
local isObjectType = GraphQL.isObjectType
local isScalarType = GraphQL.isScalarType
local isUnionType = GraphQL.isUnionType
local isSpecifiedScalarType = GraphQL.isSpecifiedScalarType
local isSpecifiedDirective = GraphQL.isSpecifiedDirective
local stub = require(script.Parent.stub)
local getBuiltInForStub = stub.getBuiltInForStub
local isNamedStub = stub.isNamedStub
local Map = LuauPolyfill.Map
local String = LuauPolyfill.String

function v1.rewireTypes(a1, a2)
    -- Line: 92
    -- upvalues: isSpecifiedDirective (val), GraphQLDirective (val), Map (val), isObjectType (val), Object (val)
    -- upvalues: GraphQLObjectType (val), isInterfaceType (val), Array (val), GraphQLInterfaceType (val)
    -- upvalues: isUnionType (val), GraphQLUnionType (val), isInputObjectType (val), GraphQLInputObjectType (val)
    -- upvalues: isEnumType (val), GraphQLEnumType (val), isScalarType (val), isSpecifiedScalarType (val)
    -- upvalues: GraphQLScalarType (val), Error (val), isListType (val), GraphQLList (val), isNonNullType (val)
    -- upvalues: GraphQLNonNull (val), isNamedType (val), isNamedStub (val), getBuiltInForStub (val), String (val)
    -- upvalues: console (val)
    local name, v1, v2, v3
    local u2 = nil
    local u3 = nil
    local rewireArgs = nil
    local rewireFields = nil
    local rewireInputFields = nil
    local rewireNamedTypes = nil
    local rewireType = nil

    local function rewireDirective(a1)
        -- Line: 114
        -- upvalues: isSpecifiedDirective (upval), rewireArgs (ref), GraphQLDirective (upval)
        if isSpecifiedDirective(a1) then
            return a1
        end

        local v1 = a1:toConfig()
        v1.args = rewireArgs(v1.args)

        return GraphQLDirective.new(v1)
    end

    function rewireArgs(a1) -- Line: 123; upvalues: Map (upval), rewireType (ref)
        local v1, v2, v3
        local v4 = Map.new()

        for i, j in a1 do
            v1 = j[1]
            v2 = a1:get(v1)
            v3 = rewireType(v2.type)

            if v3 ~= nil then
                v2.type = v3
                v4:set(v1, v2)
            end
        end

        return v4
    end

    local function rewireNamedType(a1)
        -- Line: 138
        -- upvalues: isObjectType (upval), Object (upval), rewireFields (ref), rewireNamedTypes (ref)
        -- upvalues: GraphQLObjectType (upval), isInterfaceType (upval), Array (upval), GraphQLInterfaceType (upval)
        -- upvalues: isUnionType (upval), GraphQLUnionType (upval), isInputObjectType (upval), rewireInputFields (ref)
        -- upvalues: GraphQLInputObjectType (upval), isEnumType (upval), GraphQLEnumType (upval), isScalarType (upval)
        -- upvalues: isSpecifiedScalarType (upval), GraphQLScalarType (upval), Error (upval)
        if isObjectType(a1) then
            local u6 = a1:toConfig()
            return GraphQLObjectType.new(
                (Object.assign(
                    {},
                    u6,
                    {
                        fields = function() -- Line: 143; upvalues: rewireFields (upval), u6 (val)
                            return rewireFields(u6.fields)
                        end,
                        interfaces = function() -- Line: 146; upvalues: rewireNamedTypes (upval), u6 (val)
                            return rewireNamedTypes(u6.interfaces)
                        end,
                    }
                ))
            )
        end

        if isInterfaceType(a1) then
            local u24 = a1:toConfig()
            local v1 = Object.assign(
                {},
                u24,
                {
                    fields = function() -- Line: 154; upvalues: rewireFields (upval), u24 (val)
                        return rewireFields(u24.fields)
                    end,
                }
            )

            if Array.indexOf(Object.keys(v1), "interfaces") ~= -1 then
                function v1.interfaces(a1) -- Line: 159; upvalues: rewireNamedTypes (upval), u24 (val)
                    return rewireNamedTypes(u24.interfaces)
                end
            end

            return GraphQLInterfaceType.new(v1)
        end

        if isUnionType(a1) then
            local u51 = a1:toConfig()
            return GraphQLUnionType.new(
                (Object.assign(
                    {},
                    u51,
                    {
                        types = function() -- Line: 169; upvalues: rewireNamedTypes (upval), u51 (val)
                            return rewireNamedTypes(u51.types)
                        end,
                    }
                ))
            )
        end

        if isInputObjectType(a1) then
            local u68 = a1:toConfig()
            return GraphQLInputObjectType.new(
                (Object.assign(
                    {},
                    u68,
                    {
                        fields = function() -- Line: 177; upvalues: rewireInputFields (upval), u68 (val)
                            return rewireInputFields(u68.fields)
                        end,
                    }
                ))
            )
        end

        if isEnumType(a1) then
            return GraphQLEnumType.new((a1:toConfig()))
        end

        if not isScalarType(a1) then
            error(Error.new(("Unexpected schema type: %s"):format((tostring(a1)))))
            return
        end

        if isSpecifiedScalarType(a1) then
            return a1
        end

        local u98 = a1:toConfig()
        local serialize = u98.serialize
        local parseValue = u98.parseValue
        local parseLiteral = u98.parseLiteral

        if serialize then
            function u98.serialize(...) -- Line: 196; upvalues: serialize (val), u98 (val)
                return serialize(u98, ...)
            end
        end

        if parseValue then
            function u98.parseValue(...) -- Line: 202; upvalues: parseValue (val), u98 (val)
                return parseValue(u98, ...)
            end
        end

        if parseLiteral then
            function u98.parseLiteral(...) -- Line: 208; upvalues: parseLiteral (val), u98 (val)
                return parseLiteral(u98, ...)
            end
        end

        return GraphQLScalarType.new(u98)
    end

    function rewireFields(a1) -- Line: 220; upvalues: Map (upval), rewireType (ref), rewireArgs (ref)
        local v1, v2, v3
        local v4 = Map.new()

        for i, j in a1 do
            v1 = j[1]
            v2 = a1:get(v1)
            v3 = rewireType(v2.type)

            if v3 ~= nil and v2.args then
                v2.type = v3
                v2.args = rewireArgs(v2.args)

                v4:set(v1, v2)
            end
        end

        return v4
    end

    function rewireInputFields(a1) -- Line: 235; upvalues: Map (upval), rewireType (ref)
        local v1, v2, v3
        local v4 = Map.new()

        for i, j in a1 do
            v1 = j[1]
            v2 = a1:get(v1)
            v3 = rewireType(v2.type)

            if v3 ~= nil then
                v2.type = v3
                v4:set(v1, v2)
            end
        end

        return v4
    end

    function rewireNamedTypes(a1) -- Line: 249; upvalues: rewireType (ref), Object (upval)
        local v1
        local v2 = {}

        for i, j in a1 do
            v1 = rewireType(j)

            if v1 ~= nil and v1 ~= Object.None then
                table.insert(v2, v1)
            end
        end

        return v2
    end

    function rewireType(a1)
        -- Line: 260
        -- upvalues: isListType (upval), rewireType (ref), Object (upval), GraphQLList (upval), isNonNullType (upval)
        -- upvalues: GraphQLNonNull (upval), isNamedType (upval), u2 (ref), isNamedStub (upval)
        -- upvalues: getBuiltInForStub (upval), rewireNamedType (ref), u3 (ref)
        local v1

        if isListType(a1) then
            v1 = rewireType(a1.ofType)

            if v1 ~= nil and v1 ~= Object.None then
                return (GraphQLList.new(v1))
            end

            return nil
        end

        if isNonNullType(a1) then
            v1 = rewireType(a1.ofType)

            if v1 ~= nil and v1 ~= Object.None then
                return (GraphQLNonNull.new(v1))
            end

            return nil
        end

        if not isNamedType(a1) then
            return nil
        end

        v1 = u2:get(a1.name)

        if v1 == nil then
            u2:set(a1.name, if not isNamedStub(a1) then rewireNamedType(a1) else getBuiltInForStub(a1))
            u3:set(v1.name, (u2:get(a1.name)))
        end

        if v1 ~= nil and v1 ~= Object.None then
            return (u3:get(v1.name))
        end

        return nil
    end

    u2 = Map.new()

    for i, j in a1 do
        v1 = j[1]
        v3 = a1:get(v1)

        u2:set(v1, v3)
    end

    u3 = Map.new()

    for k, n in u2 do
        v1 = n[1]
        v2 = u2:get(v1)

        if v2 ~= nil and v2 ~= Object.None and not String.startsWith(v1, "__") then
            name = v2.name

            if not String.startsWith(name, "__") then
                if u3:get(name) == nil then
                    u3:set(name, v2)
                else
                    console.warn(("Duplicate schema type name %s found; keeping the existing one found in the schema"):format((tostring(name))))
                end
            end
        end
    end

    for m, i5 in u3 do
        v1 = i5[1]
        v3 = rewireNamedType((u3:get(v1)))

        u3:set(v1, v3)
    end

    local v4 = Array.map(
        a2,
        function(a1) -- Line: 360; upvalues: rewireDirective (ref)
            return rewireDirective(a1)
        end
    )

    return {typeMap = u3, directives = v4}
end

return v1