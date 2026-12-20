-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.transformInputValue
-- Decompile time: 2.47 ms

local transformInputValue
local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local v1 = {}
local GraphQL = require(Parent.GraphQL)
local getNullableType = GraphQL.getNullableType
local isLeafType = GraphQL.isLeafType
local isListType = GraphQL.isListType
local isInputObjectType = GraphQL.isInputObjectType

require(script.Parent.types)

function transformInputValue(a1, a2, a3, a4)
    -- Line: 34
    -- upvalues: getNullableType (val), Boolean (val), isLeafType (val), isListType (val), Array (val)
    -- upvalues: transformInputValue (val), isInputObjectType (val)
    local v1, v2
    local u5 = if a3 == nil then nil else a3
    local u8 = if a4 == nil then nil else a4

    if a2 == nil then
        return a2
    end

    local u15 = getNullableType(a1)

    if Boolean.toJSBoolean(isLeafType(u15)) then
        if u5 ~= nil then
            return (u5(u15, a2))
        end

        return a2
    end

    if Boolean.toJSBoolean(isListType(u15)) then
        return Array.map(
            a2,
            function(a1) -- Line: 61; upvalues: transformInputValue (upval), u15 (val), u5 (val), u8 (val)
                return transformInputValue(u15.ofType, a1, u5, u8)
            end
        )
    end

    if not Boolean.toJSBoolean(isInputObjectType(u15)) then
        return nil
    end

    local v3 = u15:getFields()
    local v4 = {}

    for i in a2 do
        v1 = v3[tostring(i)]

        if v1 ~= nil then
            v2 = tostring(i)
            v4[v2] = (transformInputValue(v1.type, a2[tostring(i)], u5, u8))
        end
    end

    if u8 ~= nil then
        return (u8(u15, v4))
    end

    return v4
end

v1.transformInputValue = transformInputValue

function v1.serializeInputValue(a1, a2) -- Line: 95; upvalues: transformInputValue (val)
    return transformInputValue(
        a1,
        a2,
        function(a1, a2) -- Line: 96
            local success, err = pcall(a1.serialize, a1, a2)

            if not success then
                return a2
            end

            return err
        end
    )
end

function v1.parseInputValue(a1, a2) -- Line: 117; upvalues: transformInputValue (val)
    return transformInputValue(
        a1,
        a2,
        function(a1, a2) -- Line: 118
            local success, err = pcall(a1.parseValue, a1, a2)

            if not success then
                return a2
            end

            return err
        end
    )
end

function v1.parseInputValueLiteral(a1, a2) -- Line: 139; upvalues: transformInputValue (val)
    return transformInputValue(
        a1,
        a2,
        function(a1, a2) -- Line: 140
            return a1:parseLiteral(
                a2,
                {}
            )
        end
    )
end

return v1