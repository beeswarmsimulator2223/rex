-- Script path: game:GetService("CorePackages").Packages._Index.Collections.Collections.Array.map
-- Decompile time: 1.05 ms

local __DEV__ = _G.__DEV__
local Parent_3 = script.Parent.Parent.Parent

require(Parent_3.ES7Types)

return function(a1, a2, a3) -- Line: 27; upvalues: __DEV__ (val); types: a2: function
    local v1

    if __DEV__ then
        if typeof(a1) ~= "table" then
            error(string.format("Array.map called on %s", (typeof(a1))))
        end

        if typeof(a2) ~= "function" then
            error("callback is not a function")
        end
    end

    local v2 = #a1
    local v3 = {}
    local v4 = 1

    while v4 <= v2 do
        v1 = a1[v4]

        if v1 ~= nil then
            v3[v4] = if a3 == nil then a2(v1, v4, a1) else a2(a3, v1, v4, a1)
        end

        v4 = v4 + 1
    end

    return v3
end