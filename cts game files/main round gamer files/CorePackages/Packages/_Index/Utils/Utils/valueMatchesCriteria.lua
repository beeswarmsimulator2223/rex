-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.valueMatchesCriteria
-- Decompile time: 2.10 ms

local valueMatchesCriteria
local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local instanceof = LuauPolyfill.instanceof
local LuauRegExp = require(Parent.LuauRegExp)
local v1 = {}

function valueMatchesCriteria(a1, a2)
    -- Line: 16
    -- upvalues: Array (val), valueMatchesCriteria (val), Boolean (val), Object (val), instanceof (val)
    -- upvalues: LuauRegExp (val)
    if a1 == nil then
        return a1 == a2
    end

    if Array.isArray(a1) then
        return Array.isArray(a2)
            and Array.every(
                a1,
                function(a1, a2_2) -- Line: 31; upvalues: valueMatchesCriteria (upval), a2 (val)
                    return valueMatchesCriteria(a1, a2[a2_2])
                end
            )
    end

    if typeof(a1) ~= "table" then
        if instanceof(a2, LuauRegExp) then
            return a2:test(a1)
        end

        return a1 == a2
    end

    local v1 = false

    if typeof(a2) == "table" then
        v1 = Boolean.toJSBoolean(a2)
            and Array.every(
                Object.keys(a2),
                function(a1_2) -- Line: 45; upvalues: valueMatchesCriteria (upval), a1 (val), a2 (val)
                    return valueMatchesCriteria(a1[a1_2], a2[a1_2])
                end
            )
    end

    return v1
end

v1.valueMatchesCriteria = valueMatchesCriteria

return v1