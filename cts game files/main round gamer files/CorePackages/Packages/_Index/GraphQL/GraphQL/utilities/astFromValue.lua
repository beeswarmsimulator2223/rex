-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.utilities.astFromValue
-- Decompile time: 6.42 ms

local astFromValue
local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local luaUtils = Parent_2.luaUtils
local LuauPolyfill = require(Parent.LuauPolyfill)
local Error = LuauPolyfill.Error
local Number = LuauPolyfill.Number
local RegExp = require(Parent.RegExp)
local inspect = require(Parent_2.jsutils.inspect).inspect
local invariant = require(Parent_2.jsutils.invariant).invariant
local isObjectLike = require(Parent_2.jsutils.isObjectLike).isObjectLike
local isIteratableObject = require(Parent_2.jsutils.isIteratableObject).isIteratableObject

require(Parent_2.language.ast)

local Kind = require(Parent_2.language.kinds).Kind
local GraphQLID = (require(Parent_2.type.scalars)).GraphQLID
local definition = require(Parent_2.type.definition)
local isLeafType = definition.isLeafType
local isEnumType = definition.isEnumType
local isInputObjectType = definition.isInputObjectType
local isListType = definition.isListType
local isNonNullType = definition.isNonNullType
local null = require(luaUtils.null)
local isNillish_2 = require(luaUtils.isNillish)
local isNillish = isNillish_2.isNillish
local isNotNillish = isNillish_2.isNotNillish
local u64 = nil

function astFromValue(a1, a2)
    -- Line: 70
    -- upvalues: isNonNullType (val), astFromValue (val), null (val), Kind (val), isListType (val)
    -- upvalues: isIteratableObject (val), isNotNillish (val), isInputObjectType (val), isObjectLike (val)
    -- upvalues: isLeafType (val), isNillish (val), Number (val), u64 (ref), isEnumType (val), GraphQLID (val)
    -- upvalues: Error (val), inspect (val), invariant (val)
    local v1, v2

    if isNonNullType(a2) then
        v1 = astFromValue(a1, a2.ofType)
        local kind = false

        if v1 ~= nil then
            kind = false

            if v1 ~= null then
                kind = v1.kind
            end
        end

        if kind == Kind.NULL then
            return null
        end

        return v1
    end

    if a1 == null then
        return {kind = Kind.NULL}
    end

    if a1 == nil then
        return null
    end

    if isListType(a2) then
        local v3
        local ofType = a2.ofType

        if not isIteratableObject(a1) then
            return astFromValue(a1, ofType)
        end

        v2 = {}

        for k, i2 in pairs(a1) do
            v3 = astFromValue(i2, ofType)

            if isNotNillish(v3) then
                table.insert(v2, v3)
            end
        end

        return {kind = Kind.LIST, values = v2}
    end

    if isInputObjectType(a2) then
        local v4

        if not isObjectLike(a1) then
            return null
        end

        v1 = {}

        for i, v in ipairs(a2:getFields():values()) do
            v4 = astFromValue(a1[v.name], v.type)

            if isNotNillish(v4) then
                table.insert(
                    v1,
                    {
                        kind = Kind.OBJECT_FIELD,
                        name = {kind = Kind.NAME, value = v.name},
                        value = v4,
                    }
                )
            end
        end

        return {kind = Kind.OBJECT, fields = v1}
    end

    if isLeafType(a2) then
        v1 = a2:serialize(a1)

        if isNillish(v1) then
            return null
        end

        if typeof(v1) == "boolean" then
            return {kind = Kind.BOOLEAN, value = v1}
        end

        if typeof(v1) == "number" and Number.isFinite(v1) then
            v2 = tostring(v1)

            if u64:test(v2) then
                return {kind = Kind.INT, value = v2}
            end

            return {kind = Kind.FLOAT, value = v2}
        end

        if typeof(v1) == "string" then
            if isEnumType(a2) then
                return {kind = Kind.ENUM, value = v1}
            end

            if a2 == GraphQLID and u64:test(v1) then
                return {kind = Kind.INT, value = v1}
            end

            return {kind = Kind.STRING, value = v1}
        end

        error(Error.new(("Cannot convert value to AST: %s."):format((inspect(v1)))))
    end

    invariant(false, "Unexpected input type: " .. inspect(a2))
end

u64 = (RegExp("^-?(?:0|[1-9][0-9]*)$"))

return {astFromValue = astFromValue, NULL = null}