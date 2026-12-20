-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.jsHelpers
-- Decompile time: 2.17 ms

local Parent_2 = script.Parent.Parent
local LuauPolyfill = require(Parent_2.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object

return {
    isSymbol = function(a1) -- Line: 9
        local v1 = false

        if typeof(a1) == "userdata" then
            v1 = string.sub(tostring(a1), 1, 7) == "Symbol("
        end

        return v1
    end,
    getOwnPropertySymbols = function(a1) -- Line: 14; upvalues: Array (val), Object (val); types: a1: table
        return Array.filter(
            Object.keys(a1),
            function(a1) -- Line: 15
                local v1 = false

                if typeof(a1) == "userdata" then
                    v1 = string.sub(tostring(a1), 1, 7) == "Symbol("
                end

                return v1
            end
        )
    end,
    getOwnPropertyNames = function(a1) -- Line: 21; upvalues: Array (val), Object (val); types: a1: table
        Array.filter(
            Object.keys(a1),
            function(a1) -- Line: 22
                local v1 = false

                if typeof(a1) == "userdata" then
                    v1 = string.sub(tostring(a1), 1, 7) == "Symbol("
                end

                return not v1
            end
        )
    end,
    create = function(a1) -- Line: 28; types: a1: table?
        if not a1 then
            return {}
        end

        return (setmetatable(
            {},
            a1
        ))
    end,
}