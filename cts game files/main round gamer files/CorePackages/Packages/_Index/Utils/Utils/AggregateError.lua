-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.AggregateError
-- Decompile time: 1.70 ms

local Parent_2 = script.Parent.Parent
local LuauPolyfill = require(Parent_2.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local Error = LuauPolyfill.Error
local v1 = {}
local v2 = {__index = Error}
local u16 = setmetatable(
    {},
    v2
)
u16.__index = u16

function u16.new(a1, a2) -- Line: 47; upvalues: Error (val), u16 (ref); types: a2: string?
    local v1 = Error.new(if a2 == nil then "" else a2)
    local v2 = u16
    local v3 = setmetatable(v1, v2)
    v3.errors = a1
    v3.name = "AggregateError"

    Error.captureStackTrace(v3, u16.new)

    return v3
end

v2 = {
    __call = function(a1, a2, a3) -- Line: 68; upvalues: u16 (ref); types: a3: string?
        return u16.new(a2, a3)
    end,
}
local v3 = u16
v1.AggregateError = setmetatable(v3, v2)

function v1.isAggregateError(a1) -- Line: 86; upvalues: Array (val), Object (val)
    local v1 = false

    if Array.indexOf(Object.keys(a1), "errors") ~= -1 then
        v1 = Array.isArray(a1.errors)
    end

    return v1
end

return v1