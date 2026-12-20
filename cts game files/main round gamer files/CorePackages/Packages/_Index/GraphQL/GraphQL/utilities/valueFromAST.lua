-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.utilities.valueFromAST
-- Decompile time: 4.89 ms

local valueFromAST
local Parent = script.Parent.Parent

require(Parent.jsutils.ObjMap)

local keyMap = require(Parent.jsutils.keyMap).keyMap
local inspect = require(Parent.jsutils.inspect).inspect
local invariant = require(Parent.jsutils.invariant).invariant

require(Parent.language.ast)

local Kind = require(Parent.language.kinds).Kind
local definition = require(Parent.type.definition)
local isLeafType = definition.isLeafType
local isInputObjectType = definition.isInputObjectType
local isListType = definition.isListType
local isNonNullType = definition.isNonNullType
local null = require(Parent.luaUtils.null)
local isMissingVariable = nil

function valueFromAST(a1, a2, a3)
    -- Line: 37
    -- upvalues: Kind (val), null (val), isNonNullType (val), valueFromAST (val), isListType (val)
    -- upvalues: isMissingVariable (ref), isInputObjectType (val), keyMap (val), isLeafType (val), invariant (val)
    -- upvalues: inspect (val)
    local v1, v2, v3

    if not a1 then
        return
    end

    if a1.kind == Kind.VARIABLE then
        local value = a1.name.value

        if a3 ~= nil and a3[value] ~= nil then
            v3 = a3[value]

            if v3 == null and isNonNullType(a2) then
                return
            end

            return v3
        end

        return
    end

    if isNonNullType(a2) then
        if a1.kind == Kind.NULL then
            return
        end

        return valueFromAST(a1, a2.ofType, a3)
    end

    if a1.kind == Kind.NULL then
        return null
    end

    if isListType(a2) then
        local ofType = a2.ofType

        if a1.kind ~= Kind.LIST then
            v3 = valueFromAST(a1, ofType, a3)

            if v3 == nil then
                return
            end

            return {v3}
        end

        v3 = {}

        for i2, i3 in ipairs(a1.values) do
            if not isMissingVariable(i3, a3) then
                v1 = valueFromAST(i3, ofType, a3)

                if v1 == nil then
                    return
                end

                table.insert(v3, v1)
            else
                if isNonNullType(ofType) then
                    return
                end

                table.insert(v3, null)
            end
        end

        return v3
    end

    if not isInputObjectType(a2) then
        if isLeafType(a2) then
            local u134 = nil

            if not pcall(function() -- Line: 148; upvalues: u134 (ref), a2 (val), a1 (val), a3 (val)
                    u134 = a2:parseLiteral(a1, a3)
                end)
                or u134 == nil then
                return
            end

            return u134
        end

        invariant(false, "Unexpected input type: " .. inspect(a2))

        return
    end

    if a1.kind ~= Kind.OBJECT then
        return
    end

    local v4 = {}
    v3 = keyMap(
        a1.fields,
        function(a1) -- Line: 118
            return a1.name.value
        end
    )

    for i, v in ipairs(a2:getFields():values()) do
        v1 = v3[v.name]

        if v1 and not isMissingVariable(v1.value, a3) then
            v2 = valueFromAST(v1.value, v.type, a3)

            if v2 == nil then
                return
            end

            v4[v.name] = v2
            continue
        end

        if v.defaultValue ~= nil then
            v4[v.name] = v.defaultValue
        elseif isNonNullType(v.type) then
            return
        end
    end

    return v4
end

function isMissingVariable(a1, a2) -- Line: 170; upvalues: Kind (val)
    local v1 = false

    if a1.kind == Kind.VARIABLE then
        v1 = true

        if a2 ~= nil then
            v1 = a2[a1.name.value] == nil
        end
    end

    return v1
end

return {valueFromAST = valueFromAST}