-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.astFromType
-- Decompile time: 1.92 ms

local astFromType
local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local Error = LuauPolyfill.Error
local v1 = {}
local GraphQL = require(Parent.GraphQL)
local isNonNullType = GraphQL.isNonNullType
local Kind = GraphQL.Kind
local isListType = GraphQL.isListType
local inspect = (require(script.Parent.inspect)).inspect

function astFromType(a1)
    -- Line: 25
    -- upvalues: Boolean (val), isNonNullType (val), astFromType (val), Kind (val), Error (val), inspect (val)
    -- upvalues: isListType (val)
    if not Boolean.toJSBoolean(isNonNullType(a1)) then
        if Boolean.toJSBoolean(isListType(a1)) then
            return {kind = Kind.LIST_TYPE, type = astFromType(a1.ofType)}
        end

        return {kind = Kind.NAMED_TYPE, name = {kind = Kind.NAME, value = a1.name}}
    end

    local v1 = astFromType(a1.ofType)

    if v1.kind == Kind.NON_NULL_TYPE then
        error(Error.new(("Invalid type node %s. Inner type of non-null type cannot be a non-null type."):format((tostring((inspect(a1)))))))
    end

    return {kind = Kind.NON_NULL_TYPE, type = v1}
end

v1.astFromType = astFromType

return v1