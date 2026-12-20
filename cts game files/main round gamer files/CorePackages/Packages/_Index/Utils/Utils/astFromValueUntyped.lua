-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.astFromValueUntyped
-- Decompile time: 3.05 ms

local astFromValueUntyped
local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local v1 = {}
local Kind = (require(Parent.GraphQL)).Kind
local Error = LuauPolyfill.Error
local Number = LuauPolyfill.Number
local Object = LuauPolyfill.Object
local LuauRegExp = require(Parent.LuauRegExp)
local u19 = nil

local function isFinite(a1) -- Line: 31; upvalues: Number (val)
    local success, err = pcall(function() -- Line: 32; upvalues: a1 (val), Number (upval)
        local v1 = tonumber(a1)

        if not Number.isNaN(v1) and v1 ~= (1 / 0) and v1 ~= (-1 / 0) then
            return true
        end

        return false
    end)

    if not success then
        return false
    end

    return err
end

function astFromValueUntyped(a1)
    -- Line: 61
    -- upvalues: Object (val), Kind (val), Boolean (val), Array (val), astFromValueUntyped (val), Number (val)
    -- upvalues: u19 (ref), Error (val)
    local v1

    if a1 == Object.None then
        return {kind = Kind.NULL}
    end

    if a1 == nil then
        return nil
    end

    if Boolean.toJSBoolean(Array.isArray(a1)) then
        local v2
        v1 = {}

        for j, k in a1 do
            v2 = astFromValueUntyped(k)

            if v2 ~= nil then
                table.insert(v1, v2)
            end
        end

        return {kind = Kind.LIST, values = v1}
    end

    if typeof(a1) == "table" then
        local v3
        v1 = {}

        for i in a1 do
            v3 = astFromValueUntyped(a1[tostring(i)])

            if Boolean.toJSBoolean(v3) then
                table.insert(
                    v1,
                    {
                        kind = Kind.OBJECT_FIELD,
                        name = {kind = Kind.NAME, value = i},
                        value = v3,
                    }
                )
            end
        end

        return {kind = Kind.OBJECT, fields = v1}
    end

    if typeof(a1) == "boolean" then
        return {kind = Kind.BOOLEAN, value = a1}
    end

    local toJSBoolean = Boolean.toJSBoolean
    local v4 = false

    if typeof(a1) == "number" then
        local success, err = pcall(function() -- Line: 32; upvalues: a1 (val), Number (upval)
            local v1 = tonumber(a1)

            if not Number.isNaN(v1) and v1 ~= (1 / 0) and v1 ~= (-1 / 0) then
                return true
            end

            return false
        end)
        v4 = if success then err else false
    end

    if toJSBoolean(v4) then
        v1 = tostring(a1)

        if Boolean.toJSBoolean(u19:test(v1)) then
            return {kind = Kind.INT, value = v1}
        end

        return {kind = Kind.FLOAT, value = v1}
    end

    if typeof(a1) == "string" then
        return {kind = Kind.STRING, value = a1}
    end

    error(Error.new(("Cannot convert value to AST: %s."):format((tostring(a1)))))
end

v1.astFromValueUntyped = astFromValueUntyped
u19 = (LuauRegExp("^-?(?:0|[1-9][0-9]*)$"))

return v1