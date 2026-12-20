-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.Utilities.differ.deepDiffer
-- Decompile time: 3.85 ms

local deepDiffer
local Parent = script.Parent.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local u10 = nil

function deepDiffer(a1, a2, a3, a4)
    -- Line: 29
    -- upvalues: u10 (ref), Boolean (val), Array (val), deepDiffer (val)
    -- types: a4: table?
    local v1
    local v2 = if a3 == nil then -1 else a3
    local v3 = if typeof(v2) ~= "number" then v2 else a4

    if (if typeof(v2) ~= "number" then -1 else v2) == 0 then
        return true
    end

    if a1 == a2 then
        return false
    end

    if typeof(a1) == "function" and typeof(a2) == "function" then
        v1 = if v3 ~= nil then v3.unsafelyIgnoreFunctions ~= nil else false
        local unsafelyIgnoreFunctions = if v3 == nil then
            nil
        else
            if not v1 then nil else v3.unsafelyIgnoreFunctions

        if unsafelyIgnoreFunctions == nil then
            if u10 ~= nil and Boolean.toJSBoolean(u10.onDifferentFunctionsIgnored) then
                if not Boolean.toJSBoolean(v3) or not v1 then
                    u10.onDifferentFunctionsIgnored(debug.info(a1, "n"), debug.info(a2, "n"))
                end
            end

            unsafelyIgnoreFunctions = true
        end

        return not unsafelyIgnoreFunctions
    end

    if typeof(a1) == "table" and a1 ~= nil then
        if typeof(a2) == "table" and a2 ~= nil then
            local v4

            if (Array.isArray(a1)) ~= Array.isArray(a2) then
                return true
            end

            if Array.isArray(a1) then
                if #a2 ~= #a1 then
                    return true
                end

                v1 = #a1

                for i = 1, v1 do
                    if deepDiffer(a1[i], a2[i], v4 - 1, v3) then
                        return true
                    end
                end

                return false
            end

            for k in pairs(a1) do
                if deepDiffer(a1[k], a2[k], v4 - 1, v3) then
                    return true
                end
            end

            for k2 in pairs(a2) do
                if a1[k2] == nil and a2[k2] ~= nil then
                    return true
                end
            end

            return false
        end

        return true
    end

    return a1 ~= a2
end

return (setmetatable(
    {
        unstable_setLogListeners = function(a1) -- Line: 22; upvalues: u10 (ref); types: a1: table?
            u10 = a1
        end,
    },
    {
        __call = function(a1, a2, a3, a4, a5) -- Line: 110; upvalues: deepDiffer (val); types: a5: table?
            return (deepDiffer(a2, a3, a4, a5))
        end,
    }
))