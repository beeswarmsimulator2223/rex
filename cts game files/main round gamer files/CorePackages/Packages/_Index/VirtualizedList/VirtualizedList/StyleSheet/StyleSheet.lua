-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.StyleSheet.StyleSheet
-- Decompile time: 1.40 ms

local Parent_3 = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent_3.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object

return {
    compose = function(a1, a2) -- Line: 22
        if a1 ~= nil and a2 ~= nil then
            return {a1, a2}
        end

        if a1 ~= nil then
            return a1
        end

        return a2
    end,
    create = function(a1) -- Line: 31; upvalues: Array (val), Object (val)
        if _G.__DEV__ then
            Array.forEach(
                Object.keys(a1),
                function(a1_2) -- Line: 36; upvalues: a1 (val), Object (upval)
                    if a1[a1_2] then
                        Object.freeze(a1[a1_2])
                    end
                end
            )
        end

        return a1
    end,
}